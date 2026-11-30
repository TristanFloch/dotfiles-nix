{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  imports = [
    ../common/global

    ../common/users/tristan

    ../../nixos/common/optional/fish.nix

    ../common/optional/macos.nix
    ../common/optional/homebrew.nix
    ../common/optional/rex.nix
  ];

  system = {
    # Set Git commit hash for darwin-version.
    configurationRevision = self.rev or self.dirtyRev or null;

    # Used for backwards compatibility, please read the changelog before changing.
    # $ darwin-rebuild changelog
    stateVersion = 5;

    primaryUser = "tristan.floch";
  };

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  networking.hostName = "PAR-M4P-TFloch"; # set by my company

  security.pam.services.sudo_local.touchIdAuth = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  homebrew = {
    brews = [ ];
    casks = [
      "1password"
      "1password-cli"
      "alt-tab"
      "ghostty"
      "tuna"
    ];
  };

  system.defaults.WindowManager.GloballyEnabled = true; # MacOS Stage Manager

  users.users.tristan = {
    name = config.system.primaryUser;
    home = "/Users/${config.users.users.tristan.name}";
  };

  environment = {
    variables = { };
    systemPath = [ ];
  };
}
