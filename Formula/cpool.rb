class Cpool < Formula
  desc "Card pool generator originally built for the 25 Format — discord.gg/wDXgNHukb"
  homepage "https://github.com/piers-sinclair/cardpool"
  version "1.2.3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/piers-sinclair/cardpool/releases/download/v#{version}/cpool-osx-arm64.zip"
    sha256 "614ae739eb0b4f53c2af546af56c3be002639b12c5d08d9682140826e8b5eced"
  elsif OS.mac?
    url "https://github.com/piers-sinclair/cardpool/releases/download/v#{version}/cpool-osx-x64.zip"
    sha256 "fd703159955479b579747086a6b4dba9bee4689c131aff1d289ad3d4508b9816"
  else
    url "https://github.com/piers-sinclair/cardpool/releases/download/v#{version}/cpool-linux-x64.zip"
    sha256 "909add995a95c06fa63bdffeb6cb50b5d8a520ad98bf9dd38a34b6b70f7b0e9e"
  end

  def install
    bin.install "cpool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpool --version")
  end
end
