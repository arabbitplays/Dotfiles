{ lib, config, pkgs, inputs, ... }:
let
    module_dir = ../modules;
in
    {
    imports =
        [ # Include the results of the hardware scan.
            ../hardware-configuration.nix
            "${module_dir}/base.nix"
            "${module_dir}/desktop.nix"
            "${module_dir}/bluetooth.nix"
            "${module_dir}/users.nix"
            "${module_dir}/shell.nix"
            "${module_dir}/steam.nix"
            "${module_dir}/virtual_machine.nix"
            "${module_dir}/user-programs.nix"
            "${module_dir}/networking.nix"
            "${module_dir}/nixcats.nix"
            "${module_dir}/onedrive.nix"
            "${module_dir}/latex.nix"

            "${module_dir}/areas.nix" 
            "${module_dir}/selfhosting.nix"       
        ];

    programmingModule.enable = true;
    musicModule.enable = true;
    artModule.enable = true;
    virtualMachineModule.enable = false;
    onedriveModule.enable = true;
    latexModule.enable = true;

    postgresModule.enable = true;
    dockerModule.enable = false;

    hypr-desktop.enable = true;
    networking.hostName = lib.mkForce "nix-laptop"; # Override your hostname.

    # Energy efficiency
    powerManagement.enable = true;

    services.tlp = {
        enable = true;
       settings = {
            CPU_SCALING_GOVERNOR_ON_AC = "performance";
            CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

            CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
            CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

            CPU_MIN_PERF_ON_AC = 0;
            CPU_MAX_PERF_ON_AC = 100;
            CPU_MIN_PERF_ON_BAT = 0;
            CPU_MAX_PERF_ON_BAT = 20;

            # START_CHARGE_THRESH_BAT0 = 40;
            # STOP_CHARGE_THRESH_BAT0 = 80;
        };
    };


    environment.systemPackages = with pkgs; [
        #jetbrains.pycharm
        unityhub
        vscode
        jetbrains.goland

        go
        gotools        # goimports etc.
        golangci-lint

        meson
        pkg-config
        gcc
        cmake
        ninja
        python3
        anki

        fontconfig
        freetype
        libGL
        libx11
        libxext
        libxrender
        libxi
        libxrandr
        libice
        libsm 
        dotnet-sdk_10
    ];
    nixCats.enable = true;

    services.mailpit.instances.default = {
      # defaults: SMTP on 127.0.0.1:1025, web UI on 127.0.0.1:8025
    };
    services.postfix = {
      enable = true;
      settings.main.relayhost = [ "[127.0.0.1]:1025" ];
    };


    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
}
