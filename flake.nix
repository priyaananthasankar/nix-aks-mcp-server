{
  description = "AKS MCP Server - Model Context Protocol server for Azure Kubernetes Service";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        aks-mcp-server = pkgs.callPackage ./default.nix { };
      in
      {
        packages = {
          default = aks-mcp-server;
          aks-mcp-server = aks-mcp-server;
        };

        apps.default = {
          type = "app";
          program = "${aks-mcp-server}/bin/aks-mcp-server";
        };
      });
}
