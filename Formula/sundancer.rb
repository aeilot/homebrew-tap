class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.6.0/sundancer-1.6.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "eddd4f4374a2762ab81c3a64f8c23df17f424f5312022d25f3cf6d4803ce4b6d",
    "linux-arm64"  => "832b7fe11f23ddecfef49246b9647b6683a1afc5cd8fc6d958543e9a3b4ab081",
    "linux-x86_64" => "54239a1410176ad522ff0ac8756b9b8b02583fc06e144cf5d8a2625566aab3db",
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
