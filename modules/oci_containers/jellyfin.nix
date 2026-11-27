{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_jellyfin = {...}: {
    virtualisation.oci-containers.containers.jellyfin = {
      image = "jellyfin/jellyfin";
      ports = [
      ];
      environment = {
      };
      volumes = [
        "/home/evelyn/media/config/jellyfin:/config"
        "/home/evelyn/jellyfin_cache:/cache"
        "/home/evelyn/media/library/movies:/media"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
