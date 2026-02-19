class Stardial < Formula
  desc "A space-anime themed terminal clock — superset of tty-clock"
  homepage "https://github.com/hisuic/stardial"
  url "https://github.com/hisuic/stardial/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2d84aadba7c3d65bc670c0276419809eff960675b7ad4332ebcf91f08b69150f"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "stardial", shell_output("#{bin}/stardial --version")
  end
end
