class Domino < Formula
  desc "Command-line proxy management and independent deployment"
  homepage "https://github.com/KJaebye/domino"
  license "GPL-3.0-only"
  url "https://github.com/KJaebye/domino/releases/download/v2.0.2/domino-runtime-2.0.2.tar.gz"
  version "2.0.2"
  sha256 "d8b991d494f4bf6e5490f1a5d13135d142d6cff8aad4b61c2ba0a6e81a24f18a"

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
