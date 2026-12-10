#Requires -Version 5.1
<#
.SYNOPSIS
Install shared SDLC skill-kit files from an exact Git release tag.
.DESCRIPTION
Releases from v2.0.0 install the kit under AI/AI-SDLC/ (skills stay in
.agents/skills/). Older releases install in their original root layout.
Use -MigrateLayout once to move a v1.x project's root AIAugmentation/
folder and AGENTS.team.md into AI/AI-SDLC/ before installing v2.0.0+.
.EXAMPLE
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Version v2.0.3
.EXAMPLE
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Version v2.0.3 -ProjectPath C:\Projects\MyApp -WhatIf
.EXAMPLE
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Version v2.0.3 -MigrateLayout
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^v?[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z.-]+)?$')]
    [string]$Version,
    [string]$ProjectPath = (Get-Location).Path,
    [ValidateNotNullOrEmpty()]
    [string]$Repository = 'https://github.com/eslamgenio/AIAugmentedSDLC.git',
    [ValidatePattern('\A[A-Za-z0-9][A-Za-z0-9_-]*\z')]
    [string]$IterationId = 'ITER-001',
    [switch]$MigrateLayout
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Get-Command git -ErrorAction Stop | Out-Null
$project = (Resolve-Path -LiteralPath $ProjectPath).ProviderPath
if (-not (Test-Path -LiteralPath $project -PathType Container)) {
    throw 'ProjectPath must be an existing directory.'
}

function Invoke-Git {
    param([string[]]$Arguments)
    # Windows PowerShell treats native stderr (including warnings) as errors.
    $ErrorActionPreference = 'Continue'
    $result = & git @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Git failed. Check repository access and that tag '$Version' exists.`n$($result -join "`n")"
    }
    return $result
}

