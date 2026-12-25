{ inputs, ... }: {
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];
  programs.plasma = {
    enable = true;
    panels = [
      {
        location = "top";
        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.icontasks"
          "org.kde.plasma.marginsseparator"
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
