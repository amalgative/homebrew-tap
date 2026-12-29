class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.20"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.20/amalgative-server-0.2.20-macos-arm64.zip"
      sha256 "1b0f88cdbbc88f9a05f3fd843d7bd1300f8b39cca07f33cf8d511952359156b6"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.20/amalgative-server-0.2.20-macos-x64.zip"
      sha256 "41b49c900ac76e6d71213302230f366144b13184b5239ea69dd283dde6d9f0c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.20/amalgative-server-0.2.20-linux-arm64.zip"
      sha256 "f5dc5f6f53812ee99b445b6b042e310402b1b5a4272e98c25bf1d20613796a37"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.20/amalgative-server-0.2.20-linux-x64.zip"
      sha256 "9542aafe374c1d6cdd5c716d53e61c74e60e57c8bddc8ca62728b3e5f7fd0d1d"
    end
  end
  def install
    libexec.install Dir["*"]
    (bin/"amalgative-server").write <<~EOS
      #!/bin/sh
      case "${1:-start}" in
        doctor) shift; exec "#{libexec}/doctor.sh" "$@" ;;
        start) shift; exec "#{libexec}/start.sh" "$@" ;;
        *) exec "#{libexec}/start.sh" "$@" ;;
      esac
    EOS
    chmod 0755, bin/"amalgative-server"
  end
  test do
    assert_match "Node", shell_output("#{bin}/amalgative-server doctor check || true")
  end
end