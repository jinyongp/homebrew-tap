# releaseway-version: 1.5.0
# releaseway-source-commit: 06f0940811378ab58873e0c301e499adbf857e16
class OpenapiSdkgen < Formula
  desc "Generate application SDK source from OpenAPI documents"
  homepage "https://jinyongp.github.io/openapi-sdkgen/"
  url "https://github.com/jinyongp/openapi-sdkgen/archive/06f0940811378ab58873e0c301e499adbf857e16.tar.gz"
  version "1.5.0"
  sha256 "30830345f9b1d7ff3ccfdcebfa12eb91efed4985448173124a050ede61fa0335"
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
