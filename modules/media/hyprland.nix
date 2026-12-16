{ config, lib, pkgs, ... }: let
  mainMod = "SUPER";
  terminal = "${pkgs.kitty}/bin/kitty";
  # Dispatchers must be raw Lua expressions
  mkDsp = lua: lib.generators.mkLuaInline lua;
in {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    settings = {
      monitor = [
        { _args = [ { output = ""; mode = "preferred"; position = "auto"; scale = 1; } ]; }
      ];
      # Launch Kodi on session start
        on = {
          _args = [
            "hyprland.start"
            (lib.generators.mkLuaInline ''
              function()
                hl.exec_cmd("systemctl --user start hyprpolkitagent")
                hl.exec_cmd("${pkgs.kodi-wayland}/bin/kodi")
                hl.exec_cmd("hyprpaper")
              end
            '')
          ];
        };
      # Default fullscreen, borderless, pinned to workspace 1
      window_rule = [
        { _args = [ { match = { class = "^kodi$"; }; fullscreen = true; } ]; }
        { _args = [ { match = { class = "^kodi$"; }; border_size = 0; } ]; }
        { _args = [ { match = { class = "^kodi$"; }; workspace = 1; } ]; }
      ];
      bind = (
        # TODO: set background image
        # Workspace focus: mainMod + 1..9
        map (n: {
          _args = [
            "${mainMod} + ${toString n}"
            (mkDsp "hl.dsp.focus({ workspace = ${toString n} })")
          ];
        }) (lib.range 1 9)
        # Move window to workspace: mainMod + SHIFT + 1..9
        ++ map (n: {
          _args = [
            "${mainMod} + SHIFT + ${toString n}"
            (mkDsp "hl.dsp.window.move({ workspace = ${toString n} })")
          ];
        }) (lib.range 1 9)
        # Terminal
        ++ [
          { _args = [ "${mainMod} + Return" (mkDsp "hl.dsp.exec_cmd(\"${terminal}\")") ]; }
          { _args = [ "${mainMod} + T"      (mkDsp "hl.dsp.exec_cmd(\"${terminal}\")") ]; }
        ]
        # TODO: Open application launcher
        # TODO: Open web browser
        # TODO: Open file manager
        # Close focused window
        ++ [ { _args = [ "${mainMod} + Q" (mkDsp "hl.dsp.window.close()") ]; } ]
        # Reload Hyprland config
        ++ [ { _args = [ "${mainMod} + SHIFT + C" (mkDsp "hl.dsp.exec_cmd(\"hyprctl reload\")") ]; } ]
        # Media keys (locked = false is the default; included for explicitness)
        ++ [
          { _args = [ "XF86AudioPrev" (mkDsp "hl.dsp.exec_cmd(\"playerctl previous\")")    { locked = false; } ]; }
          { _args = [ "XF86AudioNext" (mkDsp "hl.dsp.exec_cmd(\"playerctl next\")")        { locked = false; } ]; }
          { _args = [ "XF86AudioPlay" (mkDsp "hl.dsp.exec_cmd(\"playerctl play-pause\")")  { locked = false; } ]; }
        ]
      );
    };
  };
}