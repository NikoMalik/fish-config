# ~/.config/fish/config.fish

# -------------------------------
# PATH
# -------------------------------
# set -gx PATH $HOME/.cargo/bin $HOME/.nix-profile/bin /nix/var/nix/profiles/default/bin $HOME/go/bin /bin /usr/local/sbin /usr/local/bin /usr/bin /opt/bin /usr/lib/llvm/20/bin /opt/cuda/bin  /home/niko/src/zls/zig-out/bin/ /home/niko/.local/bin /home/niko/.spicetify $PATH

set -gx PATH \
    $HOME/.cargo/bin \
    $HOME/.nix-profile/bin \
    /nix/var/nix/profiles/default/bin \
    $HOME/go/bin \
    /bin \
    /usr/local/sbin \
    /usr/local/bin \
    /usr/bin \
    /opt/bin \
    /usr/lib/llvm/22/bin \
    /opt/cuda/bin \
    /home/niko/.local/bin \
    /home/niko/.spicetify


fish_add_path -g $GOBIN $HOME/.cargo/bin $HOME/.local/bin
set -gx ZIG_GLOBAL_CACHE_DIR /mnt/cache/zig/global
set -gx ZIG_LOCAL_CACHE_DIR /mnt/cache/zig/local
set -gx BUN_OPTIONS "--preload=$HOME/.local/bin/no-agent-summary.js"
set -gx CARGO_TARGET_DIR /mnt/cache/cargo-target
# set -gx ZIG_GLOBAL_CACHE_DIR /mnt/windows_d/cache/zig
# -------------------------------
# ENVS
# -------------------------------
set -gx GOCACHE /mnt/cache/go/build
set -gx GOPATH $HOME/go
set -gx GOBIN $GOPATH/bin
set -gx QT_QPA_PLATFORMTHEME gtk3
set -gx GDK_BACKEND wayland
set -gx EDITOR nvim
set -gx SAL_USE_VCLPLUGIN gtk3
set -gx NVM_DIR $HOME/.nvm
set -gx GOTELEMETRY off
set -gx RUSTUP_AUTO_INSTALL 0



