{
  description = "Lumbridge: personal TSPS world";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forEachSystem = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forEachSystem (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = [
            pkgs.nodejs_22
            # Corepack runs the Yarn release pinned in package.json's packageManager.
            (pkgs.writeShellScriptBin "yarn" ''exec ${pkgs.nodejs_22}/bin/corepack yarn "$@"'')
            # The Quest Helper bridge and the RuneLite gateway build with JDK 21.
            pkgs.jdk21
          ];
          COREPACK_ENABLE_DOWNLOAD_PROMPT = "0";
        };
      });

      formatter = forEachSystem (pkgs: pkgs.nixfmt);
    };
}
