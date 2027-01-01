class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.6/LLMKube_0.11.6_darwin_arm64.tar.gz"
      sha256 "add4e33297fcdb1a08c17434c92361a84d618908738eb19ba24717bf0106ce5e"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.6/LLMKube_0.11.6_darwin_amd64.tar.gz"
      sha256 "f1e2a1416104220010b11b3b7655a4622f0126a4ae1ebb204fb7960e2ef3b77e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.6/LLMKube_0.11.6_linux_arm64.tar.gz"
      sha256 "0f2ab9db965a315a8ad6f8465fe38e49d0916967b65a3a9dda5e7c1db395a2cc"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.6/LLMKube_0.11.6_linux_amd64.tar.gz"
      sha256 "419502767b695a40455d2d7d88c16d65bc3d0110a8acf7ac4162a2192fa4d1f0"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
