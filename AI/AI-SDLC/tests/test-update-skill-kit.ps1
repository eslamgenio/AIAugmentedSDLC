#Requires -Version 5.1
# Offline integration test: real Git tags, temporary source and destination.
# Pass -KeepFixtures to keep the sandbox under outputs/ after a passing run.
param([switch]$KeepFixtures)
$ErrorActionPreference = 'Stop'
$kitRoot = Split-Path -Parent $PSScriptRoot
$sandbox = Join-Path $kitRoot ('outputs/updater-test-' + [guid]::NewGuid().ToString('N'))
$passed = $false
try {
    $source = Join-Path $sandbox 'source'
    $target = Join-Path $sandbox 'project with spaces'
    [IO.Directory]::CreateDirectory($source) | Out-Null
    [IO.Directory]::CreateDirectory($target) | Out-Null
    function Write-File($root, $path, $content) {
        $full = Join-Path $root $path
        [IO.Directory]::CreateDirectory((Split-Path -Parent $full)) | Out-Null
        [IO.File]::WriteAllText($full, $content)
    }
    function Assert($condition, $message) {
        if (-not $condition) { throw "FAIL: $message" }
    }
    function Invoke-FixtureGit($arguments) {
        & git -C $source @arguments | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Fixture Git command failed: $arguments" }
    }
    function Snapshot {
        return ((Get-ChildItem -LiteralPath $target -Recurse -Force | Sort-Object FullName | ForEach-Object {
            if ($_.PSIsContainer) { 'DIR:' + $_.FullName }
            else { $_.FullName + ':' + (Get-FileHash -LiteralPath $_.FullName).Hash }
        }) -join "`n")
    }
    Write-File $source '.agents/skills/create-test-cases/SKILL.md' 'creator v1'
    Write-File $source '.agents/skills/review-test-coverage/SKILL.md' 'reviewer v1'
    Write-File $source 'AIAugmentation/templates/README.md' 'templates v1'
    Write-File $source 'AIAugmentation/README.md' 'guide v1'
    Write-File $source 'AGENTS.team.md' 'shared instructions v1'
    Write-File $source 'AIAugmentation/min_user_guide.md' 'quick start v1'
    Write-File $source 'AGENTS.md' 'must not copy'
    Write-File $source 'AIAugmentation/project_guides/create-test-cases-guide.md' 'must not copy'
    Write-File $source 'AIAugmentation/project_guides/README.md' 'guide instructions v1'
    Write-File $source 'AIAugmentation/project_guides/review-test-coverage-guide.md' 'starter guide v1'
    Write-File $source 'AIAugmentation/artifacts/sample.md' 'must not copy'
    Invoke-FixtureGit @('init', '--quiet')
    Invoke-FixtureGit @('add', '.')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'commit', '--quiet', '-m', 'fixture v1')
    Invoke-FixtureGit @('tag', 'v1.0.0')
    $protected = @('AGENTS.md', 'AIAugmentation/project_guides/create-test-cases-guide.md',
        'AIAugmentation/artifacts/ITER-001/test.md', '.agents/skills/unrelated/SKILL.md', 'src/app.py')
    foreach ($path in $protected) { Write-File $target $path 'project-owned content' }
    Write-File $target 'README.md' 'previous README'
    Write-File $target 'AIAugmentation/artifacts/ITER-001/Requirements/requirements.md' 'existing requirements'
    Write-File $target 'AIAugmentation/artifacts/ITER-OTHER/keep.md' 'other iteration'
    $updater = Join-Path $kitRoot 'update-skill-kit.ps1'
    $phases = @('Requirements', 'Solution Design', 'Test Preparation', 'Test Execution', 'External Inputs')
    $before = Snapshot
    & $updater -Version v1.0.0 -Repository $source -ProjectPath $target -WhatIf
    Assert ((Snapshot) -eq $before) 'WhatIf changed project files'
    foreach ($invalid in @('', '../escape', 'ITER/002', 'ITER\002', '-ITER', 'ITER 002', 'ITER.002', "ITER-002`n")) {
        $failed = $false
        try { & $updater -Version v1.0.0 -Repository $source -ProjectPath $target -IterationId $invalid } catch { $failed = $true }
        Assert $failed "invalid iteration accepted: $invalid"
        Assert ((Snapshot) -eq $before) 'invalid iteration changed project'
    }
    # Check phase and ancestor collisions in isolated destinations before installation.
    $mainTarget = $target
    foreach ($conflict in @('AIAugmentation/artifacts', 'AIAugmentation/artifacts/ITER-001', 'AIAugmentation/artifacts/ITER-001/Test Preparation')) {
        $target = Join-Path $sandbox ('conflict-' + [guid]::NewGuid().ToString('N'))
        Write-File $target $conflict 'blocking file'
        $conflictBefore = Snapshot
        $failed = $false
        try { & $updater -Version v1.0.0 -Repository $source -ProjectPath $target } catch { $failed = $true }
        Assert $failed "directory conflict accepted: $conflict"
        Assert ((Snapshot) -eq $conflictBefore) "directory conflict changed project: $conflict"
    }
    $target = $mainTarget
    & $updater -Version v1.0.0 -Repository $source -ProjectPath $target
    foreach ($phase in $phases) {
        Assert (Test-Path -LiteralPath (Join-Path $target "AIAugmentation/artifacts/ITER-001/$phase") -PathType Container) "missing default phase: $phase"
    }
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/artifacts/ITER-001/Requirements/requirements.md') -Raw) -eq 'existing requirements') 'existing requirements changed'
    Assert (@(Get-ChildItem -LiteralPath (Join-Path $target 'AIAugmentation/artifacts/ITER-OTHER') -Force).Count -eq 1) 'other iteration changed'
    $before = Snapshot
    & $updater -Version v1.0.0 -Repository $source -ProjectPath $target -IterationId ITER_002 -WhatIf
    Assert ((Snapshot) -eq $before) 'custom iteration WhatIf changed project'
    & $updater -Version v1.0.0 -Repository $source -ProjectPath $target -IterationId ITER_002
    foreach ($phase in $phases) {
        Assert (Test-Path -LiteralPath (Join-Path $target "AIAugmentation/artifacts/ITER_002/$phase") -PathType Container) "missing custom phase: $phase"
    }
    Assert (@(Get-ChildItem -LiteralPath (Join-Path $target 'AIAugmentation/artifacts/ITER_002') -Recurse -File -Force).Count -eq 0) 'custom iteration contains placeholder files'
    $before = Snapshot
    & $updater -Version v1.0.0 -Repository $source -ProjectPath $target -IterationId ITER_002
    Assert ((Snapshot) -eq $before) 'custom iteration reinstall changed project'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/skill-kit-version.txt') -Raw).Trim() -eq 'v1.0.0') 'initial version'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'README.md') -Raw) -eq 'previous README') 'root README was overwritten'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/min_user_guide.md') -Raw) -eq 'quick start v1') 'quick start not installed'
    Assert (-not (Test-Path -LiteralPath (Join-Path $target 'AIAugmentation/workflows'))) 'workflows folder created for a release without workflows'
    Write-File $source 'AIAugmentation/README.md' 'guide v2'
    Write-File $source 'AIAugmentation/min_user_guide.md' 'quick start v2'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/project_guides/README.md') -Raw) -eq 'guide instructions v1') 'guide README missing'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/project_guides/review-test-coverage-guide.md') -Raw) -eq 'starter guide v1') 'starter guide missing'
    Write-File $target 'AIAugmentation/project_guides/review-test-coverage-guide.md' 'team customized guide'
    Write-File $source 'AIAugmentation/project_guides/review-test-coverage-guide.md' 'starter guide v2'
    Write-File $source 'AIAugmentation/project_guides/new-feature-guide.md' 'new guide'
    Write-File $source '.agents/skills/create-test-cases/SKILL.md' 'creator v2'
    Write-File $source '.agents/skills/new-feature/SKILL.md' 'new feature'
    Write-File $source 'AIAugmentation/workflows/sample-workflow.yaml' 'workflow v2'
    Invoke-FixtureGit @('add', '.')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'commit', '--quiet', '-m', 'fixture v2')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'tag', '-a', 'v1.1.0', '-m', 'release v2', '--cleanup=verbatim')
    & $updater -Version v1.1.0 -Repository $source -ProjectPath $target
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/skill-kit-version.txt') -Raw).Trim() -eq 'v1.1.0') 'upgrade version'
    Assert ((Get-Content -LiteralPath (Join-Path $target '.agents/skills/create-test-cases/SKILL.md') -Raw) -eq 'creator v2') 'skill was not updated'
    Assert (Test-Path -LiteralPath (Join-Path $target '.agents/skills/new-feature/SKILL.md')) 'new skill missing'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/workflows/sample-workflow.yaml') -Raw) -eq 'workflow v2') 'workflow not installed'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'README.md') -Raw) -eq 'previous README') 'root README was overwritten on upgrade'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/README.md') -Raw) -eq 'guide v2') 'merged guide not upgraded'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/min_user_guide.md') -Raw) -eq 'quick start v2') 'quick start not upgraded'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/project_guides/review-test-coverage-guide.md') -Raw) -eq 'team customized guide') 'customized guide overwritten'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AIAugmentation/project_guides/new-feature-guide.md') -Raw) -eq 'new guide') 'new guide missing on upgrade'
    foreach ($path in $protected) {
        Assert ((Get-Content -LiteralPath (Join-Path $target $path) -Raw) -eq 'project-owned content') "modified $path"
    }
    Assert (-not (Test-Path -LiteralPath (Join-Path $target 'AIAugmentation/artifacts/sample.md'))) 'copied sample artifacts'
    $before = Snapshot
    & $updater -Version v1.1.0 -Repository $source -ProjectPath $target
    Assert ((Snapshot) -eq $before) 'reinstall changed contents'
    # Legacy releases may still contain both guides at the repository root.
    Invoke-FixtureGit @('mv', 'AIAugmentation/min_user_guide.md', 'min_user_guide.md')
    Write-File $source 'README.md' 'legacy kit overview'
    Invoke-FixtureGit @('add', '.')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'commit', '--quiet', '-m', 'legacy layout fixture')
    Invoke-FixtureGit @('tag', 'v1.2.0')
    & $updater -Version v1.2.0 -Repository $source -ProjectPath $target
    Assert ((Get-Content -LiteralPath (Join-Path $target 'README.md') -Raw) -eq 'previous README') 'legacy root README was copied'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'min_user_guide.md') -Raw) -eq 'quick start v2') 'legacy quick start not installed'
    $before = Snapshot
    $failed = $false
    try { & $updater -Version v9.9.9 -Repository $source -ProjectPath $target -IterationId ITER-MISSING } catch { $failed = $true }
    Assert $failed 'missing tag did not fail'
    Assert ((Snapshot) -eq $before) 'missing tag changed project'
    Invoke-FixtureGit @('rm', '--quiet', 'AGENTS.team.md')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'commit', '--quiet', '-m', 'incomplete fixture')
    Invoke-FixtureGit @('tag', 'v1.9.0')
    $failed = $false
    try { & $updater -Version v1.9.0 -Repository $source -ProjectPath $target -IterationId ITER-INCOMPLETE } catch { $failed = $true }
    Assert $failed 'incomplete release did not fail'
    Assert ((Snapshot) -eq $before) 'incomplete release changed project'
    # v2.0.0 layout: the kit moves under AI/AI-SDLC/ while skills stay in .agents/skills/.
    [IO.Directory]::CreateDirectory((Join-Path $source 'AI/AI-SDLC')) | Out-Null
    Invoke-FixtureGit @('mv', 'AIAugmentation', 'AI/AI-SDLC/AIAugmentation')
    Invoke-FixtureGit @('mv', 'min_user_guide.md', 'AI/AI-SDLC/AIAugmentation/min_user_guide.md')
    Write-File $source 'AI/AI-SDLC/AGENTS.team.md' 'shared instructions v3'
    Write-File $source 'AI/AI-SDLC/AIAugmentation/README.md' 'guide v3'
    Write-File $source 'AI/AI-SDLC/AIAugmentation/project_guides/review-test-coverage-guide.md' 'starter guide v3'
    Write-File $source '.agents/skills/create-test-cases/SKILL.md' 'creator v3'
    Invoke-FixtureGit @('add', '.')
    Invoke-FixtureGit @('-c', 'user.name=Updater Test', '-c', 'user.email=updater@example.invalid', 'commit', '--quiet', '-m', 'AI/AI-SDLC layout fixture')
    Invoke-FixtureGit @('tag', 'v2.0.0')
    $new = 'AI/AI-SDLC/AIAugmentation'
    # A v1.x project must not get a second, split kit without an explicit migration.
    $failed = $false
    try { & $updater -Version v2.0.0 -Repository $source -ProjectPath $target } catch { $failed = $true }
    Assert $failed 'v2 install beside a v1.x root kit did not stop'
    Assert ((Snapshot) -eq $before) 'unmigrated v2 install changed project'
    & $updater -Version v2.0.0 -Repository $source -ProjectPath $target -MigrateLayout -WhatIf
    Assert ((Snapshot) -eq $before) 'MigrateLayout WhatIf changed project'
    & $updater -Version v2.0.0 -Repository $source -ProjectPath $target -MigrateLayout
    Assert (-not (Test-Path -LiteralPath (Join-Path $target 'AIAugmentation'))) 'root AIAugmentation not moved'
    Assert (-not (Test-Path -LiteralPath (Join-Path $target 'AGENTS.team.md'))) 'root AGENTS.team.md not moved'
    Assert ((Get-Content -LiteralPath (Join-Path $target 'AI/AI-SDLC/AGENTS.team.md') -Raw) -eq 'shared instructions v3') 'team template not installed in new layout'
    Assert ((Get-Content -LiteralPath (Join-Path $target "$new/README.md") -Raw) -eq 'guide v3') 'kit guide not installed in new layout'
    Assert ((Get-Content -LiteralPath (Join-Path $target "$new/min_user_guide.md") -Raw) -eq 'quick start v2') 'quick start not installed in new layout'
    Assert ((Get-Content -LiteralPath (Join-Path $target "$new/skill-kit-version.txt") -Raw).Trim() -eq 'v2.0.0') 'new-layout version'
    Assert ((Get-Content -LiteralPath (Join-Path $target "$new/artifacts/ITER-001/Requirements/requirements.md") -Raw) -eq 'existing requirements') 'artifacts not migrated'
    Assert (@(Get-ChildItem -LiteralPath (Join-Path $target "$new/artifacts/ITER-OTHER") -Force).Count -eq 1) 'other iteration not migrated'
    Assert ((Get-Content -LiteralPath (Join-Path $target "$new/project_guides/review-test-coverage-guide.md") -Raw) -eq 'team customized guide') 'customized guide overwritten during migration'
    Assert ((Get-Content -LiteralPath (Join-Path $target '.agents/skills/create-test-cases/SKILL.md') -Raw) -eq 'creator v3') 'skill not updated from new layout'
    foreach ($phase in $phases) {
        Assert (Test-Path -LiteralPath (Join-Path $target "$new/artifacts/ITER-001/$phase") -PathType Container) "missing new-layout phase: $phase"
    }
    foreach ($path in $protected) {
        $moved = if ($path.StartsWith('AIAugmentation/')) { 'AI/AI-SDLC/' + $path } else { $path }
        Assert ((Get-Content -LiteralPath (Join-Path $target $moved) -Raw) -eq 'project-owned content') "modified $moved"
    }
    Assert ((Get-Content -LiteralPath (Join-Path $target 'README.md') -Raw) -eq 'previous README') 'root README overwritten by v2'
    $before = Snapshot
    & $updater -Version v2.0.0 -Repository $source -ProjectPath $target
    Assert ((Snapshot) -eq $before) 'v2 reinstall changed contents'
    $failed = $false
    try { & $updater -Version v1.1.0 -Repository $source -ProjectPath $target } catch { $failed = $true }
    Assert $failed 'v1.x release installed into a v2 layout'
    Assert ((Snapshot) -eq $before) 'rejected v1.x install changed project'
    # Fresh v2 project, migration refusals.
    $target = Join-Path $sandbox 'fresh v2 project'
    [IO.Directory]::CreateDirectory($target) | Out-Null
    & $updater -Version v2.0.0 -Repository $source -ProjectPath $target
    Assert (-not (Test-Path -LiteralPath (Join-Path $target 'AIAugmentation'))) 'fresh v2 install created a root kit'
    Assert (Test-Path -LiteralPath (Join-Path $target "$new/templates/README.md") -PathType Leaf) 'fresh v2 templates missing'
    Assert (Test-Path -LiteralPath (Join-Path $target "$new/artifacts/ITER-001/Requirements") -PathType Container) 'fresh v2 phases missing'
    $failed = $false
    try { & $updater -Version v1.1.0 -Repository $source -ProjectPath (Join-Path $sandbox 'project with spaces') -MigrateLayout } catch { $failed = $true }
    Assert $failed 'MigrateLayout accepted a v1.x release'
    $target = Join-Path $sandbox ('migrate-conflict-' + [guid]::NewGuid().ToString('N'))
    Write-File $target 'AIAugmentation/artifacts/old.md' 'old'
    Write-File $target 'AI/AI-SDLC/AIAugmentation/artifacts/new.md' 'new'
    $before = Snapshot
    $failed = $false
    try { & $updater -Version v2.0.0 -Repository $source -ProjectPath $target -MigrateLayout } catch { $failed = $true }
    Assert $failed 'migration over an existing AI/AI-SDLC kit did not stop'
    Assert ((Snapshot) -eq $before) 'refused migration changed project'
    Write-Output "PASS: preview, default/custom iteration folders, invalid names, directory conflicts, install, upgrade, new skill, preservation, reinstall, legacy layout, missing tag, incomplete release, AI/AI-SDLC layout, migration and its refusals."
    $passed = $true
} finally {
    if ($passed -and -not $KeepFixtures) {
        # Fixture Git repositories contain read-only object files, so force the removal.
        Remove-Item -LiteralPath $sandbox -Recurse -Force -ErrorAction SilentlyContinue
        if (Test-Path -LiteralPath $sandbox) { Write-Warning "Could not remove fixtures: $sandbox" }
    } else {
        Write-Output "Fixtures kept for inspection: $sandbox"
    }
}
