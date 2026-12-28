class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.5/LLMKube_0.11.5_darwin_arm64.tar.gz"
      sha256 "bf3603bd38639e79684c8a3351cd7312226424c2f6641d876712477a765de33e"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.5/LLMKube_0.11.5_darwin_amd64.tar.gz"
      sha256 "f9ee8575f02da7041655eb9af0b3c8034c29eeaf137ef7c4f7937bd53c103898"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.5/LLMKube_0.11.5_linux_arm64.tar.gz"
      sha256 "2e808d87ed52287410e3c2ee9d52153a4d6cb50b12d2bdce746ad99731109c98"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.5/LLMKube_0.11.5_linux_amd64.tar.gz"
      sha256 "1632acd7179795b7e2e867979101bd7747890971eb61ffba3f4e15ff4cd1279e"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
