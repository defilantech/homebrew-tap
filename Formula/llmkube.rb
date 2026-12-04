class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.0/LLMKube_0.11.0_darwin_arm64.tar.gz"
      sha256 "adb351cfb3f8e2e4b26e95dcff5203d76806546b5620d7741fb59ebe54795b30"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.0/LLMKube_0.11.0_darwin_amd64.tar.gz"
      sha256 "89297edc2d7e615ce41785fbe7f5859f6d1519058d8d354af78505068380e635"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.0/LLMKube_0.11.0_linux_arm64.tar.gz"
      sha256 "4c88f932ed216aa3612a779b99871eeec05312cb57ac9ed4a50928ac880984e7"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.0/LLMKube_0.11.0_linux_amd64.tar.gz"
      sha256 "89c61369bf3a88c48f7ed04e76fb7fd828727e1018d81e0347c02f7cb12e9511"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
