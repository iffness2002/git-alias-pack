[alias]
    st = status --short --branch
    co = checkout
    sw = switch
    br = branch --sort=-committerdate --format='%(refname:short)'
    lg = log --oneline --graph --decorate --all
    last = log -1 --stat
    unstage = reset HEAD --
    amend = commit --amend --no-edit
    aliases = config --get-regexp '^alias[.]'
    sp = "!f() { sh \"$HOME/.config/git/git-safe-push\" \"$@\"; }; f"
    wip = "!f() { git add -A && git commit -m \"wip: ${1:-checkpoint}\"; }; f"
