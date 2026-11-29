{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_kuma = {...}: {
    virtualisation.oci-containers.containers.uptime_kuma = {
      image = "louislam/uptime-kuma:2";
      ports = [
      ];
      environment = {
        TZ = "Europe/london";
        PUID = "1000";
        PGID = "100";
      };
      volumes = [
        "/home/evelyn/uptime_kuma:/app/data"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
