{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.homelab = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.homelabConfiguration
      self.nixosModules.homelabDisko
      self.nixosModules.homelabBulkMount
      self.nixosModules.user
      self.nixosModules.Certs
      self.nixosModules.containers
      self.nixosModules.ddClinet
      self.nixosModules.locale
      self.nixosModules.networking
      self.nixosModules.sshd
      self.nixosModules.sops
      self.nixosModules.btrfs

      self.nixosModules.container_pihole
      self.nixosModules.container_caddy
      self.nixosModules.container_llama
      self.nixosModules.container_openwebui

      # downloading 
      self.nixosModules.container_shelfarr
      self.nixosModules.container_radarr
      self.nixosModules.container_sonarr
      self.nixosModules.container_prowlarr
      self.nixosModules.container_transmission

      # consuming
      self.nixosModules.container_jellyfin
      self.nixosModules.container_audiobookshelf

      self.nixosModules.container_kuma

      #self.nixosModules.container_dev_container
      #self.nixosModules.container_registry
      #self.nixosModules.container_personal_homepage

      inputs.sops-nix.nixosModules.sops
      inputs.disko.nixosModules.disko
    ];
  };
}
