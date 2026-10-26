{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixosHardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgsLocal.url = "git+file:///home/jryans/Projects/Nix/nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixosHardware,
      nixpkgsLocal,
      ...
    }:
    {
      nixosConfigurations.saturn = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";
        specialArgs = {
          pkgsLocal = import nixpkgsLocal {
            inherit system;
            config.allowUnfreePredicate =
              pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "firefox-esr-140-bin-unwrapped" # Used by Zotero
              ];
            config.permittedInsecurePackages = [
              "firefox-esr-140-bin-unwrapped-140.17.0esr" # Used by Zotero
            ];
          };
        };
        modules = [
          nixosHardware.nixosModules.framework-13-7040-amd
          ./configuration.nix
        ];
      };
    };
}
