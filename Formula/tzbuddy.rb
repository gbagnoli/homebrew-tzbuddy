class Tzbuddy < Formula
  desc "Simple cli to visualize times in different timezones"
  homepage "https://github.com/gbagnoli/tzbuddy.rs"
  url "https://github.com/gbagnoli/tzbuddy.rs/archive/refs/tags/v0.5.7.tar.gz"
  sha256 "a0093c8c00518dcd1ce18d4147557f4311e804f9cedba1777564563ca3d92378"
  license "MIT"
  head "https://github.com/gbagnoli/tzbuddy.rs.git", branch: "main"

  bottle do
    root_url "https://github.com/gbagnoli/homebrew-tzbuddy/releases/download/tzbuddy-0.5.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c645d6fbefacdb23bd5640d4eb36c998291e7367a9f1c4e7729c21d07e45fd3f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fbbe625d677b508fcbe9290b22f5357cbe51f3761d5c252f167ab9c24dcc8693"
    sha256 cellar: :any,                 x86_64_linux:  "027fe195eb5a22147b3945f5007221d2e50d737c6c48d9a5e9f37f68d46e08d6"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "UTC", shell_output("#{bin}/tzbuddy -L UTC").strip
    assert_equal "UTC (UTC) Tue 13:07 19/08/2025 · | 13 |  14   15",
                 shell_output("#{bin}/tzbuddy -z UTC -s 3 '2025-08-19 13:07'").strip
  end
end
