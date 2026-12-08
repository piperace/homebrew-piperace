class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.26"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.26/piperace-darwin-arm64"
      sha256 "5ca8335aaaa7d6d8c1bf7a7fab36e853e02cd6f52d25ac83e039279b690aae31"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.26/piperace-darwin-amd64"
      sha256 "d737a50ccb7089f4db441b984b17cb78e6156a9567a6a1be712a3051e481ba99"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.26/piperace-linux-arm64"
      sha256 "5ecb773bbbe0effa9ae5a440ab1603fd60716a9b47fe713f1e0699f689dbe5c1"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.26/piperace-linux-amd64"
      sha256 "ccbf685639b1bc78d732a307f1feab268be5b278c4c96850e3acbde571ea96fa"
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
