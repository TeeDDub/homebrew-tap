class Reedly < Formula
  desc "A terminal CLI for Feedly RSS reader"
  homepage "https://github.com/TeeDDub/reedly"
  url "https://github.com/TeeDDub/reedly/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "01b8983d490440b27f0666d29482d251aee2f1485c6398c38470dc4aeb28a867"
  license "MIT"

  depends_on "uv"

  def install
    system "uv", "build", "--wheel"
    wheel = Dir["dist/*.whl"].first
    system "uv", "tool", "install", wheel, "--force"
    bin.install_symlink Dir["#{HOMEBREW_PREFIX}/bin/reedly"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reedly --version")
  end
end
