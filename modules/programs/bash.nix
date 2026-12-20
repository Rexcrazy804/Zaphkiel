# NOTE: I do not quite use bash, but I sometimes use it inside emacs
# so when I do that I prefer having the jj aliases from fish.
# you might be wondering why I didn't write a cool function on top of config.programs.fish.shelAlliases
# Well. Keeping it Simple and WET as possible.
{
  programs.bash.shellAliases = {
    j = "jj st";
    jd = "jj describe";
    jdm = "jj describe -m";
    jdr = "jj diff -r"; # more imposters
    jc = "jj commit";
    jcm = "jj commit -m";
    jce = "jj config edit --repo"; # imposter ?
    jn = "jj new";
    jnm = "jj new -m";
    jnb = "jj new -B";
    jl = "jj log";
    jla = "jj log -r 'all()'";
    jlr = "jj log -r 'all()' --no-graph --template 'change_id.short(8) ++ \"\\t\" ++ description.first_line() ++ \"\\n\"' | fzf | awk '{print $1}'"; # a little cursed but I need a fuzzy finder
    js = "jj show";
    jsq = "jj squash -k -u -i --into";
    jsi = "jj squash -i --into";
    jsa = "jj absorb";
    jp = "jj push";
    jpa = "jj push --all";
    jpd = "jj push --deleted";
    jf = "jj git fetch";
    je = "jj edit";
    ja = "jj abandon";
    ju = "jj undo";
    jr = "jj redo";
    jb = "jj bookmark";
    jbm = "jj bookmark move";
    jbd = "jj bookmark delete";
    jba = "jj bookmark advance -t @-";
    jbt = "jj bookmark track";
    jbl = "jj bookmark list --tracked";
  };
}
