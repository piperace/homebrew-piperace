class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.23"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.23/piperace-darwin-arm64"
      sha256 "ce9c1a9f9bdab83b401350e4de63f13317945f70b1f15275888f22c75cd6dff3"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.23/piperace-darwin-amd64"
      sha256 "876a1b5f18f478e4f60b4b6627ce2b3d77b3c3884efdc5692f1f0c8e67f0c9fa"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.23/piperace-linux-arm64"
      sha256 "9870ebef303dd699b13bef464355101d6cf95fcee305bbc8b0034b23355acf21"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.23/piperace-linux-amd64"
      sha256 "4669e0a4dcebd868d83e02bf7dc647b8998f766ffd9f5607840a07c68bac0baa"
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
