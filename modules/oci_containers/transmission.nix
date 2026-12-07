{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_transmission = {...}: {
    homelab.ociContainers.requireBulkMount = ["transmission"];
    virtualisation.oci-containers.containers.transmission = {
      image = "lscr.io/linuxserver/transmission:latest";
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
        PUID = "1000";
        PGID = "100";
        USER = "eve";
        PASS = "i_am_a_dog";
      };
      volumes = [
        "/home/evelyn/container_configs/transmission:/config"
        "/mnt/bulk/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
