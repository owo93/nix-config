{ inputs, ... }: {
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];
  programs.plasma = {
    enable = true;
    workspace = {
      clickItemTo = "open";
      wallpaper = builtins.path {
        path = ../../assets/74851178_p0.png.jpg;
        name = "plasma-wallpaper";
      };
    };
    panels = [
      {
        location = "bottom";
        alignment = "center";
        lengthMode = "fit";
        hiding = "dodgewindows";
        widgets = [
          "org.kde.plasma.kickoff"
          {
            name = "org.kde.plama.icontasks";
            config = {
              General.launchers = [
                "applications:Alacritty.desktop"
              ];
            };
          }
          "org.kde.plasma.marginsseparator"
          # "org.kde.plasma.digitalclock"
        ];
      }
    ];

    # hide all desktop icons
    startup.desktopScript."wallpaperLayout" = {
      text =
        # ecma
        ''
          let allDesktops = desktops();
          for (const desktop of allDesktops) {
            desktop.plugin = "org.kde.desktopcontainment";
          }
        '';
      priority = 3;
    };
  };
}
