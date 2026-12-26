# releaseway-version: 1.5.2
# releaseway-source-commit: 1acc3b492eb62bb1ae9f445ef0c57950552e756c
class OpenapiSdkgen < Formula
  desc "Generate application SDK source from OpenAPI documents"
  homepage "https://jinyongp.github.io/openapi-sdkgen/"
  url "https://github.com/jinyongp/openapi-sdkgen/archive/1acc3b492eb62bb1ae9f445ef0c57950552e756c.tar.gz"
  version "1.5.2"
  sha256 "9ed18084889fc09ae6a1e0de682376bd4339010b1cb48cf742e466df3e8bbeb9"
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
