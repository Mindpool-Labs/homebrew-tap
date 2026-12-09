class Mpl < Formula
  desc "Mindpool Developer Edition CLI and embedded localhost Studio for Sovereign AI infrastructure"
  homepage "https://mindpool.io/developers"
  url "https://github.com/Mindpool-Labs/mpl-oss/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "27626efd1da2ef554ce91d630df5cde48ff332640526dd22906d7d612fcaa3d9"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Release-pinned catalog", shell_output("#{bin}/mpl models list")
  end
end
