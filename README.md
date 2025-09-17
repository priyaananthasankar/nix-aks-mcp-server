# AKS MCP Server Nix Package

A Nix package for the Azure Kubernetes Service Model Context Protocol server.

## Installation
```bash
# Using nix-env
nix-env -f https://github.com/priyaananthasankar/nix-aks-mcp-server/archive/main.tar.gz -iA aks-mcp-server

# Using nix-shell
nix-shell -p 'with import <nixpkgs> {}; callPackage (fetchFromGitHub {
  owner = "priyaananthasankar";
  repo = "nix-aks-mcp-server";
  rev = "main";
  sha256 = "0000000000000000000000000000000000000000000000000000";
}) {}'

# Using flakes
nix run github:priyaananthasankar/nix-aks-mcp-server
