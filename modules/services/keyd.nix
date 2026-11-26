{
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = ["*"];
      settings = {
        main = {
          capslock = "overload(alt_motion, esc)";
          esc = "capslock";
          # compose = "overload(menu_layer, compose)";
        };
        "alt_motion:A" = {
          h = "left";
          j = "down";
          k = "up";
          l = "right";
          b = "C-left";
          ";" = "backspace";

          # ensures that capslock + enter/backspace doesn't become A+enter/backspace
          enter = "enter";
          backspace = "backspace";
        };
      };
    };
  };

  # borrowed from the nixOS wiki
  # Optional, but makes sure that when you type the make palm rejection work with keyd
  # https://github.com/rvaiya/keyd/issues/723
  environment.etc."libinput/local-overrides.quirks".text = ''
    [Serial Keyboards]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';
}
