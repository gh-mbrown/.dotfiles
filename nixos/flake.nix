{
    description = "My NixOS Config";
    inputs = {
        nixpkgs.url = "github:/NixOS/nixpkgs/nixos-26.05";
    };
    outputs = { self, nixpkgs, ... }: {
        nixosConfigurations.nixos = nixpkgs.lib.nixos.System {
            system = "x86_64-linux";
            modules = [
                ./configuration.nix
            ];
        };
    };
}
