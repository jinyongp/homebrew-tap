# releaseway-version: 0.4.0
# releaseway-source-commit: cd19c32bf3e266a97b656080bfa1e9c845ad767b
class Migra < Formula
  desc "Plan, apply, and track database migrations"
  homepage "https://github.com/jinyongp/migra"
  url "https://github.com/jinyongp/migra/releases/download/v0.4.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
  sha256 "f14f844afa3d04f61691b88df8b4afb2333f32aa625b5f8c5cbd6b1a5763d3ca"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.4.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
      sha256 "f14f844afa3d04f61691b88df8b4afb2333f32aa625b5f8c5cbd6b1a5763d3ca"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.4.0/migra-homebrew-x86_64-apple-darwin.tar.gz"
      sha256 "13ceb5759c40949198722bba226f0e6092f596d0904a7b7d971151f45c291044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.4.0/migra-homebrew-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7381b4f95d03c679c13d4f986bb403acd8591d5cbcc0919db03e6207dad54562"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.4.0/migra-homebrew-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e71eef7cdfe91f1e491cfa50959b444439735c480a36224a73fa597fd570509"
    end
  end

  version "0.4.0" if version.to_s != "0.4.0"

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
