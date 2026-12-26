# Released from a private repo: downloading needs a GitHub token, read at
# install time from /run/agenix/github-release-read-token. See README.md.
# Bumped by .github/workflows/bump.yml when a release is published.
cask "nanazip" do
  token_path = "/run/agenix/github-release-read-token"
  gh_token = File.exist?(token_path) ? File.read(token_path).strip : ""

  version "1.0.1"
  sha256 "e779dc70467fe1d5d7353282da40e71daaf4ac148069fd260c6c2ddf05829b5c"

  # asset: NanaZip-1.0.1.dmg
  url "https://api.github.com/repos/atomicdude-org/mac-7zip/releases/assets/634381515",
      header: ["Authorization: Bearer #{gh_token}", "Accept: application/octet-stream"]
  name "NanaZip"
  desc "7-Zip based archive manager"
  homepage "https://github.com/atomicdude-org/mac-7zip"

  depends_on :macos

  app "NanaZip.app"
end
