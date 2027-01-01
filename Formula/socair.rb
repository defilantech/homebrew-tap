class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.3/socair_0.1.3_darwin_arm64"
      sha256 "9ef9aea980e468ae6209bb83a6d5042f58db3772356d7936d06e31339998cfc8"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.3/socair_0.1.3_darwin_amd64"
      sha256 "120be2f44ff2c0a0a39fe3bb4962322617c03d9b4c2e0c642bb0e50c22e8947a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.3/socair_0.1.3_linux_arm64"
      sha256 "32f212f41b40b8c056813386a45a012843533894cc8f39f78345366fb3cd6f40"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.3/socair_0.1.3_linux_amd64"
      sha256 "194593aa7cca06e222e15c33eeffbc6e00b5264fe38b522517acf73a704ca44f"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
