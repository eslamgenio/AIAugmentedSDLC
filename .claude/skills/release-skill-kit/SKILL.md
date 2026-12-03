---
name: release-skill-kit
description: Release a new version of the Dev Skill Kit in this repository. Bumps the version text in a PR, then after the merge tags it, pushes the tag to GitHub and GitLab, checks the published tag by installing it, and finally reports whether local, GitHub and GitLab are in sync. Use when asked to release, tag or publish a kit version (for example "/release-skill-kit v2.0.3" or "release the kit").
---

# Release the Dev Skill Kit

Argument: the new version, `vMAJOR.MINOR.PATCH` (for example `v2.0.3`). If it is
missing, read the latest tag (`git tag --sort=-v:refname | Select-Object -First 1`),
propose the next patch version and ask which to use.

Remotes: `origin` is GitHub (`eslamgenio/AIAugmentedSDLC`), `gitlab` is the GitLab
mirror. The release branch is `main`. Run git commands from the repository root.

## Rules

- Never move, delete or re-push a published tag. If a released tag is wrong, fix it
  in a new version.
- Never push to `main` directly; the version bump goes through a PR that the person merges.
- Ask before pushing anything, and before deleting a branch, unless the person already
  said to in this conversation.
- `.agents/skills/` ships to team projects through the updater. Release tooling (like
  this skill) belongs in `.claude/`, never in `.agents/skills/`.

## 1. Bump the version text (PR)

1. Start from an up-to-date `main` with a clean working tree:
   `git checkout main; git pull --ff-only origin main; git status --short` (must be empty).
   Check the new version is not already a tag on either remote
   (`git ls-remote --tags origin <version>` and the same for `gitlab`).
2. Create branch `chore/<version>`.
3. Replace the previous version with the new one only where it names the current release:
   - `AI/AI-SDLC/AIAugmentation/README.md`: the "Available today" line, the install,
     update and `-IterationId` example commands, the `-MigrateLayout` upgrade commands,
     the "`vX.Y.Z` must be a published tag" line and the maintainer "for example" line.
   - `AI/AI-SDLC/update-skill-kit.ps1`: the `.EXAMPLE` lines.
   - `AI/AI-SDLC/tests/check-skills.ps1` (local, gitignored): the expected version in the
     C2 version check and its INFO message.
   Leave `v2.0.0` wherever it names the release that moved the kit into `AI/AI-SDLC/`
   (README "Releases before v2.0.0", "Upgrade from v1.x", the updater's layout checks).
   Then `git grep -n '<previous version>'` and review every remaining hit.
4. Run both tests from `AI/AI-SDLC` and stop on any failure:
   - `& '.\tests\test-update-skill-kit.ps1'` must end with `PASS`.
   - `& '.\tests\check-skills.ps1'` must report `FAIL: 0` (and no version WARN).
5. Commit as "Bump kit version to <version>", push the branch to `origin`, open a PR
   to `main` titled the same, assign and request review from the person, and send
   them the link. Wait for them to say it is merged.

## 2. Tag and publish (after the merge)

1. `git checkout main; git fetch origin; git merge --ff-only origin/main`.
   Confirm with `gh pr view` that the PR is merged and that `HEAD` is its merge commit.
2. Create an annotated tag on that commit:
   `git tag -a <version> <merge-sha> -m "<version>: <one-line summary>"` and a short body
   listing what changed for teams (look at the commits since the previous tag).
3. Push: `git push origin <version>`, then `git push gitlab main <version>`.
   If GitLab `main` is not a fast-forward, stop and report; do not force-push.

## 3. Check the published tag

Install the tag from GitHub into a new empty folder under `$env:TEMP`:
`& '.\AI\AI-SDLC\update-skill-kit.ps1' -Version <version> -ProjectPath <empty folder>`.
Confirm it reports the merge commit, that
`AI/AI-SDLC/AIAugmentation/skill-kit-version.txt` contains `<version>`, and that the
installed README's "Available today" line names `<version>`.

## 4. Clean up

Ask whether to delete the merged branch. On a yes, check it is merged
(`git merge-base --is-ancestor <branch> main`), then `git push origin --delete <branch>`,
`git branch -d <branch>` and `git fetch --prune origin`.

## 5. Validate sync and report

Always finish with this check, even if an earlier step failed:

```powershell
git fetch --quiet origin --tags --prune
git fetch --quiet gitlab --tags --prune
$local  = git rev-parse main
$github = (git ls-remote origin refs/heads/main).Split("`t")[0]
$gitlab = (git ls-remote gitlab refs/heads/main).Split("`t")[0]
$tagGh  = (git ls-remote origin "refs/tags/<version>^{}").Split("`t")[0]
$tagGl  = (git ls-remote gitlab "refs/tags/<version>^{}").Split("`t")[0]
$tagsGh = git ls-remote --tags origin | Sort-Object
$tagsGl = git ls-remote --tags gitlab | Sort-Object
$tagDiff = Compare-Object $tagsGh $tagsGl
$dirty  = git status --short
git ls-remote --heads origin
git ls-remote --heads gitlab
git branch
```

Report to the person as a short table, then one line with the verdict:

| Check | Local | GitHub | GitLab |
|---|---|---|---|
| `main` commit | short SHA | short SHA | short SHA |
| `<version>` tag points to | n/a | short SHA | short SHA |
| Tag lists identical | n/a | yes/no (list differences) | |
| Other branches | list | list | list |
| Working tree | clean/dirty | | |

The verdict is **In sync** only when all three `main` SHAs match, the tag points to the
same commit on both remotes, the two tag lists are identical and the working tree is
clean. Otherwise say **Not in sync** and name each difference and the command that would
fix it, and ask before running any push or delete.
