class Ramcap < Formula
  desc "Run a command with a memory cap that covers everything it starts"
  homepage "https://github.com/SauravKanchan/ramcap"
  url "https://github.com/SauravKanchan/ramcap/releases/download/v0.1.0/ramcap-macos-arm64.tar.gz"
  sha256 "5c4337c4305dd593fb84cccb84b68b8eeef3920eca0c05beb475d9c902225e62"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ramcap"
  end

  test do
    assert_equal "ramcap #{version}\n", shell_output("#{bin}/ramcap --version")
    # Holds 60 MB under a 20 MB cap.
    hog = "head -c 60000000 /dev/zero | tail -c 60000000 | (sleep 5; wc -c)"
    assert_match "over the 20MB cap", shell_output("#{bin}/ramcap 20MB sh -c '#{hog}' 2>&1", 122)
  end
end
