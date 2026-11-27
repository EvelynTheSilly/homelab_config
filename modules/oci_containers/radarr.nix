{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_radarr = {...}: {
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
        "/home/evelyn/media/config/radarr:/config"
        "/home/evelyn/media/:/data"
        "/home/evelyn/media/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
