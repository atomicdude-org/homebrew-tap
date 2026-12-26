# Released from a private repo: downloading needs a GitHub token, read at
# install time from /run/agenix/github-release-read-token. See README.md.
# Bumped by .github/workflows/bump.yml when a release is published.
cask "notch-hider" do
  token_path = "/run/agenix/github-release-read-token"
  gh_token = File.exist?(token_path) ? File.read(token_path).strip : ""

  version "1.0.0"
  sha256 "d114c5bd32f16a37d63ddee6068c0f9256b27414e284536291fa830ba876e743"

  # asset: NotchHider-1.0.0.dmg
  url "https://api.github.com/repos/atomicdude-org/notch-hider/releases/assets/630960033",
      header: ["Authorization: Bearer #{gh_token}", "Accept: application/octet-stream"]
  name "Notch Hider"
  desc "Hides the MacBook notch"
  homepage "https://github.com/atomicdude-org/notch-hider"

  depends_on macos: :sequoia

  app "NotchHider.app"
end
