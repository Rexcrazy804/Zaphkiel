{
  lib,
  emacsPackagesFor,
  emacs-pgtk,
  # extra packages wrapped with emacs
  nib,
  alejandra,
  runCommand,
}: let
  extraPkgs = [
    nib
    alejandra
  ];
in
  (emacsPackagesFor emacs-pgtk).emacsWithPackages (epkgs: [
    epkgs.nix-mode
    epkgs.slime
    epkgs.paredit
    epkgs.markdown-mode
    epkgs.envrc
    epkgs.nix-ts-mode
    # tree sitter
    epkgs.treesit-grammars.with-all-grammars
    # using symlinkjoin ends up with tresitter being broken among other things
    # so this is a hacky way to add extra packages.
    (runCommand "default.el" {} ''
      mkdir -p $out/share/emacs/site-lisp
      cat <<EOF > $out/share/emacs/site-lisp/default.el
      ;; -*- lexical-binding: t; -*-
      (setenv "PATH" (concat "${lib.makeBinPath extraPkgs}" ":" (getenv "PATH")))
      EOF
    '')
    (epkgs.callPackage ./plugins/jj-diff.nix {})
  ])
