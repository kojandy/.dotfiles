# directories
alias -- -='cd -'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias d='dirs -v'
alias l='ls -lah'
alias ls='ls --color=tty'

# i am sure that you are not expecting cp overwrites sth
alias cp='cp -i'
# alias rm='rm -I'

cdtemp() {
  local temp_dir exit_code cleanup
  temp_dir=$(mktemp -d) || return 1
  (
    cd "$temp_dir" || exit 1
    if (( $# == 0 )); then
      "$SHELL"
    else
      "$@"
    fi
  )
  exit_code=$?
  if ! rmdir "$temp_dir" 2>/dev/null; then
    read "cleanup?rm -rf $temp_dir? [Y/n] "
    [[ ! "$cleanup" =~ "^[nN]$" ]] && {
      rm -rf "$temp_dir" || return 1
    }
  fi
  return exit_code
}

alias ad='LC_CTYPE=en_US.UTF-8 agent-deck'
alias cc='claude'
alias k9s='LC_CTYPE=en_US.UTF-8 k9s'
alias vi='nvim'
pi() {
  local -a pi_command=(nono run --profile pi --allow-cwd --silent -- pi "$@")
  [[ "$PWD" == "$HOME" ]] && pi_command=(cdtemp "${pi_command[@]}")

  if [[ "${HERDR_ENV:-}" == "1" ]]; then
    HERDR_AGENT=pi "${pi_command[@]}"
  else
    "${pi_command[@]}"
  fi
}

# python
alias python='python3'
alias pip='pip3'
alias venv='[ ! -d venv ] && python3 -m venv venv; . venv/bin/activate'

# git
alias ga='git add'
alias gaa='git add --all'
alias gae='git add --edit'
alias gapa='git add --patch'
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'
alias gbv='git branch -vv'
alias gc='git commit -v'
alias gc!='git commit -v --amend'
alias gca='git commit -v -a'
alias gco='git checkout'
alias gcl='git clone --recurse-submodules'
alias gclean='git clean -fd'
alias gd='git diff'
alias gds='git diff --staged'
alias gdt='git difftool'
alias gdts='git difftool --staged'
alias gl='git pull'
glu() {git pull upstream $(LC_ALL=C git remote show upstream | sed -n '/HEAD branch/s/.*: //p')}
alias glog='git log --oneline --decorate --graph'
alias glogd="git log --format='%C(auto)%h %s %Cblue(%an, %cr)' @{1}.."
alias gm='git merge'
alias gma='git merge --abort'
alias gmc='git merge --continue'
alias gp='git push'
alias gp!='git push --force-with-lease'
alias gr='git remote'
alias gra='git remote add'
alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbi='git rebase -i'
alias grh='git reset'
alias grhh='git reset --hard'
alias gsb='git status -sb'
alias gsta='git stash push'
alias gstp='git stash pop'
alias gwip='git checkout wip || git checkout -b wip && git add --all && git commit -m "[WIP]" && git push -u origin wip'
alias gunwip='git pull && git branch wip origin/wip && git merge --squash --ff wip && git branch -d wip && git push origin :wip && git reset'

# jujutsu
alias j='jj'
alias ja='jj abandon'
alias jab='jj absorb'
alias jarr='jj arrange'
alias jb='jj bookmark list'
alias jba='jj bookmark advance'
alias jbc='jj bookmark create'
alias jbd='jj bookmark delete'
alias jbf='jj bookmark forget'
alias jbm='jj bookmark move'
alias jbmm='jj bookmark move "regex:\"master|main\"" -Bt'
alias jbo='jj bookmark list -a --color always | grep "^\S*@origin"'
alias jbr='jj bookmark rename'
alias jbt='jj bookmark track'
alias jbu='jj bookmark untrack'
alias jci='jj commit -m'
alias jcii='jj commit -im'
alias jcl='jj git clone'
alias jd='jj diff'
alias jds='jj describe'
alias jdup='jj duplicate'
alias je='jj edit'
alias jevo='jj evolog'
alias jf='jj git fetch'
alias jgi='jj git init'
alias jid='jj interdiff'
alias jl='jj log'
alias jla='jj log -r ::'
alias jlap='jlp -r ::'
alias jlas='jls -r ::'
alias jlo='jj log -r "untracked_origin_log()"'
alias jlp='jj log -pT builtin_log_detailed'
alias jn='jj new'
alias jnl='jj new "latest(mine())"'
alias jnm='jj new "latest(bookmarks(regex:\"master|main\"))"'
alias jop='jj operation log'
alias jopre='jj operation restore'
alias jp='jj git push'
alias jpar='jj parallelize'
alias jr='jj rebase'
alias jrl='jj rebase -d "latest(mine() ~ (::@ | @::))"'
alias jrm='jj rebase -d "latest(bookmarks(regex:\"master|main\"))"'
alias jre='jj restore'
alias jrs='jj resolve'
alias js='jj show'
alias jsp='jj split'
alias jsq='jj squash'
alias jst='jj status'
alias jun='jj undo'
alias jw='jj workspace list'
alias jwa='jj workspace add'
alias jwf='jj workspace forget'

# i am so cuet
alias claer='clear'
alias clera='clear'
alias celar='clear'
