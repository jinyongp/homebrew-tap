# releaseway-version: 0.6.0
# releaseway-source-commit: 2e99e654e32e07de6bfd0c206eceb260173f2bdc
class Migra < Formula
  desc "Plan, apply, and track database migrations"
  homepage "https://github.com/jinyongp/migra"
  url "https://github.com/jinyongp/migra/releases/download/v0.6.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
  sha256 "cdc182e300484870f4c2f3fbbc2eb6445c06e965631453a5c53053bb6a6e7735"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.6.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
      sha256 "cdc182e300484870f4c2f3fbbc2eb6445c06e965631453a5c53053bb6a6e7735"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.6.0/migra-homebrew-x86_64-apple-darwin.tar.gz"
      sha256 "a30ff312f8f1e078a1e4606ff75298db2c49123ed7ca5e5f56da2f116e42c1bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.6.0/migra-homebrew-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66bfcfc245a7cee5dbe4b75f2919c1a4c6303e3ff785c20d8767854b0e1010f6"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.6.0/migra-homebrew-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b961625bd54d3683671923bb80eaf561222b0fb8f641b4e4894021cf2ea97f4"
    end
  end

  version "0.6.0" if version.to_s != "0.6.0"

  def install
    assets = Dir["*"]
    archive = Dir["migra-*.tar"].fetch(0)
    system "tar", "-xf", archive, "migra", "completion.sh"
    libexec.install "migra"
    (libexec/"migra-release").install assets
    bin.install_symlink libexec/"migra"
    bash_completion.install "completion.sh" => "migra"
  end

  test do
    image = JSON.parse(shell_output("#{bin}/migra version --output json")).fetch("data")
    package = libexec/"migra-release"
    descriptor = package/"bundle.json"
    assert_equal "sha256:#{descriptor.sha256}", (package/"bundle.sha256").read
    bundle = JSON.parse(descriptor.read)
    manifest = bundle.fetch("release_manifest")
    assert_equal version.to_s, manifest.fetch("version")
    assert_equal version.to_s, image.fetch("version").split("+").first
    platform = manifest.fetch("platforms").find { |entry| entry.fetch("target") == image.fetch("target") }
    executable_path = platform.fetch("executable_member")
    executable = platform.fetch("members").find { |member| member.fetch("path") == executable_path }
    assert_equal executable.fetch("blob").fetch("digest"), image.fetch("executable_digest")
    bundle.fetch("assets").each { |asset| assert_path_exists package/asset.fetch("path") }
    assert_path_exists bash_completion/"migra"
    assert_match "brew upgrade jinyongp/tap/migra", shell_output("#{bin}/migra update --no-input 2>&1", 2)
    refute_path_exists testpath/".migra"
  end
end
