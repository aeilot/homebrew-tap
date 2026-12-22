class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.5.0/sundancer-1.5.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "24b35d0d014412eaef2f12bf07f2c0f624deef0fc8df915fc5517784627794ba",
    "linux-arm64"  => "690dbf54a41b15050c763f6e0698f17bb89dd183959e678f87957159573c6695",
    "linux-x86_64" => "244f9386ef9f3ee42410a768935f6ed85e54f129a03238e9d4edfe4c3c7bb668",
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
