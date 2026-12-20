{
  melpaBuild,
  emacsPackages,
  lib,
  fetchFromGitHub,
}:
melpaBuild {
  pname = "jj-diff";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "ccqpein/";
    repo = "jj-diff.el/";
    rev = "6d341c5cb489e6a69180c10d927fe1b79a79b2df";
    hash = "sha256-nC9LCz58HcRAIYzG3Dup7mdYhGdUkbdPFP61JAPu910=";
  };

  packageRequires = [
    emacsPackages.cl-lib
  ];

  meta = {
    description = "Interactive Jujutsu (jj) diff and split tool for Emacs";
    license = lib.licenses.mit;
  };
}
