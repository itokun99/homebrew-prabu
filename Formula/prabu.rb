class Prabu < Formula
  desc "Bootstrap CLI that installs and configures a ZeroClaw Telegram assistant with OMO Native as its delegated executor"
  homepage "https://github.com/itokun99/prabu"
  version "1.1.0"
  license "CC-BY-NC-4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itokun99/prabu/releases/download/v1.1.0/prabu-v1.1.0-darwin-arm64"
      sha256 "6af631db0dda953676710576d3e33f10029e685c8e5ec2201d1f3e444f1749b0"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.1.0/prabu-v1.1.0-darwin-amd64"
      sha256 "4bb0c927fa6a38c7383b7cf8ab9ff23fe3ce9993cda9af038eb0a99e8db67375"
    end
  end

  on_linux do
    if Hardware::CPU.arm? || Hardware::CPU.arm64?
      url "https://github.com/itokun99/prabu/releases/download/v1.1.0/prabu-v1.1.0-linux-arm64"
      sha256 "bfdd76d2ba50bf4fb6117abfe0044a5cd2733b13bc53e19ea735550fbca9d6b7"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.1.0/prabu-v1.1.0-linux-amd64"
      sha256 "d5a31079a0dababd7114b645f8eb6e525cce47d66b3e2b7b29186622686302b5"
    end
  end

  def install
    binary = "prabu-v#{version}-" + (OS.mac? ? "darwin" : "linux") + "-" +
             ((OS.mac? && Hardware::CPU.arm?) || (!OS.mac? && (Hardware::CPU.arm? || Hardware::CPU.arm64?)) ? "arm64" : "amd64")
    bin.install binary => "prabu"
    chmod 0o755, bin/"prabu"
  end

  def caveats
    <<~EOS
      Prabu installed! Next steps:

        1. Set your Telegram bot token:
           export PRABU_TELEGRAM_BOT_TOKEN='your-bot-token'

        2. Run setup:
           prabu setup --provider ollama --model llama3.1 --yes

        3. Setup installs ZeroClaw + OMO Native and configures the Telegram
           channel. Requires Linux with systemd + sudo for linger.

        See https://github.com/itokun99/prabu for full docs.
    EOS
  end

  test do
    assert_match "prabu v1.1.0", shell_output("#{bin}/prabu version")
  end
end