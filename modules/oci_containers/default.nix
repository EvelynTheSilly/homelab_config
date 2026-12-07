{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.containers = {lib, ...}: {
    options.homelab.ociContainers.requireBulkMount = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Names of OCI containers that require /mnt/bulk to be mounted.";
    };

    config = {
      virtualisation.docker.enable = true;
      virtualisation.oci-containers.backend = "docker";
    };
  };
}
