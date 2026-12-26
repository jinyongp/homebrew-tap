# releaseway-version: 1.4.4
# releaseway-source-commit: 89cb0a6eb852c26b90b0664fad22ae8cbc40ef22
class OpenapiSdkgen < Formula
  desc "Generate application SDK source from OpenAPI documents"
  homepage "https://jinyongp.github.io/openapi-sdkgen/"
  url "https://github.com/jinyongp/openapi-sdkgen/archive/89cb0a6eb852c26b90b0664fad22ae8cbc40ef22.tar.gz"
  version "1.4.4"
  sha256 "49145f0264556492e91cb4444da1c2a2856e4b00878f107c3b61d13dea3046ce"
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
