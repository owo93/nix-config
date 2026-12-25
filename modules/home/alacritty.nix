{

  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        decorations = "None";
        padding = {
          x = 4;
          y = 4;
        };
      };
      font = {
        size = 12.0;
        normal = {
          family = "Commit Mono Nerd Font";
          style = "Regular";
        };

        offset.y = 8;
      };
    };
  };

}
