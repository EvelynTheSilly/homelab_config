{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_prowlarr = {...}: {
    homelab.ociContainers.requireBulkMount = ["prowlarr"];
    virtualisation.oci-containers.containers.prowlarr = {
      image = "lscr.io/linuxserver/prowlarr:latest";
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
        PUID = "1000";
        PGID = "100";
      };
      volumes = [
        "/home/evelyn/container_configs/prowlarr:/config"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
