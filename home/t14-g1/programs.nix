{ pkgs, ... }:

{
  programs.bash = {
    enable = true;
    initExtra = ''
      eval "$(zoxide init bash)"
      eval "$(fzf --bash)"
    '';

    shellAliases = {
      ls = "eza";
      ll = "eza -la";
      la = "eza -a";
      cat = "bat";
      top = "btm";
      du = "dust";
      df = "dysk";
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };
}
