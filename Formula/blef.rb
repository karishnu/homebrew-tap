class Blef < Formula
  desc "Checks a shell command before running it"
  homepage "https://github.com/karishnu/blef"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/karishnu/homebrew-tap/releases/download/blef-0.1.0/blef-0.1.0-macos-arm64.tar.gz"
    sha256 "c59090936f0fb4f5e0c6505118dde184a60e10a8b3cc8b84b28db77abe785b09"
  end
  on_intel do
    url "https://github.com/karishnu/homebrew-tap/releases/download/blef-0.1.0/blef-0.1.0-macos-x86_64.tar.gz"
    sha256 "31ae2b0854bddda09b3a0480d6c5d558fe68b9738b1d5253850e174693511312"
  end

  depends_on macos: :sequoia

  def install
    bin.install "blef"
  end

  def caveats
    <<~EOS
      blef needs your own Cloudflare account ID and API token:
        blef --setup
    EOS
  end

  test do
    assert_equal "run 0\n", shell_output("#{bin}/blef -n cat notes.txt")
  end
end
