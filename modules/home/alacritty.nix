{
  programs.alacritty = {
    enable = true;
    theme = "solarized_osaka";
    settings = {
      terminal.osc52 = "CopyPaste";
      window = {
        padding = {
          x = 12;
        };
      };
      font = {
        size = 11.0;
        normal = {
          family = "Commit Mono Nerd Font";
          style = "Regular";
        };
        italic = {
          family = "Commit Mono Nerd Font";
          style = "Italic";
        };
        offset.y = 8;
      };
    };
  };

}
