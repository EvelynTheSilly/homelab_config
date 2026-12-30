{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_template = {...}: {
    virtualisation.oci-containers.containers.my-container = {
      image = "foo/bar:latest"; 
      ports = [
      ];
      environment = {
      };
      volumes = [
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
