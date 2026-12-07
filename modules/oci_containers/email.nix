{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_email = {...}: {
    virtualisation.oci-containers.containers.email = {
      image = "stalwartlabs/stalwart:v1"; 
      ports = [
        "25:25"
      ];
      environment = {
      };
      volumes = [
        "home/evelyn/email/config:/etc/stalwart"
        "home/evelyn/email/data:/var/lib/stalwart"
      ];
      extraOptions = ["--network=caddy" "--init"];
      autoStart = true;
    };
  };
}
