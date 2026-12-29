{
  emacsPackagesFor,
  emacs-pgtk,
  # extra packages wrapped with emacs
  nib,
  alejandra,
  hunspell,
}:
(emacsPackagesFor emacs-pgtk).emacsWithPackages (epkgs: [
  # plugins
  epkgs.nix-mode
  epkgs.slime
  epkgs.paredit
  epkgs.markdown-mode
  epkgs.envrc
  epkgs.nix-ts-mode
  epkgs.treesit-grammars.with-all-grammars

  # Lysec shilled this to me
  # now I shill this to you
  # with Love,
  epkgs.meow

  # vendored plugins
  (epkgs.callPackage ./plugins/jj-diff.nix {})

  # extra packages
  nib
  alejandra
  (hunspell.withDicts (dicts: [
    dicts.en-us
  ]))
])
