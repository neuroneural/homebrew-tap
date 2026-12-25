class Brainchop < Formula
  desc "Fast, zero-dependency neuroimaging segmentation and skull stripping"
  homepage "https://brainchop.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/neuroneural/brainchop-core/releases/download/v1.2.3/brainchop-1.2.3-macos-arm64.tar.gz"
      sha256 "1932d96a6e17de3fd929248cbb01da19d00e7cb5035a8a22cd753317ef3bf774"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/neuroneural/brainchop-core/releases/download/v1.2.3/brainchop-1.2.3-linux-x86_64.tar.gz"
      sha256 "0d5379455a8e495b2880042de38f505ee5fa03116f96d4393bd450449ac98f43"
    end
  end

  def install
    bin.install "brainchop"
    bin.install "brainchop-mindgrab"
    bin.install "brainchop-mindgrab-fast"
    bin.install "brainchop-mindmap-fast"
    bin.install "brainchop-mindmap"
    bin.install "brainchop-mindsnap"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "brainchop #{version}", shell_output("#{bin}/brainchop --version")
    list_output = shell_output("#{bin}/brainchop --list")
    assert_match "mindgrab", list_output
    assert_match "mindgrab-fast", list_output
    assert_match "mindmap-fast", list_output
    assert_match "mindmap", list_output
    assert_match "mindsnap", list_output
  end
end
