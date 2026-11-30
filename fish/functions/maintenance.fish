function maintenance

    # Update authorized_keys from GitHub (only when fetched correctly)
    curl -fsSL https://github.com/kemono.keys -o ~/.ssh/authorized_keys_tmp
    and begin
        # Validate that the fetched file actually contains public keys
        grep -qE '^(ssh-(ed25519|rsa|dss)|ecdsa-sha2-[a-z0-9-]+|sk-(ssh-ed25519|ecdsa-sha2-nistp256)@openssh\.com)' ~/.ssh/authorized_keys_tmp
    end
    and begin
        # Replace only on successful fetch and validation
        mv -f ~/.ssh/authorized_keys_tmp ~/.ssh/authorized_keys
        chmod 600 ~/.ssh/authorized_keys
    end
    or begin
        # Keep the current authorized_keys untouched on failure
        echo 'authorized_keys: skipped update (failed to fetch valid keys from GitHub)'
        rm -f ~/.ssh/authorized_keys_tmp
    end

    # apt update
    sudo -E apt --fix-broken install -y
    sudo -E apt update -y
    sudo -E apt dist-upgrade -y
    sudo -E apt full-upgrade -y
    sudo -E apt clean -y
    sudo -E apt autoremove --purge -y

    # other system update
    omf update
    git -C ~/dotfiles fetch -p
    ~/dotfiles/debian/bin/pip-install.fish
    ~/dotfiles/debian/tool/pokete.fish
    yes y | sudo -E lein upgrade
    lein ancient upgrade-profiles
    sudo yt-dlp --update

    # remove unused files (home directory)
    rm -rf ~/tmp/dotfiles
    rm -rf ~/.bash_login
    rm -rf ~/.bash_logout
    rm -rf ~/.bash_profile
    rm -rf ~/.bashrc
    rm -rf ~/.profile
    rm -rf ~/.wgets-hosts
    rm -rf ~/.cache
    rm -rf ~/.gnupg
    rm -rf ~/.httpie
    rm -rf ~/.mozilla
    rm -rf ~/.mplayer
    rm -rf ~/.slime-history.eld
    rm -rf ~/.viminfo
    rm -rf ~/.sudo_as_admin_successful
    rm -rf ~/.python_history
    rm -rf ~/.bash_history
    rm -rf ~/.lesshst

    # other clean up
    mclean
    yes yes | history clear
end
