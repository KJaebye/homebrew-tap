class Domino < Formula
  desc "Command-line proxy management and independent deployment"
  homepage "https://github.com/KJaebye/domino"
  license "GPL-3.0-only"
  url "https://github.com/KJaebye/domino/releases/download/v2.0.0/domino-runtime-2.0.0.tar.gz"
  version "2.0.0"
  sha256 "058d92dfb6825833d1c07850fc754edbbcb1c2867e04fd4989129debfe72e323"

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
