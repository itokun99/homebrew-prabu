class Prabu < Formula
  desc "Bootstrap CLI that installs and configures a ZeroClaw Telegram assistant with OMO Native as its delegated executor"
  homepage "https://github.com/itokun99/prabu"
  version "1.0.0"
  license "CC-BY-NC-4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itokun99/prabu/releases/download/v1.0.0/prabu-v1.0.0-darwin-arm64"
      sha256 "1743823eb8cf2dbd82b7eece803625068b8c01968d12d6a2160972a86cc1cd37"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.0.0/prabu-v1.0.0-darwin-amd64"
      sha256 "ca5ddc5d31aac0131bfbfa6e82b657d095de7b590d0df58aa1b1d5bc9a528c18"
    end
  end

  on_linux do
    if Hardware::CPU.arm? || Hardware::CPU.arm64?
      url "https://github.com/itokun99/prabu/releases/download/v1.0.0/prabu-v1.0.0-linux-arm64"
      sha256 "7cda8489e7caecd14442aceb04d1dff35fb2e0bb96aa1135b53f6a6b256fb119"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.0.0/prabu-v1.0.0-linux-amd64"
      sha256 "156c8c3e5344340f76def54a9b4c348a8e99b25adff78e843559a61498d46e21"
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
    assert_match "prabu dev", shell_output("#{bin}/prabu version")
  end
end