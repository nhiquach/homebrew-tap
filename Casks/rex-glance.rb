cask "rex-glance" do
  version "0.2.0-beta.1"
  sha256 "44eb43ff454c967ce5ab700e5adcf8760e6af2f70fdacc96ed4cd6cb46d30eff"

  url "https://github.com/nhiquach/rex-glance/releases/download/v#{version}/RexGlance-#{version}-macos-arm64.zip"
  name "Rex Glance"
  desc "Ephemeral native macOS floating HUD and agent review primitive for Rex"
  homepage "https://github.com/nhiquach/rex-glance"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Rex Glance.app"
  binary "#{appdir}/Rex Glance.app/Contents/MacOS/glance"

  zap trash: [
    "~/Library/Caches/RexGlance",
    "~/Library/Preferences/io.github.nhiquach.rex-glance.plist",
  ]

  caveats <<~EOS
    Early pilot builds are ad-hoc signed. If macOS Gatekeeper blocks launch, install with --no-quarantine or run:
      xattr -dr com.apple.quarantine "#{appdir}/Rex Glance.app"

    To enable Rex keybindings (Cmd+G / Shift+Cmd+G / Ctrl+Cmd+G):
      mkdir -p ~/.config/rex
      curl -fsSL https://github.com/nhiquach/rex-glance/releases/download/v#{version}/glance.lua -o ~/.config/rex/glance.lua
    Then add to ~/.config/rex/init.lua and run `rex config reload`:
      local glance = require("glance")
      glance.setup({ key = "cmd+g", diff_key = "shift+cmd+g", inbox_key = "ctrl+cmd+g" })

    Optional: run `glance skill setup` so coding agents auto-discover Rex Glance.
  EOS
end
