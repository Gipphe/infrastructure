{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flaketilities.url = "github:Gipphe/flaketilities";
    flaketilities.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs =
    { nixpkgs, flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = nixpkgs.lib.systems.flakeExposed;
      perSystem =
        {
          lib,
          pkgs,
          system,
          ...
        }:
        {
          apps.import-repo = {
            type = "app";
            program = lib.getExe (
              inputs.flaketilities.lib.${system}.writeNushellApplication {
                name = "import-repo";
                runtimeInputs = [ pkgs.opentofu ];
                text = /* nu */ ''
                  def main [repo_name: string]: nothing -> nothing {
                    try {tofu import $"module.($repo_name).github_repository.this" $repo_name}
                    try {tofu import $"module.($repo_name).github_branch.default" $"($repo_name):main"}
                    try {tofu import $"module.($repo_name).github_branch_default.this" $repo_name}
                    try {tofu import $"module.($repo_name).github_repository_dependabot_security_updates.this" $repo_name}
                    try {tofu import $"module.($repo_name).github_repository_vulnerability_alerts.this" $repo_name}
                  }
                '';
              }
            );
          };
          devShells.default = pkgs.mkShell {
            packages = builtins.attrValues {
              inherit (pkgs)
                nixfmt
                opentofu
                ;
            };
          };
        };
    };
}
