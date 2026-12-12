class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.27"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.27/piperace-darwin-arm64"
      sha256 "abbcf7282284a2fdd43fc39369134529926cfaeecc4b08fe5edab1e5a203ba99"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.27/piperace-darwin-amd64"
      sha256 "dedadf593a43dbc9b4703029b0e75118dfa7cbfbcb8b49e1504fc7047a5644a1"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.27/piperace-linux-arm64"
      sha256 "41c4cc0dc88198257abcc8d69d79e4114389d3b2f4fddedc33a69b447dee037e"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.27/piperace-linux-amd64"
      sha256 "09eac760e54938d3f0da429fbed99888b3a093ddab569d44a4bff33ca44f3220"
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
