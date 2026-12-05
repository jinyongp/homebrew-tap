# releaseway-version: 0.3.0
# releaseway-source-commit: a7c276ee68c31777324ed55edafce675a59ca0a1
class Migra < Formula
  desc "Plan, apply, and track database migrations"
  homepage "https://github.com/jinyongp/migra"
  url "https://github.com/jinyongp/migra/releases/download/v0.3.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
  sha256 "6d27c640523fa209b1a6ddd65678b6736714a0afbf892134bac057548b8c7afd"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.3.0/migra-homebrew-aarch64-apple-darwin.tar.gz"
      sha256 "6d27c640523fa209b1a6ddd65678b6736714a0afbf892134bac057548b8c7afd"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.3.0/migra-homebrew-x86_64-apple-darwin.tar.gz"
      sha256 "8ce2087f7846df90d9abc518cb2a7a8c94dd2e531eaf4f2a7474a2877c15d8e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinyongp/migra/releases/download/v0.3.0/migra-homebrew-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0033f8ff41ff4f514b3e933bf818bcfd31d0f375d460c07999ed136133b79936"
    end
    on_intel do
      url "https://github.com/jinyongp/migra/releases/download/v0.3.0/migra-homebrew-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3aa76ce98cdac7046deac98b7ee7fdfc4d616418e65787e6c80d016319124d25"
    end
  end

  version "0.3.0" if version.to_s != "0.3.0"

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
