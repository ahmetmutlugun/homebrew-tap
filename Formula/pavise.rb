class Pavise < Formula
  desc "Fast static security analyzer for iOS IPA files"
  homepage "https://pavise.app"
  version "0.3.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.0/pavise-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "ccf872f1d970966e76c99062aaf14d6d6249ad6c65fdbe6d0760977677a5fbb7"
    end
    on_intel do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.0/pavise-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "48410b9e04dbae99e8de2f7d973ddba90465640e6da31b87ef62594dfd610859"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.0/pavise-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6c52a21fdedb9f5bffeff24fd31019a99323138612530beca94a5316fd86e25"
    end
    on_intel do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.0/pavise-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b99094970c10ac95c1498111fa649b203055f2f8c11604120766f2b511f249e2"
    end
  end

  def install
    bin.install "pavise"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pavise --version")
  end
end
