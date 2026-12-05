{
  config,
  lib,
  pkgs,
  ...
}: let
  nemo_sda1_luks_key_path = "/etc/nemo_sda1_luks.key";
in {
  imports = [
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.auto-optimise-store = true;

  sops.secrets.description = {};
  sops.secrets.xeno_pw_hash.neededForUsers = true;
  sops.secrets.nemo_sda1_luks_key = {
    key = "slim_sda1_luks_key";
    owner = "root";
    path = nemo_sda1_luks_key_path;
  };

  security.sudo.wheelNeedsPassword = false;

  boot = {
    initrd.luks.devices.cryptroot.device = "/dev/disk/by-uuid/497734d2-3981-41bc-805d-5839cef1e85c";
    loader = {
      efi.canTouchEfiVariables = false;
      grub = {
        enable = true;
        device = "/dev/nvme0n1";
        efiSupport = true;
        efiInstallAsRemovable = false;
      };
    };
    binfmt.emulatedSystems = [
      "aarch64-linux"
      "armv6l-linux"
      "armv7l-linux"
    ];
  };

  fileSystems."/".options = [ "x-systemd.device-timeout=infinity" ];

  environment.etc.crypttab = {
    mode = "0600";
    text = ''
      # <volume-name> <encrypted-device> [key-file] [options]
      cryptDataPv UUID=bfadeb78-06fa-4ee3-9243-1abcb6f3ca84 ${nemo_sda1_luks_key_path}
    '';
  };

  networking.hostName = "nemo";
  networking.wireless.enable = true;
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Berlin";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    #keyMap = "us";
    useXkbConfig = true; # use xkb.options in tty.
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  users.users.xeno = {
    isNormalUser = true;
    #
    # use hashedPasswordFile with a secret when creating
    # new users. It will not impact existing ones
    #
    #hashedPasswordFile = config.sops.secrets.xeno_pw_hash.path;
    extraGroups = [
      "wheel"
      "dialout"
    ];
    packages = with pkgs; [
      tree
    ];
  };

  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    alejandra
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = ["xeno"];
    };
  };

  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [22];
  networking.firewall.allowedUDPPorts = [];
  services.avahi.openFirewall = lib.mkForce false;

  system.stateVersion = "26.05";
}
