class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.3.0/sundancer-1.3.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "b5eb53bb03830d31baf2971f65685078a048998b8d5efb76baed7992738f5b0f",
    "linux-arm64"  => "3422c4408e57998c32b1060967b807ee04f24f0d5a318b3f3a364359c9a53fec",
    "linux-x86_64" => "92a42758ac79ec7a8bad8f04b95416f68421173d3891e121ddcbfc337303cfe4",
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
