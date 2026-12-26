# releaseway-version: 1.4.3
# releaseway-source-commit: 161f068efdad2685e561ce0e75824eafeafe5f24
class OpenapiSdkgen < Formula
  desc "Generate application SDK source from OpenAPI documents"
  homepage "https://jinyongp.github.io/openapi-sdkgen/"
  url "https://github.com/jinyongp/openapi-sdkgen/archive/161f068efdad2685e561ce0e75824eafeafe5f24.tar.gz"
  version "1.4.3"
  sha256 "fe6939d895e3e554ba1ac9ea2b0817c22dc7ac9513ffebcc0e1349b2252c7e73"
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
