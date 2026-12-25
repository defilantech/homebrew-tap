class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.0-rc.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.13/socair_0.1.0-rc.13_darwin_arm64"
      sha256 "f6948348c6b578121fcb51ecd73ea7313fc3c568d58d5608097e842bf6781fce"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.13/socair_0.1.0-rc.13_darwin_amd64"
      sha256 "40788bdf4e44561ff0a580d3270778364db90ef5b17dd92f14667cce44dfc32c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.13/socair_0.1.0-rc.13_linux_arm64"
      sha256 "f90c8895eb14da953fe8f92cae780f14f6638b6aceacfdd981f6254e62a39726"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0-rc.13/socair_0.1.0-rc.13_linux_amd64"
      sha256 "cf6460cc343431a4e333615dbde8a4eb26ecc6ff9ffc739a91ce2f19ac4ecf85"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
