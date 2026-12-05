{inputs, pkgs, ...}: {
  home-manager.users.xeno = {
    home.packages = [
      inputs.nixpkgs-terraform.packages.${pkgs.stdenv.hostPlatform.system}."terraform-1.14"
    ];
  };
}
