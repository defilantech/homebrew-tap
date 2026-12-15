class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.3/LLMKube_0.11.3_darwin_arm64.tar.gz"
      sha256 "e7dba55ec0e5912a3204e77ec31372ad0f2ce31112e842f2b6c4e950c4d20afc"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.3/LLMKube_0.11.3_darwin_amd64.tar.gz"
      sha256 "88087c6900a83fbbbe77de7c2337e4736c4d317fd1eaa5691577725f7d92120c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.3/LLMKube_0.11.3_linux_arm64.tar.gz"
      sha256 "3f2415367e40f940dd319d59c573867600139f599fcb88bcb559eb2bf843de77"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.3/LLMKube_0.11.3_linux_amd64.tar.gz"
      sha256 "8ce0f36158e2950da71bd242ca5765669093f278908691da84feca7fc95d8a02"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
