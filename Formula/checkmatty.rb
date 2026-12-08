class Checkmatty < Formula
  desc "Terminal chess with animated pieces and a live scoresheet"
  homepage "https://github.com/joeyfeldberg/checkmatty"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.0/checkmatty-macos-arm64.tar.gz"
      sha256 "8ecde3fb01162b4368a8e66cf058f0c362faf8ca1ce0a4ca8436732c96a2e6c3"
    end

    on_intel do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.0/checkmatty-macos-x64.tar.gz"
      sha256 "1acc20b30822a4d70f261517598ea078320ec0dd8c3e13502d911b15779e23d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.0/checkmatty-linux-arm64.tar.gz"
      sha256 "f107904d762cb4431e7429ce3c9a171ee339cc3f7e1dc60b11f9a8c6b9859a54"
    end

    on_intel do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.0/checkmatty-linux-x64.tar.gz"
      sha256 "d521244960f42edc005d3694ce1a0fc99faf5474a6ce149a7398ea2364ccb9d6"
    end
  end

  depends_on "node@24"
  depends_on "uv"

  def install
    libexec.install Dir["*"]
    (bin/"checkmatty").write_env_script libexec/"checkmatty",
      PATH: "#{Formula["node@24"].opt_bin}:#{Formula["uv"].opt_bin}:$PATH"
  end

  test do
    assert_match "checkmatty #{version}", shell_output("#{bin}/checkmatty --version")
  end
end
