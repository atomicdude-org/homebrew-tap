# Released from a private repo: downloading needs a GitHub token, read at
# install time from /run/agenix/github-release-read-token. See README.md.
# Bumped by .github/workflows/bump.yml when a release is published.
cask "valise" do
  token_path = "/run/agenix/github-release-read-token"
  gh_token = File.exist?(token_path) ? File.read(token_path).strip : ""

  version "1.2.0"
  sha256 "2f1076c1bb86b67235ebe610721c66e91b6cb9f2f0dd6aa75e98d11c5fdfed8a"

  # asset: Valise-1.2.0.dmg
  url "https://api.github.com/repos/atomicdude-org/valise/releases/assets/986496450",
      header: ["Authorization: Bearer #{gh_token}", "Accept: application/octet-stream"]
  name "Valise"
  desc "Archive manager based on NanaZip and 7-Zip"
  homepage "https://github.com/atomicdude-org/valise"

  depends_on macos: ">= :sonoma"

  app "Valise.app"
end
