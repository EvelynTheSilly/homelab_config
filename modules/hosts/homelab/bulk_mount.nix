{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.homelabBulkMount = {
    config,
    lib,
    pkgs,
    ...
  }: let
    backend = config.virtualisation.oci-containers.backend;
    names = lib.unique config.homelab.ociContainers.requireBulkMount;
    unitNames = map (n: "${backend}-${n}") names; # docker-radarr
    units = map (n: "${n}.service") unitNames; # docker-radarr.service
    systemctl = "${config.systemd.package}/bin/systemctl";
  in {
    # Mount requirement, applied to whatever the container files declared.
    systemd.services =
      (lib.genAttrs unitNames (name: {
        unitConfig = {
          RequiresMountsFor = "/mnt/bulk";
          BindsTo = "mnt-bulk.mount";
        };
      }))
      // {
        # On hotplug: mount the disk, then start every declared dependent.
        bulk-hotplug = {
          description = "Mount bulk disk and start dependent containers";
          requires = ["mnt-bulk.mount"];
          after = ["mnt-bulk.mount"];
          wants = units;
          serviceConfig = {
            Type = "oneshot";
            ExecStart = "${pkgs.coreutils}/bin/true";
          };
        };

        # On unplug: best-effort stop + lazy detach.
        bulk-unplug = {
          description = "Stop bulk-dependent containers and lazily unmount bulk disk";
          serviceConfig = {
            Type = "oneshot";
            ExecStart = [
              "${systemctl} --no-block stop ${lib.concatStringsSep " " units}"
              "-${pkgs.util-linux}/bin/umount -l /mnt/bulk"
            ];
          };
        };
      };

    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_WWN}=="0x5000c500c94d01b0", TAG+="systemd", ENV{SYSTEMD_WANTS}+="bulk-hotplug.service"
      ACTION=="remove", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_WWN}=="0x5000c500c94d01b0", TAG+="systemd", ENV{SYSTEMD_WANTS}+="bulk-unplug.service"
    '';
  };
}
