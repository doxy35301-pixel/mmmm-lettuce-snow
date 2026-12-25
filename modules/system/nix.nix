{ pkgs, ... }:

{
  nix.package = pkgs.lix.overrideAttrs (oldAttrs: {
    mesonFlags = builtins.filter
      (flag: !(builtins.isString flag && (builtins.match ".*mimalloc.*" flag != null)))
      (oldAttrs.mesonFlags or []);
  });

  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [ "nix-command" "flakes" ];
    allowed-users = [ "root" "@wheel" ];
  };

  nix.extraOptions = ''
    !include /etc/nix/access-tokens.conf
  '';

  nixpkgs.config.allowUnfree = true;
}
