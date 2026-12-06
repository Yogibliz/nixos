{
  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://nix-community.cachix.org"
      "https://umbriel.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
    ];
  };

  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; } // {
        inherit self;
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ (inputs.import-tree ./modules) ];
      systems = [ "x86_64-linux" ];

      perSystem =
        { system, ... }:
        let
          pkgs = inputs.nixpkgs.legacyPackages.${system};
        in
        {
          packages.icat = pkgs.callPackage ./packages/icat.nix { };
        };

      flake =
        let
          # 1. System Builder (No Home Manager)
          mkHost =
            hostname: system:
            inputs.nixpkgs.lib.nixosSystem {
              inherit system;
              specialArgs = { inherit inputs hostname self; };
              modules = [
                ./hosts/${hostname}/configuration.nix
              ];
            };

          # 2. Standalone Home Manager Builder
          mkHome =
            hostname: system:
            inputs.home-manager.lib.homeManagerConfiguration {
              pkgs = import inputs.nixpkgs {
                inherit system;
                config = {
                  allowUnfree = true;
                  permittedInsecurePackages = [ ];
                };
              };
              extraSpecialArgs = { inherit inputs hostname self; };
              modules = [
                ./home/home.nix
                ./home/hosts/${hostname}.nix
              ];
            };
        in
        {
          nixosConfigurations = {
            "laptop" = mkHost "laptop" "x86_64-linux";
            "desktop" = mkHost "desktop" "x86_64-linux";
            "school" = mkHost "school" "x86_64-linux";
          };

          homeConfigurations = {
            "iris@laptop" = mkHome "laptop" "x86_64-linux";
            "iris@desktop" = mkHome "desktop" "x86_64-linux";
            "iris@school" = mkHome "school" "x86_64-linux";
          };
        };
    };
}
