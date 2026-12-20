{
  lib,
  emacsPackagesFor,
  emacs,
  symlinkJoin,
  makeWrapper,
  # extra packages wrapped with emacs
  nib,
  alejandra,
}: let
  extraPkgs = [
    nib
    alejandra
  ];

  emacs-wrapped = symlinkJoin {
    inherit (emacs) pname version meta;

    paths = [emacs];
    nativeBuildInputs = [makeWrapper];

    postBuild = ''
      wrapProgram $out/bin/emacs \
        --prefix PATH : ${lib.makeBinPath extraPkgs}
    '';
  };
in
  (emacsPackagesFor emacs-wrapped).emacsWithPackages (epkgs: [
    epkgs.nix-mode
    epkgs.slime
    epkgs.paredit
    epkgs.markdown-mode
    epkgs.envrc
    epkgs.nix-ts-mode
  ])
