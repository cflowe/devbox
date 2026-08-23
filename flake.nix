# nix build .#terragrunt-<version>
{
  description = "Project development packages";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
    in
    {
      packages = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          #terragrunt-<version> = pkgs.callPackage ./packages/terragrunt.nix rec {
          #  commit  = "<commit-sha>";
          #  srcHash = nixpkgs.lib.fakeHash
          #  vendorHash =  nixpkgs.lib.fakeHash
          #  version_suffix = version
          #  version = "<version>"
          #};

          terragrunt-pr6611-3b9eb76 = pkgs.callPackage ./packages/terragrunt.nix rec {
            commit  = "3b9eb76958599ea4fd12a73679c23d6d073e9eec";
            srcHash = "sha256-YwNE7C4lp34xgYyAkVpM2+ERn/XZW07fb0NI0KTEyC4=";
            vendorHash = "sha256-H6NF/V0wzPSusq606+BvORYxJFdMSFGoD8bl++WdoFM=";
            binary_suffix = "pr6611-${builtins.substring 0 7 commit}";
            version = "git-${binary_suffix}";
          };

          terragrunt-v1-1-3 = pkgs.callPackage ./packages/terragrunt.nix rec {
            commit  = "54c43a44c62c3171c0279951cf44877af1a2ecb3";
            srcHash = "sha256-JovTD88P/9IUX1y1AG/NhkIRRPCa0eAwJSx5qfg+4Ck=";
            vendorHash = "sha256-eqoT9On/nGwJIbWug4RQVmibbsqbTRa5MzOoFXgGmxc=";
            binary_suffix = version;
            version = "v1.1.3";
          };
        }
      );
    };
}
