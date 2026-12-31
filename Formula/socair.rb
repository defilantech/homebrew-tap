class Socair < Formula
  desc "Signed assurance attestations for open-weight AI models"
  homepage "https://socair.ai"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.1/socair_0.1.1_darwin_arm64"
      sha256 "f7fc8f0f6663cf1a48d0b4367cd012e497bdec529163905e710f50b1f49be261"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.1/socair_0.1.1_darwin_amd64"
      sha256 "56da4e1fd58f73e907fd2fed49a93451132400742971e56b5a281f6524ec7447"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/socair/releases/download/v0.1.1/socair_0.1.1_linux_arm64"
      sha256 "3a012e3a5877b760e9f11b439d3b9751388738ad7fec9fe2fe37c5860ddafe5a"
    end
    on_intel do
      url "https://github.com/defilantech/socair/releases/download/v0.1.1/socair_0.1.1_linux_amd64"
      sha256 "dbf8d0cc8c36d9f21c4daa6be6fdd090735ec643a16c5c503d20e13e5487fcf6"
    end
  end

  def install
    bin.install Dir["socair_*"].first => "socair"
  end

  test do
    assert_equal "socair #{version}", shell_output("#{bin}/socair version").strip
  end
end
