class Checkmatty < Formula
  desc "Terminal chess with animated pieces and a live scoresheet"
  homepage "https://github.com/joeyfeldberg/checkmatty"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.1/checkmatty-macos-arm64.tar.gz"
      sha256 "f94239c4d2d205381a96faef6c8e343779443a08a71022c50bc294522bb74241"
    end

    on_intel do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.1/checkmatty-macos-x64.tar.gz"
      sha256 "7298dde87df909db500a43a697a799a9dbc8320724ea2b37183b68676a9be23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.1/checkmatty-linux-arm64.tar.gz"
      sha256 "26b85830582c0dbdcbd219522c0d2175a6511e127e2c047d6d28b1eff0bcc75a"
    end

    on_intel do
      url "https://github.com/joeyfeldberg/checkmatty/releases/download/v0.1.1/checkmatty-linux-x64.tar.gz"
      sha256 "41da1cd5a710d17d48cf71021168e2d3ff0791356ceef14c4f750eb1829f7d1f"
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
