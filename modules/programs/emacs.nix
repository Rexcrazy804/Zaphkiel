# My emacs setup does load pretty fast
# but it can be a teeny tiny bit slow
# when I want to quickly spawn and close a session (say for `jj split`)
{
  config,
  inputs,
  ...
}: let
  inherit (config.nixpkgs.hostPlatform) system;
  inherit (inputs.self.packages.${system}) emacs;
in {
  services.emacs = {
    enable = true;
    package = emacs;
    startWithGraphical = true;
  };
}
