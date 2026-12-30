class Bloodflow < Formula
  include Language::Python::Shebang

  desc "Encode, decode and edit video on Apple silicon"
  homepage "https://notfortext.com/bloodflow"
  url "https://github.com/hiftikha/bloodflow/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "9e6b114cfcc5e1060ff9ceec3606f4a7f1ff1401e077a06243acc5a5eb5b3064"
  license "MIT"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on macos: :sequoia
  depends_on "python@3.15"

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.27/blood-0.0.27-macos-arm64.tar.gz"
    sha256 "cc95dee3f8a31e936fe7514a99278d6b0498cbb72079a117b37cb08515e1ce2a"
  end

  def install
    ENV["BLOOD_CPU"] = "generic"
    # Homebrew sets HOME inside the checkout. Blood requires a separate cache.
    ENV["BLOOD_CACHE_DIR"] = buildpath.parent/"blood-cache"
    resource("blood").stage(buildpath/".local/blood")
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}", "BLOOD=#{buildpath}/.local/blood/blood"
    rewrite_shebang detected_python_shebang, libexec/"bloodflow/bloodflow.py"
    (pkgshare/"node").install "node/bloodflow.mjs", "node/bloodflow.d.mts"
    (pkgshare/"examples").install "examples/codec.c", "examples/swap/src/codec.blood"
  end

  test do
    assert_equal "bloodflow #{version}", shell_output("#{bin}/bloodflow --version").strip
    assert_path_exists include/"hflow.h"
    assert_path_exists lib/"libhflow.dylib"

    # Seven 64x48 YUV frames exercise delayed output without an external encoder.
    frame = "FRAME\n".b + ("\x10".b * 3072) + ("\x80".b * 1536)
    (testpath/"clip.y4m").binwrite("YUV4MPEG2 W64 H48 F25:1 Ip A1:1 C420jpeg\n".b + (frame * 7))
    encoded = JSON.parse(shell_output("#{bin}/bloodflow encode clip.y4m test.mp4 --crf 0"))
    assert_equal 7, encoded.fetch("encoded")
    decoded = JSON.parse(shell_output("#{bin}/bloodflow decode test.mp4 frames.yuv"))
    assert_equal 7, decoded.fetch("decoded")
    assert_equal frame.delete_prefix("FRAME\n") * 7, (testpath/"frames.yuv").binread
  end
end
