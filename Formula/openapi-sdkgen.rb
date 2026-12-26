# releaseway-version: 1.5.1
# releaseway-source-commit: 22a4f583204abf3337a8f7ef3c517e7b8fadecaa
class OpenapiSdkgen < Formula
  desc "Generate application SDK source from OpenAPI documents"
  homepage "https://jinyongp.github.io/openapi-sdkgen/"
  url "https://github.com/jinyongp/openapi-sdkgen/archive/22a4f583204abf3337a8f7ef3c517e7b8fadecaa.tar.gz"
  version "1.5.1"
  sha256 "c2af2ff09c58710593c92858b1afda92bb9cd74356f60ff7c8476cdc3bb72d88"
  license "Apache-2.0"
  version_scheme 1

  depends_on "go" => :build

  def install
    system "go", "build", "-trimpath", "-ldflags=-s -w -X main.version=#{version}", "-o", bin/"openapi-sdkgen", "./cmd/openapi-sdkgen"
  end

  test do
    assert_equal "openapi-sdkgen #{version}\n", shell_output("#{bin}/openapi-sdkgen --version")
    system bin/"openapi-sdkgen", "--help"
  end
end
