{
  emacsPackagesFor,
  emacs,
}:
(emacsPackagesFor emacs).emacsWithPackages (epkgs: [
  epkgs.nix-mode
  epkgs.slime
  epkgs.paredit
  epkgs.markdown-mode
  epkgs.envrc
])
