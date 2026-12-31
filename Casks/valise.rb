# Released from a private repo: downloading needs a GitHub token, read at
# install time from /run/agenix/github-release-read-token. See README.md.
# Bumped by .github/workflows/bump.yml when a release is published.
cask "valise" do
  token_path = "/run/agenix/github-release-read-token"
  gh_token = File.exist?(token_path) ? File.read(token_path).strip : ""

  version "1.1.2"
  sha256 "6ceae7124756687e0cc9a7f60f809bb8bb34db9371d2a931c3af78afc5927b1c"

  # asset: Valise-1.1.2.dmg
  url "https://api.github.com/repos/atomicdude-org/valise/releases/assets/980498274",
      header: ["Authorization: Bearer #{gh_token}", "Accept: application/octet-stream"]
  name "Valise"
  desc "Archive manager based on NanaZip and 7-Zip"
  homepage "https://github.com/atomicdude-org/valise"

  depends_on macos: ">= :sonoma"

  app "Valise.app"
end
