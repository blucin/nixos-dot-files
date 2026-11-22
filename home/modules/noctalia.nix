{ config, lib, pkgs, inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  config = {
    programs.noctalia = {
      enable = true;

      settings = {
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