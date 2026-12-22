class Hinge < Formula
  desc "Control the hinge angle of a foldable iPhone Simulator"
  homepage "https://github.com/artemnovichkov/hinge"
  url "https://github.com/artemnovichkov/hinge/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "042b7e67a55ff15e355f96f86dad833dda1fe6b164404d36c2429ef91e004a5b"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["skills/hinge/scripts/*"]
    bin.install_symlink libexec/"hinge"
  end

  def caveats
    <<~EOS
      hinge requires Xcode with a foldable iOS Simulator runtime (e.g. iPhone Duo).
      The first run compiles a small helper and caches it in ~/.cache/hinge.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/hinge --version").strip
  end
end
