class Prabu < Formula
  desc "Bootstrap CLI that installs and configures a ZeroClaw Telegram assistant with OMO Native as its delegated executor"
  homepage "https://github.com/itokun99/prabu"
  version "1.2.1"
  license "CC-BY-NC-4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itokun99/prabu/releases/download/v1.2.1/prabu-v1.2.1-darwin-arm64"
      sha256 "ce679d8985389a82ed1ee75df2eda9f26885ef7be0052f52b91386d80ed4bae7"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.2.1/prabu-v1.2.1-darwin-amd64"
      sha256 "2d0b28c3a04ba31656cb9e4d48bb901d317a9a564cf75263e8a3135a9017565d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? || Hardware::CPU.arm64?
      url "https://github.com/itokun99/prabu/releases/download/v1.2.1/prabu-v1.2.1-linux-arm64"
      sha256 "67f4cf50b53318966573a3caabeec0c4bb9590d116d325f626997ed48fd9753a"
    else
      url "https://github.com/itokun99/prabu/releases/download/v1.2.1/prabu-v1.2.1-linux-amd64"
      sha256 "b275a80d83fe6bc93c80252b42dabf6352495a02e675369e575ddb0eb821e6b0"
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
    assert_match "prabu v1.2.1", shell_output("#{bin}/prabu version")
  end
end