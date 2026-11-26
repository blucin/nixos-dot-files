{ pkgs, ... }:
let
  fonts = import ../../modules/fonts.nix;
in
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.apple-cursor;
    name = "macOS";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    font = {
      name = fonts.ui;
      size = 11;
    };

    theme = {
      name = "Materia-dark";
      package = pkgs.materia-theme;
    };

    # libadwaita apps ignore GTK themes; keep them on Adwaita dark.
    gtk4.theme = null;
    gtk4.colorScheme = "dark";

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    colorScheme = "dark";
  };

  qt = {
    enable = true;
    platformTheme.name = "kde";
    style.name = "kvantum";

    kvantum = {
      enable = true;
      settings.General.theme = "MateriaDark";
      themes = [ pkgs.materia-kde-theme ];
    };

    kde.settings = {
      kdeglobals = {
        General = {
          ColorScheme = "MateriaDark";
          font = "${fonts.ui}, 11";
          fixed = "${fonts.mono}, 11";
          menuFont = "${fonts.ui}, 11";
          toolBarFont = "${fonts.ui}, 11";
          smallestReadableFont = "${fonts.ui}, 9";
          XftAntialias = true;
          XftHintStyle = "hintslight";
          XftSubPixel = "none";
        };

        Icons = {
          Theme = "Papirus-Dark";
        };

        KDE = {
          widgetStyle = "kvantum";
        };

        WM = {
          activeFont = "${fonts.ui}, 11";
          inactiveFont = "${fonts.ui}, 11";
        };
      };

      plasmarc.Theme.name = "Materia";

      kwinrc."org.kde.kdecoration2" = {
        library = "org.kde.kwin.aurorae";
        theme = "__aurorae__svg__Materia-Dark";
        BorderSize = "None";
      };

      kcminputrc.Mouse = {
        cursorTheme = "macOS";
        cursorSize = 24;
      };

      # Home Manager owns GTK; avoid Plasma overwriting it.
      kded6rc."Module-gtkconfig".autoload = false;
    };
  };

  # KDE color scheme, Plasma theme, Aurorae decorations and Kvantum theme.
  home.packages = [ pkgs.materia-kde-theme ];
}
