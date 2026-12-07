class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.1/LLMKube_0.11.1_darwin_arm64.tar.gz"
      sha256 "dab19053a9feb6403ac3d0bff0844171a6dfd9b611876d2596f7bb1cac14e0a4"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.1/LLMKube_0.11.1_darwin_amd64.tar.gz"
      sha256 "22ee5099e738502fdd4671a1fb8a46970128091760a5d343528556c082bbef2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.1/LLMKube_0.11.1_linux_arm64.tar.gz"
      sha256 "79c3698e2f853e66ed649487a33888ec94e7b1a1e439f1e5730b5fc48acab2c1"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.1/LLMKube_0.11.1_linux_amd64.tar.gz"
      sha256 "9430963f2b4292ab457e983ea70f3ce10ffd3757051c6c69365e66c2b48b709d"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
