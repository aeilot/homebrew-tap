class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.7.4/sundancer-1.7.4-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "d5d3cc8dfbfcca802bfec3a5da7a31e48d9ef291170523752ffa1db195b71ae1",
    "linux-arm64"  => "d76ab0d09c7baf92e6859186c6622541d69fbe7de2dcebd5bf5224b90e1ead3f",
    "linux-x86_64" => "f077ca3b379ae6b06edff9943e6b695d8d8dde03affaf3fc34d343d143988b4c",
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
