class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.13"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.13/amalgative-server-0.2.13-macos-arm64.zip"
      sha256 "e4c750c5f6a6db32a10037361ec8c4bde1d76b98262a45fd22255884f05bc20c"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.13/amalgative-server-0.2.13-macos-x64.zip"
      sha256 "06b253c0b2513b2e331c48a2c2731dc630a8cdce12008d56058d6d25b14dd088"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.13/amalgative-server-0.2.13-linux-arm64.zip"
      sha256 "f53ae185416567f7088682ab7b26d473077fd854fc4df49e265f597e034bb7f5"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.13/amalgative-server-0.2.13-linux-x64.zip"
      sha256 "e4188ca0968fb00c2150510400ee34a93279db7838574277fd2f5b762aa3832c"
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