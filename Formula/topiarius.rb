class Topiarius < Formula
  desc "Cross-platform clipboard trimmer. Paste once, run once."
  homepage "https://github.com/andperks6/topiarius"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.0/topia-aarch64-macos"
      sha256 "4b1493dc558441ce34ea0985e3e94a78e5b4ed2d0a4ed0bd7e85799630c77d03"
    end
    on_intel do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.0/topia-x86_64-macos"
      sha256 "4004fc34b1489ea1f04e3ddbc46f64c3eeb0f70d5ad2be4764df864ab8152963"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.0/topia-aarch64-linux"
      sha256 "ac276fdbb9095b28e0b45f6b51d8992f0b72348a255f7b91bc4bed92986aea87"
    end
    on_intel do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.0/topia-x86_64-linux"
      sha256 "4102b65146c9c7bdc755936708893f9b41eb742ce11fadb584d574cf3024cd0e"
    end
  end

  def install
    bin.install Dir["topia-*"].first => "topia"
  end

  test do
    assert_equal "echo hi", shell_output("echo '$ echo hi' | #{bin}/topia transform --normal").chomp
  end
end
