switch:
    nix build .#darwinConfigurations.default.system
    sudo ./result/activate
