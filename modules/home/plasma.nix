{ inputs, ... }: {
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];
  programs.plasma = {
    enable = true;
    workspace = {
      wallpaper = builtins.path {
        path = ../../assets/74851178_p0.png;
        name = "plasma-wallpaper";
      };
      wallpaperFillMode = "preserveAspectCrop";
    };
    panels = [
      {
        location = "top";
        alignment = "center";
        lengthMode = "custom";
        minLength = 640;
        height = 40;
        hiding = "dodgewindows";
        opacity = "opaque";
        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.icontasks"
          "org.kde.plasma.marginsseparator"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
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
