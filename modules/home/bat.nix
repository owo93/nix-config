{
  programs.bat = {
    enable = true;
    config = {
      italic-text = "always";
      map-syntax = [
        "*.ino:C++"
        ".ignore:Git Ignore"
      ];
      paging = "auto";
      style = "changes";
      theme = "TwoDark";
    };
  };
}
