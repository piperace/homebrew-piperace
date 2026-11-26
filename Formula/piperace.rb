class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.20"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.20/piperace-darwin-arm64"
      sha256 "89288f70ee6cd34043ff096f7cba873cf291c21c0cb8ba3658ac612d58412bd6"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.20/piperace-darwin-amd64"
      sha256 "1fee9f4bf2e4c5c29cd8046ae2660aa35957984e73a7fc2726a8f7fd66ed1015"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.20/piperace-linux-arm64"
      sha256 "0d10c53e1509a656959f037a6fe4bdab70800fda129cad7ea430c2b903455f25"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.20/piperace-linux-amd64"
      sha256 "b92ff65c2bc230865960f40712304deb13ed51a313b220594a667fc6bf9c38d2"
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
