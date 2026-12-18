{ config, lib, pkgs, ... }:

let
    cfg = config.latexModule;

    # German spell dictionary for Neovim. English ships with Neovim itself.
    # Installed under share/nvim/site so it is picked up via Neovim's
    # default runtimepath (XDG_DATA_DIRS).
    vimSpellDe = pkgs.runCommand "vim-spell-de" {
        src = pkgs.fetchurl {
            url = "https://ftp.nluug.nl/pub/vim/runtime/spell/de.utf-8.spl";
            hash = "sha256-c8cQfqM5hWzb6SHeuSpFk5xN5uucByYdobndGfaDo9E=";
        };
    } ''
        install -Dm644 $src $out/share/nvim/site/spell/de.utf-8.spl
    '';
in
{
    options.latexModule = {
        enable = lib.mkEnableOption "LaTeX module";
    };

    config = lib.mkIf cfg.enable {
        system.activationScripts.latexModule = {
            text = ''
                echo "activating LaTeX Module"
            '';
        };

        environment.systemPackages = with pkgs; [
            texlive.combined.scheme-medium
            zathura # PDF viewer with SyncTeX support for VimTeX
            vimSpellDe
        ];
    };
}
