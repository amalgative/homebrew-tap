class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.11"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.11/amalgative-server-0.2.11-macos-arm64.zip"
      sha256 "9ab8b27f8451c2e789d501bfa963b548fa24bb2cd11cdc47a24090d021e6c854"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.11/amalgative-server-0.2.11-macos-x64.zip"
      sha256 "abc128c13197fd7e0f384012305fec56e9e51de2c6ef3c1e076fd63c3bb35fa0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.11/amalgative-server-0.2.11-linux-arm64.zip"
      sha256 "e1bc2178a6c0de74b59cd81fd9c53191b47b39c1a5d2ee48c585afb7e2f2d1a4"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.11/amalgative-server-0.2.11-linux-x64.zip"
      sha256 "21da3423df6fc63b9781dd25efe4ccce8fd56b6d8630f062ea59d92abbb13405"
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