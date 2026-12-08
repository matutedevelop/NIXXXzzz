{
  description = "Nixos config flake";

  # --- CUDA MANTAINERS ---
  nixConfig = {
    extra-substituters = [
      "https://cuda-maintainers.cachix.org"
      "https://hyprland.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    ];
  };
  # ------------------------------


  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";


    hyperland.url = "github:hyprwm/Hyprland";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Spicetify
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";


    # Zen
    zen-browser.url = "github:youwen5/zen-browser-flake/5f8f1af9d29c59175e95937f14e0c4ba6418f2cb";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";


    nixos-hardware.url = "github:NixOS/nixos-hardware/master";


    llm-agents.url = "github:numtide/llm-agents.nix";

    #hermes-agent.url = "github:NousResearch/hermes-agent";


    # quickshell
    quickshell = {
      # add ?ref=<tag> to track a tag
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";

      # THIS IS IMPORTANT
      # Mismatched system dependencies will lead to crashes and other issues.
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = { self, nixpkgs, nixos-hardware, ... }@inputs: {
    # use "nixos", or your hostname as the name of the configuration
    # it's a better practice than "default" shown in the video
    nixosConfigurations.arroio = nixpkgs.lib.nixosSystem {

      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        inputs.home-manager.nixosModules.home-manager
        nixos-hardware.nixosModules.lenovo-legion-16iax10h
        #hermes-agent.nixosModules.default

        {
          nixpkgs.config.allowUnfree = true;
        }

      ];

    };
  };
}
