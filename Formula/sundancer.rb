class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.7.0/sundancer-1.7.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "5f84cdda59aba4cd962371916117262aaff5150c3a18e5a6beaaa3dcfece5468",
    "linux-arm64"  => "d9223cac8564533d25dcc606b4c4cd138ab49bc2fbe3923015df67f7244013ab",
    "linux-x86_64" => "24e0c51c73b3f0e1f90d2ac7d4b14710ab6974a67be34d2c8b00e152492b2db1",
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
