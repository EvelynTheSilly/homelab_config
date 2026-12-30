{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_audiobookshelf = {...}: {
    virtualisation.oci-containers.containers.audiobookshelf = {
      image = "ghcr.io/advplyr/audiobookshelf:latest"; 
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
      };
      volumes = [
        "/mnt/bulk/media/config/audiobookshelf/metadata:/metadata"
        "/mnt/bulk/media/config/audiobookshelf/config:/config"

        "/mnt/bulk/media/library/audio_books:/audiobooks"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
