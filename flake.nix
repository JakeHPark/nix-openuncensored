{
  description = "OpenUncensored desktop packaged for Nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      overlay = final: _prev: {
        openuncensored = final.callPackage ./package.nix { };
      };
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ overlay ];
      };
    in
    {
      overlays.default = overlay;

      packages.${system} = {
        inherit (pkgs) openuncensored;
        default = pkgs.openuncensored;
      };
    };
}
