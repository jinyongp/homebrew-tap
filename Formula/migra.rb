# releaseway-version: 0.5.0
# releaseway-source-commit: 0231856b6bb4fbb43e74b85cae48b0fc2a92fb6c
class Migra < Formula
  desc "Plan, apply, and track database migrations"
  homepage "https://github.com/jinyongp/migra"
  url "https://github.com/jinyongp/migra/releases/download/v0.5.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
  sha256 "fc3c85294047413239cddd66ad079dd0672064824491197a9c65dbbe1e03819c"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.5.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
      sha256 "fc3c85294047413239cddd66ad079dd0672064824491197a9c65dbbe1e03819c"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.5.0/migra-homebrew-x86_64-apple-darwin.tar.gz"
      sha256 "028933a384b4cb20f4288d896a0fc2773a472cce13c91906ce1243d82e85b2f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.5.0/migra-homebrew-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9be98fed0c2d34b0976be9e88805d6a3a75b8b5cd24e807264201c7ed147014"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.5.0/migra-homebrew-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "734b14c2b55751b8c14d82711bb5db52184f2ddd1047581410a99bc13d20b4ed"
    end
  end

  version "0.5.0" if version.to_s != "0.5.0"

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
