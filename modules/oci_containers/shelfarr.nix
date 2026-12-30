{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_shelfarr = {...}: {
    homelab.ociContainers.requireBulkMount = ["shelfarr"];
    virtualisation.oci-containers.containers.shelfarr = {
      image = "ghcr.io/pedro-revez-silva/shelfarr:latest"; 
      ports = [
      ];
      environment = {
       SOLID_QUEUE_IN_PUMA="1";
       PUID="1000";
       PGID="1000";
       TZ= "Europe/London";
      };
      volumes = [
        "/mnt/bulk/media/config/shelfarr:/rails/storage"
        "/mnt/bulk/media/library/audio_books:/audiobooks"
        "/mnt/bulk/media/library/ebooks:/ebooks"
        "/mnt/bulk/torrents:/downloads"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
