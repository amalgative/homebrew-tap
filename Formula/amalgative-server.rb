class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.19"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.19/amalgative-server-0.2.19-macos-arm64.zip"
      sha256 "f09c7c606b8254458a5885b705e581642447568965f368527892eae938ab6ffb"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.19/amalgative-server-0.2.19-macos-x64.zip"
      sha256 "27508bd4f2a6d960dc56febf25670dab7c393e360aa05641dff67fe5f2050a97"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.19/amalgative-server-0.2.19-linux-arm64.zip"
      sha256 "429d45fa95c44bd0435d4df6fc56d4d0be98a230ccae3c0a995f6623758a6cf2"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.19/amalgative-server-0.2.19-linux-x64.zip"
      sha256 "422797d231b129654f02f969b48e006f55ce9d217a5364ffe167b837a20a3983"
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