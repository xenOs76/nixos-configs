{pkgs, ...}: {
  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "frappe";
    accent = "peach";

    bat.enable = true;
    btop.enable = true;
    cache.enable = true;
    chromium.enable = true;
    cursors.enable = false;
    delta.enable = true;
    element-desktop.enable = true;
    eza.enable = true;
    firefox.enable = true;
    fzf.enable = true;
    lazygit.enable = true;
    starship.enable = true;
    thunderbird.enable = true;
    yazi.enable = true;
    zed.enable = true;
    zellij.enable = true;

    kvantum.enable = false;
  };
}
