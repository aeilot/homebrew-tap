class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.7.1/sundancer-1.7.1-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "88cb4da007fb41b2d4e8ad2cff19b44b4b5c4441323c5cd11131796dd769be0a",
    "linux-arm64"  => "5b3ad33d0e7b12e9b1f6f3fc5f20860e6687bc890386e97bc69339d4f59f762b",
    "linux-x86_64" => "a2cf0e7793a11c174c58fc0428d1d178b52f53db566cf3139f7a99c44d49fe80",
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
