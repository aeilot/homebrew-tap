class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.4.0/sundancer-1.4.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "49769d4bc2965b8eb3d3874d5a8c1f283c4053c3593dfa57688e76d2bad941c5",
    "linux-arm64"  => "86a325b5e8d611b880fa526297d00bae1e336c0e9e20263cafc9d8309dff139e",
    "linux-x86_64" => "d7c2fa6f72b11e3fce69a81d6232931bdfc2b1c92b092ab19406901660c9d423",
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
