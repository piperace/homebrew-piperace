class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.22"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.22/piperace-darwin-arm64"
      sha256 "a31fe898e6e2eaa0293a9fce3af461d659653e1c77d383197a62cddee066ef8d"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.22/piperace-darwin-amd64"
      sha256 "8aeed0a19319ad931aa1a7b5613f5f20e8a7f9eb06abfde2c818431775eb18de"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.22/piperace-linux-arm64"
      sha256 "af714a318d644c39c3ab1196cddf332578dc9b546938a8588e9046665588dac5"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.22/piperace-linux-amd64"
      sha256 "c4853c285b85c90962ccc8016c749e839826495e4b4806a165830cdc124c28d3"
    end
  end

  def install
    binary = Dir["piperace-*"].first
    bin.install binary => "piperace"
    chmod 0755, bin/"piperace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/piperace --version")
  end
end