#pavucontrol audio!
# -------------------------------
# ALIAS
# -------------------------------
function gll     ; git log --oneline $argv              ; end
function gs      ; git status $argv               ; end
function gl      ; git log --oneline --graph --decorate $argv ; end
function ga      ; git add . $argv                 ; end
function gc      ; git commit $argv                ; end
function gcb     ; git checkout -b $argv           ; end
function gco     ; git checkout $argv             ; end
function gb      ; git branch $argv                ; end
function gundo   ; git reset --soft HEAD~1 $argv   ; end
function gbr     ; git branch -r $argv            ; end
function gpl     ; git pull $argv                 ; end
function git-sync   ; git fetch origin && git rebase origin/main $argv ; end
function git-merge  ; git fetch origin && git merge origin/main $argv ; end
function git-log-reverse ; git log --oneline --reverse $argv ; end
function git-revert-commit ; git revert -n $argv   ; end
function gt-substatus ; git submodule status $argv ; end
function disk         ; sudo smartctl -a $argv         ; end
function disk-health  ; sudo smartctl -aH $argv        ; end
function size-folder  ; du -sh $argv                   ; end
function nv  ; nvim  $argv                   ; end
function jlog --description 'one-line colored JSON logs'
      jq -Rr --unbuffered '
      (fromjson? // null) as $j
      | if ($j | type) != "object" then .
        else
          ($j.LEVEL // $j.level // "") as $l
          | (if $l == "ERROR" or $l == "FATAL" then "\u001b[31m"
             elif $l == "WARN" or $l == "WARNING" then "\u001b[33m"
             elif $l == "DEBUG" then "\u001b[90m"
             else "\u001b[32m" end) as $c
          | "\u001b[90m\($j.TIME // $j.time // "")\u001b[0m \($c)\($l)\u001b[0m [\($j.subsystem // "-")] \u001b[1m\($j.MESSAGE // $j.msg // $j.message // "")\u001b[0m "
            + ($j | del(.LEVEL, .level, .TIME, .time, .MESSAGE, .msg, .message, .subsystem, .host, .pid, .CALLER)
               | to_entries | map(select(.value != "" and .value != null))
               | map("\u001b[36m\(.key)\u001b[0m=\(.value | tostring)") | join(" "))
        end'
  end

function jlogv --description 'full pretty JSON logs with colors'
      jq -RC --unbuffered 'fromjson? // .'
end

function cleanup ;
    sudo rm -rf /var/tmp/portage/*
    sudo rm -rf /var/cache/distfiles/*
    sudo rm -rf /var/cache/binpkgs/*
end
function need-for       ; equery h $argv               ; end
function equery_versions ; equery list -po $argv       ; end
function gentoo-gc      ; sudo eclean-dist --deep $argv ; end
function update         ; sudo emerge -avtDNUu @world $argv ; end
function full-replace   ; sudo emerge -avuDN @world  $argv ; end
function grub-update    ; sudo grub-mkconfig -o /boot/grub/grub.cfg $argv ; end
function gentoo-package-size
    qsize -v --nocolor | awk '{
        for (i=1; i<=NF; i++) {
            if ($i ~ /^[0-9.]+[KMG]$/) {
                size=$i
                unit=substr(size, length(size))
                val=substr(size, 1, length(size)-1)
                if (unit=="K") val/=1024
                else if (unit=="G") val*=1024
                sum+=val
            }
        }
    }
    END {printf "Total size: %.2f MB (%.2f GB)\n", sum, sum/1024}'
end


# Docker
function dockerd-start    ; sudo rc-service docker start $argv     ; end
function dockerd-stop     ; sudo rc-service docker stop $argv      ; end
function dockerd-restart  ; sudo rc-service docker restart $argv   ; end

function dps   ; docker ps $argv      ; end
function dpsa  ; docker ps -a $argv   ; end
function dimg  ; docker images $argv  ; end
function drm   ; docker rm -f $argv   ; end  # оставил с -f — чаще нужен
function drmi  ; docker rmi $argv     ; end
function dexec ; docker exec -it $argv ; end
function drstop ; docker stop $argv   ; end
function dlogs  ; docker logs -f $argv ; end

# Gentoo helpers
function emerge-search  ; equery list $argv           ; end
function emerge-info    ; equery uses $argv            ; end
function emerge-files   ; equery files $argv           ; end
function emerge-deps    ; equery depgraph $argv        ; end
function etc-update     ; sudo etc-update $argv        ; end
function eqd            ; equery depends $argv         ; end
function equ            ; equery uses $argv            ; end
function eqg            ; equery g $argv               ; end
function epkg           ; emerge -pv $argv             ; end
function esync          ; emerge --sync $argv          ; end
function emc            ; emerge --depclean $argv      ; end
function emn            ; emerge -avuDN @world $argv   ; end
function emr            ; emerge --deselect $argv      ; end
function eixi           ; eix --installed $argv        ; end
function image    ; qimgv $argv      ; end

# Misc
function calendar ; calcurse $argv   ; end
function firefox  ; /usr/bin/firefox-bin $argv ; end
function ls       ; lsr -a $argv        ; end
alias n nvim


function gdef --description 'default branch of origin'
      git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | string replace origin/ ''; or echo main 
end

function git-sync --description 'rebase current branch on origin default branch'
    git fetch origin; and git rebase origin/(gdef) $argv
end

function gclean --description 'delete local branches already merged into default branch'
    set -l def (gdef)
    git branch --merged $def | string trim | string match -v -r "^(\*|$def\$)" | xargs -r git
branch -d
end


function port --description 'who listens on a port'
    ss -ltnup | grep -E ":$argv[1]\b"
end

function killport --description 'kill process listening on a tcp port'
    set -l pids (ss -ltnp "sport = :$argv[1]" | string match -r -a -g 'pid=(\d+)' | sort -u)
    test -n "$pids"; or begin; echo "nothing on :$argv[1]"; return 1; end
    kill $pids
end

function mkcd --description 'mkdir and cd'
    mkdir -p $argv[1]; and cd $argv[1]
end

function bak --description 'copy file with timestamp suffix'
    for f in $argv
        cp -a $f $f.(date +%Y%m%d-%H%M%S).bak
    end
end

function retry --description 'run command until it succeeds, retry N=<n> default 10'
    set -l n (set -q N; and echo $N; or echo 10)
    for i in (seq $n)
        $argv; and return 0
        echo "attempt $i/$n failed" >&2
        sleep 1
    end
    return 1
end

function serve --description 'static http server in current dir'
    python3 -m http.server (set -q argv[1]; and echo $argv[1]; or echo 8000)
end

function httpj --description 'curl and pretty json'
    curl -sS $argv | jq -C . | less -R
end

function gotest --description 'go tests with race and no cache'
    go test -race -count=1 ./... $argv
end

function gocover --description 'go coverage in browser'
    go test -coverprofile=/tmp/cover.out ./... $argv; and go tool cover -html=/tmp/cover.out
end


function dsh --description 'shell in docker container'
    docker exec -it $argv[1] sh -c 'command -v bash >/dev/null && exec bash || exec sh'
end

# -------------------------------
# Fish greeting
# -------------------------------
set -U fish_greeting
if status is-interactive
      set -g fish_greeting
      atuin init fish | source

      abbr -a gs git status
      abbr -a ga git add
      abbr -a gc git commit
      abbr -a gco git checkout
      abbr -a gcb git checkout -b
      abbr -a gb git branch
      abbr -a gpl git pull
      abbr -a gp git push
      abbr -a gd git diff
      abbr -a gds git diff --staged
      abbr -a gl git log --oneline --graph --decorate

      abbr -a k kubectl
      abbr -a kgp kubectl get pods
      abbr -a kd kubectl describe
      abbr -a kx kubectl exec -it
  end

