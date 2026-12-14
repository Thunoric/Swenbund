# Swenbund
Nix-OS TV Box

Hello! I set this config up to create a Linux based TV Box using NixOS.

Once you flash your box with a base install of NixOS, copy the configuration.nix, flake.lock and flake.nix files over to /etc/nixos/
You will require sudo or root privileges for that.
The first switch command will be a full
sudo nixos-rebuild switch --flake /etc/nixos#tvbox
After that you will only require 
sudo nixos-rebuild switch

The user it will create will be tvbox. It's base password is changeme. To change that password su to root and do passwd tvbox. IT IS HIGHLY RECOMMENDED YOU CHANGE THAT PASSWORD.
If you decide to change the username, you'd do that at the top of the configuration.nix file. Just change "tvbox". Ensure to only change the password after you change the username or the change will not carry over.

Several base applications are already installed to get you started. VacuumTube for an ad-less YT experience, Zen for a browser and Bazaar for a flatpak store to grab any addition applications.
I also included Input Remapper if you have a remote that you wish to remap any controls on.

To remove any previous Nix config generations after you finish setting up your box, run -
sudo nix-collect-garbage -d
