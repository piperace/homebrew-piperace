class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.19"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.19/piperace-darwin-arm64"
      sha256 "5f6a2b033f119792b74299bcb34c6404eafd7a3407379f64458986ad279762da"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.19/piperace-darwin-amd64"
      sha256 "f8d5bea9e5210657ea674b68bc379b4469d51f13975ec35dad43f4cb6caf86e6"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.19/piperace-linux-arm64"
      sha256 "37f1aa7bc2f3c9f3c98b9a018fd65b068e6188372e955bd5c2ac6f708c8d2365"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.19/piperace-linux-amd64"
      sha256 "7354b77624bd4d57fb2411b43314538c5dc69a682669d01a3ba298ffddf1047e"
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
