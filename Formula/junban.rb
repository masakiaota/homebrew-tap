class Junban < Formula
  desc "Tool for managing compute jobs on a single machine"
  homepage "https://github.com/masakiaota/junban"
  url "https://github.com/masakiaota/junban/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "b594471f0c8004c699c98020d25b512291c814ab7931c3129e253f4d902fe6c6"
  license "GPL-2.0-or-later"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/junban --version")
    assert_match "junban run", shell_output("#{bin}/junban --help")
  end
end
