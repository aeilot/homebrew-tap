class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = on_linux { on_arch_conditional(arm: "linux-arm64", intel: "linux-x86_64") } || "macos-arm64"
  url "https://github.com/aeilot/sundancer/releases/download/v1.7.2/sundancer-1.7.2-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "77c55cca468af7bb8ce2f109e5f83ac87dad1f6bc68688e9ad5828988c19079e",
    "linux-arm64"  => "c6709f7acbf0bcf4885f6295655d14253c2e4f964f94428ade0bf4353ab32086",
    "linux-x86_64" => "3753f3ebbd33f8b0da6b1f4985c7d35ea720be9dd7d12e2a87483080d1e72953",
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
