{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.homelabDisko = {...}: {
    disko.devices = {
      disk = {
        nvme0n1 = {
          type = "disk";
          device = "/dev/disk/by-id/nvme-SAMSUNG_MZVLQ512HALU-000H1_S4UHNF1N903238";
          # Adopt the existing partition table; never wipe it in the destroy stage.
          destroy = false;

          content = {
            type = "gpt";
            partitions = {
              ESP = {
                label = "EFI";
                priority = 1;
                size = "512M";
                type = "EF00";
                uuid = "99ea0892-f08a-4a95-a57b-6d98e499decd";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = ["fmask=0077" "dmask=0077"];
                };
              };

              swap = {
                label = "swap";
                priority = 2;
                size = "9012M";
                uuid = "f98909d7-3960-4044-af4c-d196adeb6a5c";
                content = {
                  type = "swap";
                };
              };

              root = {
                label = "root";
                priority = 3;
                size = "100%";
                uuid = "4780b8ed-7b80-4031-87c3-99795f5dd2a1";
                content = {
                  type = "filesystem";
                  format = "ext4";
                  mountpoint = "/";
                };
              };
            };
          };
        };

        bulk = {
          type = "disk";
          # Stable WWN path; survives USB port changes.
          device = "/dev/disk/by-id/wwn-0x5000c500c94d01b0";
          destroy = false;

          content = {
            type = "btrfs";
            extraArgs = ["-f" "-L" "bulk"];
            mountpoint = "/mnt/bulk";
            # External USB disk: do not block boot if it is unplugged.
            mountOptions = ["nofail" "x-systemd.device-timeout=10s"];
          };
        };
      };
    };
  };
}
