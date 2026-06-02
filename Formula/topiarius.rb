class Topiarius < Formula
  desc "Cross-platform clipboard trimmer. Paste once, run once."
  homepage "https://github.com/andperks6/topiarius"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.1/topia-aarch64-macos"
      sha256 "f1bf380394437845e59108d1c57ec024a97c54624b723e1912935cfb637d0299"
    end
    on_intel do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.1/topia-x86_64-macos"
      sha256 "b58f1362e34710d437f77f4712b2eac607c425f323767865f3b726553ffabb8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.1/topia-aarch64-linux"
      sha256 "9911fcf6f9ee987dc57986148f2613abad73bab8ca03fe256b615da8584b003a"
    end
    on_intel do
      url "https://github.com/andperks6/topiarius/releases/download/v0.2.1/topia-x86_64-linux"
      sha256 "e2e6dec63381ee5ec326e4d8a45dbfa6b11dad94a9892a25969d0d3f72ce0396"
    end
  end

  def install
    bin.install Dir["topia-*"].first => "topia"
  end

  service do
    run [opt_bin/"topia", "daemon", "--normal"]
    keep_alive true
    log_path var/"log/topiarius.log"
    error_log_path var/"log/topiarius.err.log"
  end

  test do
    assert_equal "echo hi", shell_output("echo '$ echo hi' | #{bin}/topia transform --normal").chomp
  end
end
