class Prabu < Formula
  desc "Bootstrap CLI that installs and configures a ZeroClaw Telegram assistant with OMO Native as its delegated executor"
  homepage "https://github.com/itokun99/prabu"
  version "1.2.0"
  license "CC-BY-NC-4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itokun99/prabu/releases/download/v1.2.0/prabu-v1.2.0-darwin-arm64"
      sha256 "42509711406aedfed4128ca085e85875e0f006c80853789f9c9dabbcf7f01ca3"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.2.0/prabu-v1.2.0-darwin-amd64"
      sha256 "4a45f21fdefcbe31567d0dbf8bcf82eda1187bc6120bc4b55326cb84639d3669"
    end
  end

  on_linux do
    if Hardware::CPU.arm? || Hardware::CPU.arm64?
      url "https://github.com/itokun99/prabu/releases/download/v1.2.0/prabu-v1.2.0-linux-arm64"
      sha256 "f8d35873519dcc2830e9d59fbb39493aa23fb9a47caf800bf84948a2c5f7f542"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.2.0/prabu-v1.2.0-linux-amd64"
      sha256 "2fbe574e91c9d49f318b25215e860fc779d44401269f9998a3e6e2919cd18820"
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
    assert_match "prabu v1.2.0", shell_output("#{bin}/prabu version")
  end
end