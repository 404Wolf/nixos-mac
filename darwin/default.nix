{
  imports = [
    ./apple.nix
    ./karabiner.nix
    ./skhd.nix
  ];

  system.primaryUser = "wolfmermelstein";
  system.checks.verifyNixPath = false;

  users.users.wolfmermelstein = {
    name = "wolfmermelstein";
    home = "/Users/wolfmermelstein";
  };

  ids.gids.nixbld = 350;

  system.stateVersion = 4;
  services.tailscale.enable = true;
  services.openssh.enable = true;

  security.pam.services.sudo_local.touchIdAuth = true;

  # Remote builder
  nix.distributedBuilds = true;
  nix.buildMachines = [
    {
      hostName = "100.84.143.36";
      systems = ["x86_64-linux" "aarch64-linux"];
      maxJobs = 4;
      speedFactor = 2;
      supportedFeatures = ["nixos-test" "benchmark" "big-parallel" "kvm"];
      sshUser = "root";
      sshKey = "/Users/wolfmermelstein/.ssh/id_rsa";
    }
  ];
  nix.settings.builders-use-substitutes = true;
}
