class Domino < Formula
  desc "Command-line proxy management and independent deployment"
  homepage "https://github.com/KJaebye/domino"
  license "GPL-3.0-only"
  url "https://github.com/KJaebye/domino/releases/download/v2.0.1/domino-runtime-2.0.1.tar.gz"
  version "2.0.1"
  sha256 "c121a47369c4d75d1a387b975269fc147ff7d483a89fd764be04aa363788286b"

  def install
    libexec.install "cli", "bin"
    bin.install_symlink libexec/"bin/domino", libexec/"bin/domino-install"
    zsh_completion.install libexec/"cli/completion.zsh" => "_domino"
    bash_completion.install libexec/"cli/completion.bash" => "domino"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/domino --version").strip
  end
end
