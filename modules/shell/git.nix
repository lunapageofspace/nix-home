{ user, pkgs, lib, ... }: {
    programs.git = {
        enable = true;
        lfs.enable = true;
        settings = {
            pull.rebase = false;
            init.defaultBranch = "main";
            safe.directory = "/etc/nixos";
            core.excludesfile = "$NIXOS_CONFIG_DIR/scripts/gitignore";
        };
    };
    home.packages = builtins.trace "git module system = ${pkgs.stdenv.hostPlatform.system}" ([
        pkgs.git-filter-repo
        pkgs.git-xet
        pkgs.gitui
      ]
      ++ lib.optional (!pkgs.stdenv.hostPlatform.isAarch64) pkgs.git-annex
    );
}