# Reject links/junctions so a shared-file update cannot escape the project.
function Assert-RegularPath {
    param([string]$Path, [string]$Root)
    $full = [IO.Path]::GetFullPath($Path)
    $base = [IO.Path]::GetFullPath($Root).TrimEnd('\', '/')
    if ($full -ne $base -and -not $full.StartsWith($base + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Path escapes the allowed directory: $Path"
    }
    $cursor = $full
    while ($cursor) {
        if (Test-Path -LiteralPath $cursor) {
            $item = Get-Item -LiteralPath $cursor -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                throw "Linked paths are not supported: $cursor"
            }
        }
        $parent = Split-Path -Parent $cursor
        if ($parent -eq $cursor) { break }
        $cursor = $parent
    }
}

$tempBase = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
$stage = Join-Path $tempBase ('sdlc-kit-' + [guid]::NewGuid().ToString('N'))
try {
    New-Item -ItemType Directory -Path $stage -WhatIf:$false | Out-Null
    Invoke-Git -Arguments @('init', '--quiet', $stage) | Out-Null
    Invoke-Git -Arguments @('-C', $stage, 'fetch', '--quiet', '--depth=1', '--no-tags', '--', $Repository, "refs/tags/$Version") | Out-Null
    Invoke-Git -Arguments @('-C', $stage, 'checkout', '--quiet', '--detach', 'FETCH_HEAD') | Out-Null
    $commit = (Invoke-Git -Arguments @('-C', $stage, 'rev-parse', 'HEAD') | Select-Object -Last 1).ToString().Trim()

    # v2.0.0+ keeps the kit under AI/AI-SDLC/; older tags keep it at the root.
    # Files install at the same relative path in the project, so the release
    # layout decides the project layout.
    $kitPrefix = 'AI/AI-SDLC/'
    if (-not (Test-Path -LiteralPath (Join-Path $stage 'AI/AI-SDLC/AGENTS.team.md') -PathType Leaf)) {
        $kitPrefix = ''
    }
    $kitStage = if ($kitPrefix) { Join-Path $stage $kitPrefix } else { $stage }
    $aug = $kitPrefix + 'AIAugmentation'
    $required = @("${kitPrefix}AGENTS.team.md", "$aug/README.md", "$aug/templates/README.md")
    foreach ($relative in $required) {
        if (-not (Test-Path -LiteralPath (Join-Path $stage $relative) -PathType Leaf)) {
            throw "Release is missing required file: $relative"
        }
    }
    # Accept older tags with a root quick start at their original location.
    $quickStart = Join-Path $stage "$aug/min_user_guide.md"
    if (-not (Test-Path -LiteralPath $quickStart -PathType Leaf)) {
        $quickStart = Join-Path $kitStage 'min_user_guide.md'
    }
    if (-not (Test-Path -LiteralPath $quickStart -PathType Leaf)) {
        throw "Release is missing required file: $aug/min_user_guide.md"
    }
    $skillsRoot = Join-Path $stage '.agents/skills'
    if (-not (Test-Path -LiteralPath $skillsRoot -PathType Container)) {
        throw 'Release contains no skill packages.'
    }
    $skills = @(Get-ChildItem -LiteralPath $skillsRoot -Directory -Force)
    if ($skills.Count -eq 0) { throw 'Release contains no skill packages.' }

    # Only these areas belong to the kit. Never copy the entire repository.
    $files = @()
    foreach ($skill in $skills) {
        if (-not (Test-Path -LiteralPath (Join-Path $skill.FullName 'SKILL.md') -PathType Leaf)) {
            throw "Release skill has no SKILL.md: $($skill.Name)"
        }
        Assert-RegularPath -Path $skill.FullName -Root $stage
        $files += @(Get-ChildItem -LiteralPath $skill.FullName -Recurse -File -Force)
    }
    $files += @(Get-ChildItem -LiteralPath (Join-Path $stage "$aug/templates") -Recurse -File -Force)
    # Shared workflow definitions for orchestrate-sdlc-workflow. Older releases have none.
    $workflowsRoot = Join-Path $stage "$aug/workflows"
    if (Test-Path -LiteralPath $workflowsRoot -PathType Container) {
        Assert-RegularPath -Path $workflowsRoot -Root $stage
        $files += @(Get-ChildItem -LiteralPath $workflowsRoot -Recurse -File -Force)
    }
    $files += Get-Item -LiteralPath (Join-Path $stage "$aug/README.md")
    # Keep the team instruction template separate from the project's AGENTS.md.
    $files += Get-Item -LiteralPath (Join-Path $stage "${kitPrefix}AGENTS.team.md")
    $files += Get-Item -LiteralPath $quickStart

    # Seed project guides without overwriting team-owned customizations.
    # Older releases without guides remain installable.
    $guidesRoot = Join-Path $stage "$aug/project_guides"
    if (Test-Path -LiteralPath $guidesRoot -PathType Container) {
        Assert-RegularPath -Path $guidesRoot -Root $stage
        $files += @(Get-ChildItem -LiteralPath $guidesRoot -Recurse -File -Force)
    }

    # A v1.x project keeps its kit (artifacts and project guides included) at the
    # root. Installing a v2 release beside it would split the project, so move it
    # first, and only when asked. Nothing is deleted; Git shows the moves.
    $legacyKit = Join-Path $project 'AIAugmentation'
    $legacyTeam = Join-Path $project 'AGENTS.team.md'
    $newKit = Join-Path $project 'AI/AI-SDLC/AIAugmentation'
    $newTeam = Join-Path $project 'AI/AI-SDLC/AGENTS.team.md'
    foreach ($path in @($legacyKit, $legacyTeam, $newKit, $newTeam)) { Assert-RegularPath -Path $path -Root $project }
    $hasLegacyKit = Test-Path -LiteralPath $legacyKit
    if ($kitPrefix -and $hasLegacyKit -and -not $MigrateLayout) {
        throw ("Release $Version installs the kit under AI/AI-SDLC/, but this project still has the v1.x root folder AIAugmentation/. " +
            'Commit or back up the project, then rerun with -MigrateLayout to move AIAugmentation/ and AGENTS.team.md into AI/AI-SDLC/ first.')
    }
    if (-not $kitPrefix -and $MigrateLayout) {
        throw "Release $Version uses the v1.x root layout; -MigrateLayout needs a v2.0.0 or later release."
    }
    if (-not $kitPrefix -and (Test-Path -LiteralPath $newKit)) {
        throw "This project uses the AI/AI-SDLC/ layout; release $Version uses the older root layout. Install v2.0.0 or later."
    }
    $moves = @()
    if ($MigrateLayout -and $hasLegacyKit) {
        if (-not (Test-Path -LiteralPath $legacyKit -PathType Container)) { throw "Expected a directory but found a file: $legacyKit" }
        if (Test-Path -LiteralPath $newKit) { throw "Cannot migrate: $newKit already exists. Merge the two folders manually." }
        $moves += [pscustomobject]@{ Source = $legacyKit; Destination = $newKit }
        if (Test-Path -LiteralPath $legacyTeam -PathType Leaf) {
            if (Test-Path -LiteralPath $newTeam) { throw "Cannot migrate: $newTeam already exists." }
            $moves += [pscustomobject]@{ Source = $legacyTeam; Destination = $newTeam }
        }
    }
    if ($moves.Count -gt 0) {
        $moveText = ($moves | ForEach-Object { "$($_.Source) -> $($_.Destination)" }) -join '; '
        if ($PSCmdlet.ShouldProcess($project, "Migrate v1.x layout: $moveText")) {
            foreach ($move in $moves) {
                [IO.Directory]::CreateDirectory((Split-Path -Parent $move.Destination)) | Out-Null
                Move-Item -LiteralPath $move.Source -Destination $move.Destination
            }
            Write-Output "Migrated v1.x layout: $moveText"
        }
    }

    $plan = @()
    foreach ($file in $files) {
        Assert-RegularPath -Path $file.FullName -Root $stage
        $relative = $file.FullName.Substring($stage.Length + 1)
        $destination = Join-Path $project $relative
        Assert-RegularPath -Path $destination -Root $project
        if (Test-Path -LiteralPath $destination -PathType Container) {
            throw "Expected a file but found a directory: $destination"
        }
        if ($relative.Replace('\', '/').StartsWith("$aug/project_guides/") -and
            (Test-Path -LiteralPath $destination -PathType Leaf)) {
            continue
        }
        $plan += [pscustomobject]@{ Source = $file.FullName; Destination = $destination }
    }
    $versionFile = Join-Path $project "$aug/skill-kit-version.txt"
    Assert-RegularPath -Path $versionFile -Root $project
    if (Test-Path -LiteralPath $versionFile -PathType Container) {
        throw "Expected a file but found a directory: $versionFile"
    }

    $missingDirectories = @()
    foreach ($phase in @('Requirements', 'Solution Design', 'Test Preparation', 'Test Execution', 'External Inputs')) {
        $directory = Join-Path $project "$aug/artifacts/$IterationId/$phase"
        Assert-RegularPath -Path $directory -Root $project
        # Check ancestors too: a file at artifacts/ or the iteration root
        # must fail before any shared files are updated.
        $cursor = $directory
        while ($cursor) {
            if (Test-Path -LiteralPath $cursor -PathType Leaf) {
                throw "Expected a directory but found a file: $cursor"
            }
            $parent = Split-Path -Parent $cursor
            if ($parent -eq $cursor) { break }
            $cursor = $parent
        }
        if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
            $missingDirectories += $directory
        }
    }
    $action = "Install skill-kit $Version ($commit), updating $($plan.Count) shared files"
    if ($missingDirectories.Count -gt 0) {
        $action += "; create missing artifact directories: " + ($missingDirectories -join ', ')
    }
    if ($PSCmdlet.ShouldProcess($project, $action)) {
        foreach ($entry in $plan) {
            $parent = Split-Path -Parent $entry.Destination
            [IO.Directory]::CreateDirectory($parent) | Out-Null
            Copy-Item -LiteralPath $entry.Source -Destination $entry.Destination -Force
        }
        foreach ($directory in $missingDirectories) {
            [IO.Directory]::CreateDirectory($directory) | Out-Null
        }
        # Write last: a failed copy or directory creation must never claim success.
        [IO.File]::WriteAllText($versionFile, "$Version`n", [Text.UTF8Encoding]::new($false))
        Write-Output "Installed skill-kit $Version (commit $commit). Review the changes and commit them in your project."
        Write-Output 'Existing project guides, artifacts, AGENTS.md and unrelated skills were preserved. The project root README.md was preserved; shared kit guides were updated. No files were deleted.'
        if ($kitPrefix) {
            Write-Output 'Kit files are under AI/AI-SDLC/. Update any AIAugmentation/ paths in your own AGENTS.md and project guides to AI/AI-SDLC/AIAugmentation/.'
            Write-Output 'Next: move AI/AI-SDLC/AGENTS.team.md to the project root as AGENTS.md, or merge it into your existing AGENTS.md and delete it.'
        }
    }
}
finally {
    # This unique temporary directory is the only directory we ever remove.
    if (Test-Path -LiteralPath $stage) {
        $resolvedStage = [IO.Path]::GetFullPath($stage)
        if ((Split-Path -Parent $resolvedStage).TrimEnd('\', '/') -ne $tempBase.TrimEnd('\', '/') -or
            (Split-Path -Leaf $resolvedStage) -notmatch '^sdlc-kit-[0-9a-f]{32}$') {
            throw 'Refusing cleanup outside the updater temporary directory.'
        }
        Remove-Item -LiteralPath $resolvedStage -Recurse -Force -WhatIf:$false
    }
}
