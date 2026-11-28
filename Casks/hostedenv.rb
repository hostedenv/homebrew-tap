# typed: false
# frozen_string_literal: true

cask "hostedenv" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "c4a94c53a57097d9c06624580bef4ec80e55ea761935a40c1a25736662eb4fcf",
         intel: "f30242fc127680d92b65aaae598950b2760b6364e2ed1744070541a2f0eb4368"

  url "https://github.com/hostedenv/cli.hostedenv.com/releases/download/v#{version}/hostedenv_#{version}_darwin_#{arch}.tar.gz"
  name "hostedenv"
  desc "Official CLI for the HostedEnv control plane"
  homepage "https://hostedenv.com"

  binary "hostedenv"

  # No code signature yet; clear quarantine so Gatekeeper does not block the binary.
  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/hostedenv"]
    end
  end

  caveats <<~EOS
    hostedenv authenticates via https://hostedenv.com/cli/auth by default.
    Run `hostedenv login` after install.
  EOS
end
