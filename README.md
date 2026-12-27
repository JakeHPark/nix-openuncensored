# OpenUncensored for Nix

This flake packages the [OpenUncensored](https://openuncensored.com/) desktop AppImage for `x86_64-linux`.

## Run or install

From a checkout, run `nix run .`, build with `nix build .#openuncensored`, or install into your Nix profile with `nix profile install .#openuncensored`.

To use the package in NixOS, add this checkout as a flake input. Replace the path with its GitHub flake URL once published.

```nix
inputs.nix-openuncensored = {
  url = "path:/absolute/path/to/nix-openuncensored";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

Use the overlay in a NixOS module with `inputs` in scope.

```nix
{ pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.nix-openuncensored.overlays.default ];
  environment.systemPackages = [ pkgs.openuncensored ];
}
```

## Package updates

The GitHub Actions workflow checks for a new upstream release every six hours. It can also be run manually from the Actions tab on the default branch. The workflow updates the version and published AppImage checksum, builds the package, then commits and pushes a successful update to the default branch. GitHub Actions needs permission to push to that branch.

For a local update, run `./update.sh` with Bash, curl, jq, and Nix available, then verify it with `nix build .#openuncensored`.

## License

The flake and update tooling are licensed under the [MIT License](LICENSE).
The OpenUncensored AppImage is covered by its upstream licenses.
