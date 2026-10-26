{ pkgs }:
{
  lean = pkgs.mkShell {
    packages = with pkgs; [
      elan
      (vscode-with-extensions.override {
        vscode = vscodium;
        vscodeExtensions = with vscode-extensions; [
          pkief.material-icon-theme
          leanprover.lean4
          tamasfe.even-better-toml
          james-yu.latex-workshop
          catppuccin.catppuccin-vsc-icons
        ];
      })
    ];
  };
  rust = pkgs.mkShell {
    packages = with pkgs; [
      cargo
      rustc
      rustfmt
      (vscode-with-extensions.override {
        vscode = vscodium;
        vscodeExtensions = with vscode-extensions; [
          jnoortheen.nix-ide
          rust-lang.rust-analyzer
          catppuccin.catppuccin-vsc-icons
        ];
      })
    ];
  };
}
