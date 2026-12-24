class Pavise < Formula
  desc "Fast static security analyzer for iOS IPA files"
  homepage "https://pavise.app"
  version "0.3.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.1/pavise-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "322bd85bb59e7f6065bb15f9d01957fb5bd05a6f9d035151329cc9f51889ed82"
    end
    on_intel do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.1/pavise-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "56792179ecd571c81062297139cc2f417a2b72658a683f9b0e229de1b2346055"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.1/pavise-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1d05429247f8b507095b00ddfd1c2f822090c40daeb1c8440cc374baa9e8088"
    end
    on_intel do
      url "https://github.com/ahmetmutlugun/pavise/releases/download/v0.3.1/pavise-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07289f7892e5ee49973fec29379738b5c73a93e32292f86270c3f3c0a681c731"
    end
  end

  def install
    bin.install "pavise"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pavise --version")
  end
end
