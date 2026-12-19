{
  description = "robinbb.com blog";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      forAllSystems = f: nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ] (system: f nixpkgs.legacyPackages.${system});
    in {
      # The tools that ./build, ./lint and ./check use, as listed in
      # tools/lib/prereqs.rb. ./prereqs checks that they are all present.
      devShells = forAllSystems (pkgs:
        {
          default = pkgs.mkShell {
            nativeBuildInputs = [
              pkgs.hugo
              (pkgs.ruby.withPackages (ps: [ ps.nokogiri ]))
              pkgs.lychee
              (pkgs.lib.getBin pkgs.libxml2) # xmllint
              pkgs.codespell
              pkgs.nodejs # npx, which runs the tools published on npm
            ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
              # For ./check --browser. Nixpkgs has no Chromium for macOS,
              # where the checks use an installed Chrome instead.
              pkgs.chromium
            ];
          };
        });
    };
}
