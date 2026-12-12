class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.2/LLMKube_0.11.2_darwin_arm64.tar.gz"
      sha256 "bd29b3abe437420af5613698c73cefaa4263550656f940a9d096106407bc2fcd"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.2/LLMKube_0.11.2_darwin_amd64.tar.gz"
      sha256 "6dc1743f39540db8e44cd75fd166d8c33a88095db26e804ce89f37d1e2a39c5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.2/LLMKube_0.11.2_linux_arm64.tar.gz"
      sha256 "f954ec96998551bd6f48a50747ad14ef91eeead53a0bb24439eebf13bc5dbde2"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.2/LLMKube_0.11.2_linux_amd64.tar.gz"
      sha256 "6e85684597d8ec76a64afd270f0203323f18d395efbba6a5c8e3e803fd74945d"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
