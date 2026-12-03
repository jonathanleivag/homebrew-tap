class JldbCli < Formula
  desc "JLDB in the terminal: database TUI and scriptable queries"
  homepage "https://github.com/jonathanleivag/jldb-releases"
  url "https://github.com/jonathanleivag/jldb-releases/releases/download/cli-v0.3.0/jldb-cli-0.3.0-arm64.tar.gz"
  version "0.3.0"
  sha256 "f9124ab775a969d4a268c380de6552d4f4bcf73a01dc762d0e8b33d9353bc382"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos
  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"jldb").write <<~SH
      #!/bin/sh
      NODE_ENV=production exec "#{formula_opt_bin("node")}/node" "#{opt_libexec}/jldb.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      jldb uses the same connections, folders and protection as the JLDB app.
      Press ? inside jldb to see every shortcut, and M to connect it with an AI client.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jldb --version")
    (testpath/"data/jldb-store.json").write('{"version":1,"folders":[],"connections":[]}')
    output = shell_output("JLDB_DATA_DIR=#{testpath}/data #{bin}/jldb ls")
    assert_match "No hay conexiones", output
  end
end
