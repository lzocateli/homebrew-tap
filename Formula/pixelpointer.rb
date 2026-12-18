# Gerado por tools/scripts/New-HomebrewFormula.ps1 a partir do SHA256SUMS da release; nao edite.
class Pixelpointer < Formula
  desc "Screen zoom, annotation and recording for presentations"
  homepage "https://github.com/lzocateli/PixelPointer"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lzocateli/PixelPointer/releases/download/v1.1.0/pixelpointer-osx-arm64.tar.gz"
      sha256 "a87f091f95b865471fddaa78ab8aa525307eea3a7d8543652a1d863700da5df3"
    end
    on_intel do
      url "https://github.com/lzocateli/PixelPointer/releases/download/v1.1.0/pixelpointer-osx-x64.tar.gz"
      sha256 "0331f8c439f22839d3b81d67edebc66315fc7991f87a57a857914df0de42faa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lzocateli/PixelPointer/releases/download/v1.1.0/pixelpointer-linux-arm64.tar.gz"
      sha256 "98c7314dded359e3d3a4a4baf2f9bd1895098753ca05606826dc9154c14f3600"
    end
    on_intel do
      url "https://github.com/lzocateli/PixelPointer/releases/download/v1.1.0/pixelpointer-linux-x64.tar.gz"
      sha256 "78af1602a45d5a10e9751be2b7cc9fc493bed5c8ad03e1d924b1781202cbb61f"
    end
  end

  on_linux do
    depends_on "fontconfig"
  end

  def install
    # SDL3 e libSkiaSharp ficam ao lado do executavel; o comando e um link para libexec.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"pixelpointer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pixelpointer --version")
    assert_match "ok:", shell_output("#{bin}/pixelpointer selftest")
  end
end
