{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_jellyfin = {...}: {
    homelab.ociContainers.requireBulkMount = ["jellyfin"];
    virtualisation.oci-containers.containers.jellyfin = {
      image = "jellyfin/jellyfin";
      ports = [
      ];
      environment = {
      };
      volumes = [
        "/home/evelyn/container_configs/jellyfin:/config"
        "/home/evelyn/jellyfin_cache:/cache"
        "/mnt/bulk/media/library:/media"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
