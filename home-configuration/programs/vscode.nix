{
  config,
  pkgs,
  lib,
  ...
}:

{
  config = lib.mkIf config.home-config.programs.vscode.enable {
    programs.vscodium = {
      enable = true;
      profiles.default = {
        extensions = with pkgs.vscode-marketplace; [
          jnoortheen.nix-ide
          dnut.rewrap-revived
          james-yu.latex-workshop
          catppuccin.catppuccin-vsc-icons
        ];
        userSettings = {
          "editor.rulers" = [ 80 ];
          "editor.formatOnSave" = true;
          "workbench.iconTheme" = "catppuccin-mocha";
          "explorer.confirmDragAndDrop" = false;
          "workbench.colorTheme" = "Dark Modern";
          "nix.enableLanguageServer" = true;
          "editor.inlayHints.enabled" = "offUnlessPressed";
          "editor.tokenColorCustomizations"."comments" = "#999999";
          "latex-workshop.formatting.latex" = "latexindent";
          "latex-workshop.latex.autoBuild.run" = "never";
        };
      };
    };

    home.packages = with pkgs; [
      nixfmt
      nixd
    ];

    programs.vim.enable = true;
  };
}
