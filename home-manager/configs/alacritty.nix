{ ... }:

{
  programs.alacritty = {
    enable = true;
	theme = "iterm";
    settings = {
      font = {
        size = 12;
        normal = {
          family = "Maple Mono NF";
          style = "Regular";
        };
        bold = {
          family = "Maple Mono NF";
          style = "Bold";
        };
        italic = {
          family = "Maple Mono NF";
          style = "Italic";
        };
        bold_italic = {
          family = "Maple Mono NF";
          style = "Bold Italic";
        };
      };
      window = {
        dimensions = {
          columns = 100;
          lines = 30;
        };
      };
    };
  };
}
