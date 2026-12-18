{ config, lib, pkgs, ... }:

let
    cfg = config.onedriveModule;
in
{
    options.onedriveModule = {
        enable = lib.mkEnableOption "OneDrive sync module";
    };

    config = lib.mkIf cfg.enable {
        system.activationScripts.onedriveModule = {
            text = ''
                echo "activating OneDrive Module"
            '';
        };

        #   onedrive --synchronize
        services.onedrive.enable = true;
    };
}
