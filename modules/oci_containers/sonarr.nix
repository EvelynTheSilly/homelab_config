{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_sonarr = {...}: {
    homelab.ociContainers.requireBulkMount = ["sonarr"];
    virtualisation.oci-containers.containers.sonarr = {
      image = "lscr.io/linuxserver/sonarr:latest";
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
        PUID = "1000";
        PGID = "100";
      };
      volumes = [
        "/home/evelyn/container_configs/sonarr:/config"
        "/mnt/bulk/media/:/data"
        "/mnt/bulk/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
