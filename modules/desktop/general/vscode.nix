{ pkgs, config, ... }: {
    programs.vscode = {
        enable = true;
        profiles.default = {
            enableUpdateCheck = false; # It is annoying
            userSettings = {
                "chat.disableAIFeatures" = true;
                "dotfiles.repository" = "https://github.com/TkPegatron/dotfiles.git";
                "dotfiles.installCommand" = "install.sh";
                "editor.renderWhitespace" = "all";
                "editor.fontFamily" = "'CaskaydiaCove Nerd Font Mono','Droid Sans Mono', 'monospace', monospace";
                "editor.fontLigatures" = true;
                "workbench.colorTheme" = "Catppuccin Mocha";
                "workbench.iconTheme" = "catppuccin-mocha";
                "git.confirmSync" = false;
                "terminal.integrated.enableMultiLinePasteWarning" = false;
                "cSpell.enabled" = false;
                "cSpell.dictionaryDefinitions" = [
                    {
                        "name" = "user-words";
                        "path" = "${config.xdg.configHome}/cspell-dictionary.txt";
                        "addWords" = true;
                    }
                ];
                "cSpell.dictionaries" = [
                    "user-words"
                ];
            };
            keybindings = [
                {
                    "key" = "ctrl+shift+v";
                    "command" = "-markdown.togglePreview";
                }
            ];
            extensions = with pkgs.vscode-extensions; [
                bbenoist.nix
                zxwy9.evenbettercomments
                oderwat.indent-rainbow
                catppuccin.catppuccin-vsc
                catppuccin.catppuccin-vsc-icons
                davidanson.vscode-markdownlint
                bierner.markdown-checkbox
                bierner.markdown-emoji
                ms-vscode-remote.remote-ssh
            ];
        };
    };
    xdg.configFile = {
        "cspell-dictionary.txt".text = builtins.readFile ./config/cspell-dictionary.txt;
    };
}