{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_transmission = {...}: {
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
        "/home/evelyn/media/config/transmission:/config"
        "/home/evelyn/media:/data"
        "/home/evelyn/media/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
