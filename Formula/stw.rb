class Stw < Formula
  desc "Git workspace inspection, change planning, and review handoffs"
  homepage "https://github.com/wstein/sourcesteward"
  license "EUPL-1.2"

  disable! date: "2026-12-31", because: "is a legacy release; the next planned release is v0.10.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wstein/sourcesteward/releases/download/v0.7.0/stw_v0.7.0_darwin_arm64.tar.gz"
      sha256 "0d5b84589407ea313f1b4240303d1f8656df488306043bd4da2b42f42030e820"
    else
      url "https://github.com/wstein/sourcesteward/releases/download/v0.7.0/stw_v0.7.0_darwin_x86_64.tar.gz"
      sha256 "0bc1b32f86dfbd21beefdf4f9a385be71b5653e39b78eb6d5764d43dd9520bef"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/wstein/sourcesteward/releases/download/v0.7.0/stw_v0.7.0_linux_arm64.tar.gz"
    sha256 "38cd2a65e7f76a247a8236ba33d2cc4e93158c67e357602502bfdd8ad7ac6150"
  else
    url "https://github.com/wstein/sourcesteward/releases/download/v0.7.0/stw_v0.7.0_linux_x86_64.tar.gz"
    sha256 "985343c2957ca4eb86b922117af7f29f3f877622082c5726b018d6684ec364ed"
  end

  def install
    bin.install "stw"
    pkgshare.install "LICENSE", "LICENSE-git-absorb-BSD-3"
  end

  def caveats
    <<~EOS
      SourceSteward is experimental. Write operations such as absorb --apply
      can rewrite Git history. Review the plan before applying it.
    EOS
  end

  test do
    assert_match(/\Astw #{Regexp.escape(version.to_s)}(\+\h+)? \(/, shell_output("#{bin}/stw --version"))
    system "git", "init", "--quiet", "--initial-branch=main", testpath
    assert_match "main", shell_output("#{bin}/stw status --root . --offline")
  end
end
