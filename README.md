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
      cask: nanazip # forked-secretive | notch-hider
    secrets:
      tap_deploy_key: ${{ secrets.TAP_DEPLOY_KEY }}
```

`TAP_DEPLOY_KEY` is the private half of a deploy key with write access to this
repo only.

## By hand

```sh
scripts/bump-cask.sh nanazip
```
