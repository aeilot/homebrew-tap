class Sundancer < Formula
  desc "Distributed agent harness for machines you own"
  homepage "https://github.com/aeilot/sundancer"
  platform = if OS.mac?
    "macos-arm64"
  elsif Hardware::CPU.arm?
    "linux-arm64"
  else
    "linux-x86_64"
  end
  url "https://github.com/aeilot/sundancer/releases/download/v1.2.0/sundancer-1.2.0-#{platform}.tar.gz"
  sha256({
    "macos-arm64"  => "7a2e253423341a7472d7432d51a88434426b8b2f1ba75bd14fdcb8e9621824a3",
    "linux-arm64"  => "7b649efd22f0fe37d2cade2701d8a3b693edd180cde72b0aee09a4d069e2f193",
    "linux-x86_64" => "b7c08a9071a87a5b5fa48e8b0b75e87a75fd79ee9f15a6a880fee9434dfd06c2",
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
