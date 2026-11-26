{ config, lib, pkgs, inputs, ... }:
let
  fonts = import ../../modules/fonts.nix;
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  config = {
    programs.noctalia = {
      enable = true;

      settings = {
        shell = {
          power_profile = true;
          font_family = fonts.ui;
        };

        lockscreen = {
          enabled = true;
          lock_before_suspend = true;
        };

        idle = {
          behavior_order = [ "lock" "screen-off" "suspend" ];
          pre_action_fade_seconds = 2.0;

          behavior = {
            lock = {
              timeout = 600;
              action = "lock";
              enabled = true;
            };
            "screen-off" = {
              timeout = 660;
              action = "screen_off";
              enabled = true;
            };
            suspend = {
              timeout = 1200;
              action = "lock_and_suspend";
              enabled = true;
              lock_before_suspend = true;
            };
          };
        };

        bar.default = {
          position = "right";
          capsule = false;
          start = [ "control-center" "network" "bluetooth" ];
          center = [ "workspaces" ];
          end = [ "battery" "clock" ];
        };

        widget.workspaces = {
          hide_unoccupied = false;
          label_mode = "none";
        };

        widget.battery = {
          show_percentage_always = false;
          warning_threshold = 30;
        };

        widget.clock = {
          format_horizontal = "HH:mm";
          format_vertical = "HH mm";
          use_monospaced_font = true;
          use_primary_color = true;
        };

        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };
      };
    };
  };
}