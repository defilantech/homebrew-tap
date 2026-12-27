class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0/socair_0.1.0_darwin_arm64"
      sha256 "a183ce13837abbc51fb975d60000e14193846d656321d80b4228c84066b116a6"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0/socair_0.1.0_darwin_amd64"
      sha256 "1aecd08373305647be102378ecbd790c13c630957dd05d5e28c61bf7429cc918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0/socair_0.1.0_linux_arm64"
      sha256 "f3a3bd1ddc8b8f5558cb494e2d68ec405cfb8708732a8118866964836dd31655"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.0/socair_0.1.0_linux_amd64"
      sha256 "d5ed0f96756004fee7a16ae3111db8f0147eadb960b5e1c88a8d5f0aaf8f5084"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
