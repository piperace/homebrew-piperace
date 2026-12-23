class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.30"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.30/piperace-darwin-arm64"
      sha256 "6258e3105d914da234f943e5f0f2bedc5de58e133a58666aad4bb06ae7f77292"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.30/piperace-darwin-amd64"
      sha256 "c3b635f5ac6549f0e6c9913e3c8878e1591a6792bb2963b00795d307d02097b7"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.30/piperace-linux-arm64"
      sha256 "83d33e2c2741e66efbe4f07d324916af0eb30b85ba1807fb5b967046b963e87e"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.30/piperace-linux-amd64"
      sha256 "7b009781d95c03a0e0547fcf2635ee403d4dd0376aaddc919a2999356a5b1da4"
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
