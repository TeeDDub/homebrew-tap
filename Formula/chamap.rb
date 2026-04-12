class Chamap < Formula
  desc "T맵 API 기반 길찾기 CLI (자동차, 대중교통, 도보)"
  homepage "https://github.com/TeeDDub/chamap-cli"
  url "https://github.com/TeeDDub/chamap-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c807791e08293102dc094da7cabcb373899038baa3bfc62c553f0569b1a1069d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "T맵 길찾기 CLI", shell_output("#{bin}/chamap --help")
  end
end
