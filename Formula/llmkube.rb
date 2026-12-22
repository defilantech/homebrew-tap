class Llmkube < Formula
  desc "GPU-accelerated Kubernetes operator for local LLM inference"
  homepage "https://github.com/defilantech/LLMKube"
  version "0.11.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.4/LLMKube_0.11.4_darwin_arm64.tar.gz"
      sha256 "37a7c34ad8ca342e1b5447266eea309d5ea87fb5e9463e082e7a67ce1e79f1b7"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.4/LLMKube_0.11.4_darwin_amd64.tar.gz"
      sha256 "8ec4376ed86c31fce2e782dbcefa28990ec0900b1a36cdc42a56e99e6a7fecfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.4/LLMKube_0.11.4_linux_arm64.tar.gz"
      sha256 "7e12c7ce6416dd678bbf5babbf559610a6500638e22bd146c54f41943aa16273"
    end
    on_intel do
      url "https://github.com/defilantech/LLMKube/releases/download/v0.11.4/LLMKube_0.11.4_linux_amd64.tar.gz"
      sha256 "1f20b3a89d2dff95ac4ff70f4b9cd0bee3efc383bf751ae641fe750903f24d37"
    end
  end

  def install
    bin.install "llmkube"
  end

  test do
    assert_match "llmkube", shell_output("#{bin}/llmkube version 2>&1")
  end
end
