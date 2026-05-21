# EntroFold Archive Homebrew Formula

class Efa < Formula
  desc "Fast, reliable file archiving with Reed-Solomon error correction"
  homepage "https://lorislab.fr/entrofold-archive"
  url "https://github.com/lowrisk75/entrofold-archive/archive/refs/tags/v0.8-beta.tar.gz"
  sha256 "5c4a2efea383264bddd377da1085f2e7282b1237c398c4c617be85864c9e81be"
  license "MIT"
  version "0.8-beta"

  depends_on "rust" => :build

  def install
    cd "EntroFoldKit/cli" do
      system "cargo", "install", "--locked", "--root", prefix, "--path", "."
    end
  end

  test do
    # Create a test file
    (testpath/"test.txt").write "Hello, EntroFold!"

    # Create archive
    system bin/"efa", "create", "-o", "test.efa", "--no-compression", "test.txt"
    assert_predicate testpath/"test.efa", :exist?

    # Verify archive
    system bin/"efa", "verify", "test.efa"

    # List files
    output = shell_output("#{bin}/efa list test.efa")
    assert_match "test.txt", output

    # Extract archive
    mkdir "output"
    system bin/"efa", "extract", "test.efa", "-o", "output/"
    assert_equal "Hello, EntroFold!", (testpath/"output/test.txt").read
  end
end
