class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.2/socair_0.1.2_darwin_arm64"
      sha256 "ecef0d41cb17f0e556249ad0e3babc5baa64ead4d483877d27bbec3c81112f75"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.2/socair_0.1.2_darwin_amd64"
      sha256 "f6e3b14bf94d962c5a9674d719787f03c223e4980f2fce7ca67a99ca3a7e7a2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.2/socair_0.1.2_linux_arm64"
      sha256 "313d657b1f114439820ae81a1c8f4679e95837d085c76a4d8c64eb6cf1e416ac"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.2/socair_0.1.2_linux_amd64"
      sha256 "22d2cc2f3cb4d11e997ab7f9eababf3e129ad88c98ffd949fcfa872c54cb1f3f"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
