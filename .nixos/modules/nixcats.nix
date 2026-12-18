{ config, lib, inputs, ... }: let
  utils = inputs.nixCats.utils;
in {
  imports = [
    inputs.nixCats.nixosModules.default
  ];
  config = {
    nixpkgs.overlays = [
      (final: prev: {
        delve = inputs.nixpkgs-unstable.legacyPackages.${prev.stdenv.hostPlatform.system}.delve;
      })
    ];
    # this value, nixCats is the defaultPackageName you pass to mkNixosModules
    # it will be the namespace for your options.
    nixCats = {
      enable = true;
      # nixpkgs_version = inputs.nixpkgs;
      # this will add an overlay for any plugins
      # in inputs named "plugins-pluginName" to pkgs.neovimPlugins
      # It will not apply to overall system, just nixCats.
      addOverlays = [
        (utils.standardPluginOverlay inputs)
      ];
      # see the packageDefinitions below.
      # This says which of those to install.
      packageNames = [ "myNixModuleNvim" ];

      luaPath = /home/oschdi/.config/nvim;

      # the .replace vs .merge options are for modules based on existing configurations,
      # they refer to how multiple categoryDefinitions get merged together by the module.
      # for useage of this section, refer to :h nixCats.flake.outputs.categories
      categoryDefinitions.replace = ({ pkgs, settings, categories, extra, name, mkPlugin, ... }@packageDef: {
        lspsAndRuntimeDeps = {
          general = with pkgs; [
            clang-tools # clangd lsp
            csharp-ls
            lua-language-server
            typescript-language-server
            gopls # go lsp
            go # required by gopls
            delve # go debugger
            netcoredbg # c# debugger
            lldb # c/c++ debugger (lldb-dap)
            (python3.withPackages (ps: [ ps.debugpy ])) # python debugger
            pyright
            texlab # latex lsp
            ripgrep
            fd
            lazygit
          ];
        };
        startupPlugins = {
          general = with pkgs.vimPlugins; [
            plenary-nvim
            telescope-nvim # fuzzy finder
            nvim-treesitter.withAllGrammars # syntax highlighting
            nvim-lspconfig # lsp configuration 
            tokyonight-nvim # color scheme
            gruvbox-nvim
            mini-icons
            nvim-web-devicons
            nvim-cmp
            luasnip
            cmp-nvim-lsp
            cmp-path
            cmp-buffer
            cmp-cmdline
            which-key-nvim # key bind tipps
            neo-tree-nvim # file explorer
            nvim-autopairs # pairing brackets etc.
            bufferline-nvim # buffer bar at the top
            lualine-nvim # status line at the bottom
            toggleterm-nvim # terminal
            vimtex # latex editing, compilation and synctex
            indent-blankline-nvim # indent line markers
            nvim-dap # debugger client
            nvim-dap-go # go adapter
            nvim-dap-python # python adapter
            nvim-dap-ui # debugger ui
            nvim-dap-virtual-text # inline debug values
          ];
          # themer = with pkgs; [
          #   # you can even make subcategories based on categories and settings sets!
          #   (builtins.getAttr packageDef.categories.colorscheme {
          #       "onedark" = onedark-vim;
          #       "catppuccin" = catppuccin-nvim;
          #       "catppuccin-mocha" = catppuccin-nvim;
          #       "tokyonight" = tokyonight-nvim;
          #       "tokyonight-day" = tokyonight-nvim;
          #     }
          #   )
          # ];
        };
        optionalPlugins = {
          general = [];
        };
        # shared libraries to be added to LD_LIBRARY_PATH
        # variable available to nvim runtime
        sharedLibraries = {
          general = with pkgs; [
            # libgit2
          ];
        };
        environmentVariables = {
          test = {
            CATTESTVAR = "It worked!";
          };
        };
        extraWrapperArgs = {
          test = [
            '' --set CATTESTVAR2 "It worked again!"''
          ];
        };
        # lists of the functions you would have passed to
        # python.withPackages or lua.withPackages

        # get the path to this python environment
        # in your lua config via
        # vim.g.python3_host_prog
        # or run from nvim terminal via :!<packagename>-python3
        python3.libraries = {
          test = (_:[]);
        };
        # populates $LUA_PATH and $LUA_CPATH
        extraLuaPackages = {
          test = [ (_:[]) ];
        };
      });

      # see :help nixCats.flake.outputs.packageDefinitions
      packageDefinitions.replace = {
        # These are the names of your packages
        # you can include as many as you wish.
        myNixModuleNvim = {pkgs, name, ... }: {
          # they contain a settings set defined above
          # see :help nixCats.flake.outputs.settings
          settings = {
            suffix-path = true;
            suffix-LD = true;
            wrapRc = true;
            # unwrappedCfgPath = "/path/to/config";
            # IMPORTANT:
            # your alias may not conflict with your other packages.
            aliases = [ "nvim" ];
            # neovim-unwrapped = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.neovim;
          };
          # and a set of categories that you want
          # (and other information to pass to lua)
          categories = {
            general = true;
          };
        };
      };

      # you can do it per user as well
      # users.REPLACE_ME = {
      #   enable = true;
      #   packageNames = [ "REPLACE_MEs_VIM" ];
      #   categoryDefinitions.replace = ({ pkgs, settings, categories, extra, name, mkPlugin, ... }@packageDef: {});
      #   packageDefinitions.replace = {
      #     REPLACE_MEs_VIM = {pkgs, name, ...}: {
      #       settings = {};
      #       categories = {};
      #     };
      #   };
      # };
    };
  };
}
