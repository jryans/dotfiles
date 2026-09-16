{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgsLocal.url = "git+file:///home/jryans/Projects/Nix/nixpkgs";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    {
      nixpkgs,
      nixpkgsLocal,
      systems,
      ...
    }:
    let
      forEachSystem =
        f:
        nixpkgs.lib.genAttrs (import systems) (
          system:
          f {
            pkgs = import nixpkgs {
              inherit system;
            };
            pkgsLocal = import nixpkgsLocal {
              inherit system;
            };
          }
        );
    in
    {
      devShells = forEachSystem (
        { pkgs, pkgsLocal }:
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              pkgsLocal.racket
            ];
          };
        }
      );
    };
}
