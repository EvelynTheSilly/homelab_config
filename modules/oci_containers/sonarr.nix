{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_sonarr = {...}: {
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
        "/home/evelyn/media/config/sonarr:/config"
        "/home/evelyn/media/:/data"
        "/home/evelyn/media/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
