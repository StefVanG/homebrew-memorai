class Memorai < Formula
  desc "Local memory for coding agents that you govern"
  homepage "https://github.com/StefVanG/memorAI"
  version "0.2.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/StefVanG/memorAI/releases/download/v0.2.0/memorai_0.2.0_darwin_arm64.tar.gz"
      sha256 "a9a2e5c7d180a745b4d34677f579cac3d3d2fe69ee0bafcdecbaa3a180f19e4f"
    end
    on_intel do
      url "https://github.com/StefVanG/memorAI/releases/download/v0.2.0/memorai_0.2.0_darwin_amd64.tar.gz"
      sha256 "644ab7c01cee318927ec9a647e5872041b4ff8ce1f54fa79f4d6f8a95e29ed6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StefVanG/memorAI/releases/download/v0.2.0/memorai_0.2.0_linux_arm64.tar.gz"
      sha256 "f325d3c0881d041d3639c713942de746cbddfcf541d2bc1920a984d6efdb398b"
    end
    on_intel do
      url "https://github.com/StefVanG/memorAI/releases/download/v0.2.0/memorai_0.2.0_linux_amd64.tar.gz"
      sha256 "e4746aa648f5ed5fa773fdf32131fbd725b319134b49c732a95ff17abc6e2e5e"
    end
  end

  def install
    bin.install "memorai"
  end

  test do
    ENV["MEMORAI_HOME"] = (testpath/"mh").to_s
    # On a terminal init asks which folders hold your repos; brew test
    # may run on one, so stdin is empty and init takes the defaults.
    shell_output("#{bin}/memorai init </dev/null")
    assert_path_exists testpath/"mh/config.json"
    assert_match version.to_s, shell_output("#{bin}/memorai version")
  end
end
