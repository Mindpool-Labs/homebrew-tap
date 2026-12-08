class Mpl < Formula
  desc "Mindpool Developer Edition CLI and embedded localhost Studio for Sovereign AI infrastructure"
  homepage "https://mindpool.io/developers"
  url "https://github.com/Mindpool-Labs/mpl-oss/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "9c89fb55ffba10c4184bf32cb50348a1a22015eb2f115795d9f04cd472e0f041"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Release-pinned catalog", shell_output("#{bin}/mpl models list")
  end
end
