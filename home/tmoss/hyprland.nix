{ pkgs, pkgs-stable, globals, lib, config, ... }:

{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";

        modules-left = lib.mkDefault [
          "hyprland/workspace"
        ];

        modules-center = lib.mkDefault [
          "hyprland/window"
          "clock"
	  "pulseaudio/slider"
        ];

        modules-right = lib.mkDefault [
          "privacy"
          "hyprland/submap"
          "idle_inhibitor"
          "cpu"
          "memory"
          "user"
          "tray"
        ];

        "idle_inhibitor" = {
                "format-icons" = {
                        "activated" = "󰒳";
                        "deactivated" = "󰒲";
                };
                format = "{icon}";
        };

        battery = {
                "full-at-plugged" = true;
                "format-icons" = {
                        default = [
                                "󰂎"
                                "󱊡"
                                "󱊢"
                                "󱊣"
                        ];

                        adaptive = [
                                "󰢟"
                                "󱊤"
                                "󱊥"
                                "󱊦"
                        ];
                };
                states = {
                        "critical" = 25;
                        "warning" = 50;
                        "info" = 75;
                        "full" = 100;
                };
                "format" = "{icon} {capacity}%";
                "format-charging" = "{icon} {capacity}%";
                "format-plugged" = "{icon} {capacity}%";
        };

        "pulseaudio/slider" = {
                width = 100;
        };

        cpu = {
                format = "  {usage}%";
        };

        "cpu/graph" = {
                width = "60";
        };

        user = {
                format = "{user}";
                icon = false;
        };
      };
    };

    style = ''
window#waybar {
        background: none;
        color: #c0caf5;
}
.modules-left {
        background: #24283b;
}

.modules-center {
        background: #24283b;
        border-radius: 5% / 85%;
        padding: 0 1.5em;
        padding-right: 0;
        margin-top: 4px;
}

.modules-right {
}

.modules-right .module {
        margin: 0 -9px;
        padding: 0 30px 0 20px;
        border-radius: 15% / 65%;
        /*border-left: 4px solid #565f89;*/
        box-shadow: -2px 2px 6px #1b1e2d;
}

.modules-right > widget:first-child > .module {
        margin-left: 0;
}
.modules-right > widget:last-child > .module {
        margin-right: 0;
        border-top-right-radius: 0;
        border-bottom-right-radius: 0;
        padding: 0 15px;
}

.modules-right > widget:nth-last-child(3n+1) > .module {
        background: #7dcfff;
        color: #1f2335;
        font-weight: bold;
}

.modules-right > widget:nth-last-child(3n+2) > .module {
        background: #545c7e;
        color: #7aa2f7;
}

.modules-right > widget:nth-last-child(3n+3) > .module {
        background: #1b1e2d;
        color: #c0caf5;
}
#clock {
        padding: 0 1.5em;
        margin-left: 1em;
        border-left: 3px solid #ff9e64;
        border-right: 3px solid #ff9e64;
        /*border-radius: 0 25px 25px 0;*/
        background: #1b1e2d;
        color: #9ece6a;
        font-weight: bolder;
}

#pulseaudio-slider trough {
        min-width: 40px;
}
    '';
  };

  home = let
    dotfiles = config.lib.file.mkOutOfStoreSymlink config.home.mutableFile."dotfiles".path;
  in {

    mutableFile = {
      "dotfiles" = {
        url = https://github.com/wigglesmcmuffin/dotfiles.git;
        type = "git";
      };
    };

    packages = with pkgs; [
	hyprpaper
    ];

    file = {
      ".config/hypr/lua".source = "${dotfiles}/hypr/lua";
    };
  };

  xdg.configFile."uwsm/env".source = "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = lib.mkDefault null;
    portalPackage = lib.mkDefault null;
    extraConfig = ''
    require("lua.init");
    '';
  };
}
