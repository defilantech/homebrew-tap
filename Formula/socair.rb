class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.0-rc.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.18/socair_0.1.0-rc.18_darwin_arm64"
      sha256 "27cfd6cf1a10e734ea7cab80e38b04decb2a41b5ce37e2f2431c6ec2895c6d42"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.18/socair_0.1.0-rc.18_darwin_amd64"
      sha256 "bc2ebf492b9de62c8039fedd883e2fd5c68b93de074a804346accff70b0834a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.18/socair_0.1.0-rc.18_linux_arm64"
      sha256 "a9f71c913221b3e74e2e7161269d22f680a5c61d43730b95c947c1f0bfcef0cf"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.18/socair_0.1.0-rc.18_linux_amd64"
      sha256 "8cdffdaa0ba8b897ed619c4b495f8cb8288104b89f67bbc7b8355cfda6ec3c3a"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
