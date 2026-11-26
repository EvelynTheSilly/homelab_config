{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_openwebui = {...}: {
    virtualisation.oci-containers.containers.openwebui = {
      image = "ghcr.io/open-webui/open-webui:main";
      ports = [
      ];
      volumes = [
        "/home/evelyn/open_web_ui:/app/backend/data"
      ];
      extraOptions = ["--network=caddy" "--add-host=host.docker.internal:host-gateway"];
      autoStart = true;
    };
  };
}
