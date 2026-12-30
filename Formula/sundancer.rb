class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v2.0.0/sundancer-2.0.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "a2e7cec972bbf8b2ecf0b6a43fd02b3a5719e0e294ded90d86a5535cab5a9481",
    "linux-arm64"  => "fb4a08bafa7328084d8b1408525503c1584167def5180a2286892936a6dd8138",
    "linux-x86_64" => "eeb987ca163dc6df590684f4dac43795020b1e65f2b0bca25f4d088013ba8ab7",
  }.fetch(platform))
  license "MIT"

  on_macos do
    depends_on arch: :arm
  end

  def install
    bin.install "sundancer"
    doc.install "README.md", "LICENSE"
    pkgshare.install "examples", "dev"
  end

  test do
    assert_equal "sundancer #{version}", shell_output("#{bin}/sundancer --version").strip
  end
end
