# Released from a private repo: downloading needs a GitHub token, read at
# install time from /run/agenix/github-release-read-token. See README.md.
# Bumped by .github/workflows/bump.yml when a release is published.
cask "forked-secretive" do
  token_path = "/run/agenix/github-release-read-token"
  gh_token = File.exist?(token_path) ? File.read(token_path).strip : ""

  version "4.4.0"
  sha256 "cd90d7eadd40c23fb5d39d046a5aaa1e7435d330cd4125d79834425d54c1d853"

  # asset: Forked.Secretive.v4.4.0.dmg
  url "https://api.github.com/repos/atomicdude-org/secretive/releases/assets/912529041",
      header: ["Authorization: Bearer #{gh_token}", "Accept: application/octet-stream"]
  name "Forked Secretive"
  desc "Fork of Secretive, SSH keys in the Secure Enclave"
  homepage "https://github.com/atomicdude-org/secretive"

  depends_on :macos

  app "Forked Secretive.app"
end
