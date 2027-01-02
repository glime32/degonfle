class Degonfle < Formula
  desc "Gzip compressor and decompressor written from scratch"
  homepage "https://github.com/glime32/degonfle"
  url "https://github.com/glime32/degonfle/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9e662387dfa1becf3d42fe63e4207c5a58a212b052149e97791df029e08d26d2"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/degonfle --version")
  end
end
