{
  # Hyprland writes a default config on its first start if none exists.
  # Always replace it with the one generated from this file.
  xdg.configFile."hypr/hyprland.lua".force = true;

  wayland.windowManager.hyprland =
  {
    enable = true;

    # Installed by the NixOS module (modules/desktop/hyprland.nix)
    package = null;
    portalPackage = null;

    configType = "lua";

    extraConfig =
    ''
      hl.config(
      {
        input =
        {
          kb_layout = "hu",
        },

        -- Hide the popup that appears after a Hyprland update
        ecosystem =
        {
          no_update_news = true,
        },
      })

      hl.on("hyprland.start", function()
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("wl-paste --type image --watch cliphist store")
        if os.getenv("CAELESTIA_SHELL") == "1" then
          hl.exec_cmd("caelestia shell -d")
        end
      end)

      -- Applications
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("alacritty"))
      hl.bind("SUPER + D", hl.dsp.exec_cmd("fuzzel"))
      hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox"))

      -- Caelestia
      hl.bind("SUPER + Space", hl.dsp.global("caelestia:launcher"))
      hl.bind("SUPER + L", hl.dsp.global("caelestia:lock"))
      hl.bind("SUPER + Escape", hl.dsp.global("caelestia:session"))

      -- Window management
      hl.bind("ALT + F4", hl.dsp.window.close())
      hl.bind("SUPER + Q", hl.dsp.window.close())
      hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
      hl.bind("SUPER + SHIFT + Space", hl.dsp.window.float({}))
      hl.bind("SUPER + SHIFT + E", hl.dsp.exit())

      -- Focus navigation
      hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
      hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
      hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
      hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

      -- Workspaces
      for i = 1, 9 do
        hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = tostring(i) }))
        hl.bind("SUPER + SHIFT + " .. i, hl.dsp.window.move({ workspace = tostring(i) }))
      end

      -- Move and resize with the mouse
      hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

      -- Clipboard history
      hl.bind(
        "SUPER + SHIFT + V",
        hl.dsp.exec_cmd("sh -c 'cliphist list | fuzzel --dmenu | cliphist decode | wl-copy'")
      )
    '';
  };
}
