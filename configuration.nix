# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

let
	tvUser = "tvbox"; # Change "tvbox" to what you wish the user to be
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "tvbox"; # Define your hostname. Set to tvbox as default to allow for simplicity with rebuilding with the flake.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Chicago";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${tvUser} = {
    isNormalUser = true;
    description = "TVBox";
    extraGroups = [ "networkmanager" "wheel" ];
    initialPassword = "changeme";
    packages = with pkgs; [];
  };

  #Flakes Addition
	nix.settings.experimental-features = [ "nix-command" "flakes" ];


  #Plasma Bigscreen Setup Code
	services.desktopManager.plasma6.enable = true;
 	environment.systemPackages = [ pkgs.kdePackages.plasma-bigscreen ];
	programs.kdeconnect.enable = true;

  #Greetd setup for autologin

	services.greetd = {
  	enable = true;
  	settings = {
    	 initial_session = {
      	  user = tvUser;
      	  command = "dbus-run-session ${pkgs.kdePackages.plasma-bigscreen}/bin/plasma-bigscreen-wayland";
    	};
    	default_session = {
     	   user = "greeter";
  	   command = "${config.services.greetd.package}/bin/agreety --cmd 'dbus-run-session plasma-bigscreen-wayland'";
    };
  };
};



  #Flatpak Applications Setup Code
        services.flatpak.enable = true;
        services.flatpak.packages = [ 
	 "io.github.kolunmi.Bazaar"
	 "app.zen_browser.zen"
	 "rocks.shy.VacuumTube"
	];
             

  services.input-remapper.enable = true; #Adds input remapper app for custom remotes
  services.input-remapper.enableUdevRules = true; #Enables mappings to be applied automatically when a device is plugged in.

  #Hardware Video Decoding
  hardware.graphics.enable = true;
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver   # newer Intel
    intel-vaapi-driver   # older Intel
    # AMD is covered by Mesa automatically
    # If using Nvidia or ARM architecture, manually add or change these.
  ];


  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}
