{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_radarr = {...}: {
    homelab.ociContainers.requireBulkMount = ["radarr"];
    virtualisation.oci-containers.containers.radarr = {
      image = "lscr.io/linuxserver/radarr:latest";
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
        PUID = "1000";
        PGID = "100";
      };
      volumes = [
        "/home/evelyn/container_configs/radarr:/config"
        "/mnt/bulk/media/:/data"
        "/mnt/bulk/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
