class CastLedger < Formula
  desc "Tamper-evident session receipts + provenance chain over cast.db"
  homepage "https://github.com/ek33450505/cast-ledger"
  url "https://github.com/ek33450505/cast-ledger/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5d8cf9d00b8cc57c2beba225484af1d434eaa0068040debbaee9395b046d5b04"
  license "MIT"

  def install
    prefix.install "install.sh"
    prefix.install "uninstall.sh"
    prefix.install "VERSION"
    prefix.install "README.md"
    prefix.install "LICENSE"
    # Both scripts must live in the same dir — cast-provenance-chain.py importlib-loads
    # cast-ledger.py as a sibling. The launcher resolves them via ../scripts (symlink-aware).
    (prefix/"scripts").install Dir["scripts/*"]
    (prefix/"bin").install Dir["bin/*"]

    bin.install_symlink prefix/"bin/cast-ledger"
  end

  def caveats
    <<~EOS
      cast-ledger is now on your PATH.

      Try it:
        cast-ledger --last 1        # receipt for the most recent session
        cast-ledger --verify FILE   # re-derive a receipt's digest (tamper check)
        cast-ledger verify-chain    # verify the provenance chain

      Receipt rendering is read-only — cast.db is opened mode=ro. Only the
      provenance chain writes, and only to its own provenance_chain table.

      See: https://github.com/ek33450505/cast-ledger
    EOS
  end

  test do
    assert_predicate prefix/"bin/cast-ledger", :exist?
    assert_match "cast-ledger", shell_output("#{bin}/cast-ledger version 2>&1")
  end
end
