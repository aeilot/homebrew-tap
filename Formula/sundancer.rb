class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.7.3/sundancer-1.7.3-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "807b87ca9cb7d652465d0eb99e68e5bf6957cfada0d0f5b658ce22ca19058d2e",
    "linux-arm64"  => "06c36eaf58df0626c8133065abfcb116212c7ac28abdbcf1409c980aca9eb376",
    "linux-x86_64" => "7eeaaccf5999a498d72f19dae0c52bc17a4f8c52a9a9e41135311700471dead2",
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
