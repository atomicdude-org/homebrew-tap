# atomicdude-org Homebrew tap

Casks for our own apps. The casks are public; the DMGs are released from
private repos, so installing needs a token with read access, read from
`/run/agenix/github-release-read-token`. Never put a token in this repo.

## Automatic bumps

Each app repo calls `.github/workflows/bump.yml` when a release is published.
Add this file to the app repo as `.github/workflows/bump-cask.yml`:

```yaml
name: Bump Homebrew cask
on:
  release:
    types: [published]
jobs:
  bump:
    permissions:
      contents: read
    uses: atomicdude-org/homebrew-tap/.github/workflows/bump.yml@main
    with:
      cask: valise # notch-hider | bayokeep; forked-secretive: see below
    secrets:
      tap_deploy_key: ${{ secrets.TAP_DEPLOY_KEY }}
```

Attach the DMG before publishing the release, since the bump reads it from
there. The cask must already exist here.

`TAP_DEPLOY_KEY` is the private half of this repo's `tap-bump` deploy key,
which can write to this repo only. Set it as an Actions secret in each app
repo: organization secrets don't reach private repos on the free plan.

### When CI publishes the release

The file above never runs for a release that a workflow publishes with its own
`GITHUB_TOKEN`: GitHub starts no workflow from events that token causes. Call
`bump.yml` from the release workflow instead, as a last job after the one that
uploads the DMG. `secretive` does this in its `release.yml`:

```yaml
  bump-cask:
    needs: build
    permissions:
      contents: read
    uses: atomicdude-org/homebrew-tap/.github/workflows/bump.yml@main
    with:
      cask: forked-secretive
    secrets:
      tap_deploy_key: ${{ secrets.TAP_DEPLOY_KEY }}
```

A draft that CI creates and a person publishes is fine with the first form.

## By hand

```sh
scripts/bump-cask.sh valise
```
