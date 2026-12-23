class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.15"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.15/amalgative-server-0.2.15-macos-arm64.zip"
      sha256 "48865aacc9e6f7b5f399f928684302eff49173720ad925cb3d1dea80a720f6fc"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.15/amalgative-server-0.2.15-macos-x64.zip"
      sha256 "3646f483f2626b7a9d108a30e159f63f0717a6f3c54ea74c5b4e7afbd41893be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.15/amalgative-server-0.2.15-linux-arm64.zip"
      sha256 "6af0076c9d9aa372d35622f2a9a7812b0020c93ba63c3c082a9f49fad5a5d351"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.15/amalgative-server-0.2.15-linux-x64.zip"
      sha256 "5fc901b0eb4555df6b7d58427638be49ebda05018e631f5d354d8e82754fceda"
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