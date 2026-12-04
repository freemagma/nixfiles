{ pkgs, system, inputs, ... }:

let
  mypkgs = inputs.self.packages.${system};
in
{
  home.packages = with pkgs; [
    # general
    gcc
    efm-langserver
    file

    # nix
    nixpkgs-fmt

    # lua
    lua-language-server
    luaformatter

    # tex
    texlab

    # python
    pyright

    # zig 
    zls

    # java 
    java-language-server

    # javascript 
    vscode-langservers-extracted
    prettier
  ];

  xdg.configFile."nvim/lua/lib" = {
    source = ./lib;
    recursive = true;
  };

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    withPython3 = true;
    withRuby = false;

    plugins = with pkgs.vimPlugins; [
      # general
      which-key-nvim
      (nvim-treesitter.withPlugins (p: with p; [
        c
        bibtex
        cmake
        cpp
        css
        dockerfile
        elixir
        html
        javascript
        json
        latex
        make
        nix
        python
        scss
        toml
        typescript
        yaml
        zig
      ]))
      lightspeed-nvim
      vim-surround
      direnv-vim
      nvim-autopairs
      comment-nvim
      guess-indent-nvim

      # visual
      catppuccin-nvim
      lualine-nvim
      bufferline-nvim
      mypkgs.scope-nvim

      # navigation
      nvim-tree-lua
      nvim-web-devicons
      telescope-nvim
      telescope-fzf-native-nvim
      project-nvim

      # git
      vim-fugitive

      # LSP
      nvim-lspconfig
      lean-nvim

      # completion
      nvim-cmp
      cmp-nvim-lsp
      cmp-path
      cmp-buffer
      cmp-cmdline
      cmp-omni

      luasnip
      cmp_luasnip
    ];

    extraConfig =
      ''
        ${builtins.readFile ./base.vim}
        lua << EOF
          ${builtins.readFile ./base.lua}
          ${builtins.readFile ./visual.lua}
          ${builtins.readFile ./treesitter.lua}
          ${builtins.readFile ./completion.lua}
          ${builtins.readFile ./snips.lua}
          ${builtins.readFile ./lsp.lua}
          ${builtins.readFile ./navigation.lua}
          ${builtins.readFile ./localkeys.lua}
        EOF
      '';
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    SUDO_EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
