{
  lib,
  pkgs,
  ...
}: {
  imports = [../shared/boot.nix];

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    loader.grub.enable = lib.mkForce false;
    loader.systemd-boot.enable = lib.mkForce false;

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
  };

  environment.systemPackages = [pkgs.sbctl];
}
