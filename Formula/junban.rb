class Junban < Formula
  desc "Tool for managing compute jobs on a single machine"
  homepage "https://github.com/masakiaota/junban"
  url "https://github.com/masakiaota/junban/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "8ea20dc7445cb4f068466299010872ea93b9c5a3bb324a318c50a99659ade49d"
  license "GPL-2.0-or-later"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/junban --version")
    assert_match "junban run", shell_output("#{bin}/junban --help")
  end
end
