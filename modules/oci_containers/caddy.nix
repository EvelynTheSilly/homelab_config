{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.container_caddy = {pkgs, ...}: let
    Caddyfile = pkgs.writeTextFile {
      name = "Caddyfile";
      text = ''
        #eve.software {
        #  reverse_proxy homepage:8000
        #}

        #dev.eve.software {
        #  reverse_proxy dev:8000
        #}

        transmission.eve.software {
          reverse_proxy transmission:9091
        }

        jellyfin.eve.software {
          reverse_proxy jellyfin:8096
        }

        radarr.eve.software {
          basic_auth {
            eve $2a$12$cPqMIXIeSUv/LuhxPPyG.eSdZUBqn2tbNkGMbO0JD5TeI9B0roYIq
          }
          reverse_proxy radarr:7878
        }

        sonarr.eve.software {
          basic_auth {
            eve $2a$12$cPqMIXIeSUv/LuhxPPyG.eSdZUBqn2tbNkGMbO0JD5TeI9B0roYIq
          }
          reverse_proxy sonarr:8989
        }

        prowlarr.eve.software {
          basic_auth {
            eve $2a$12$cPqMIXIeSUv/LuhxPPyG.eSdZUBqn2tbNkGMbO0JD5TeI9B0roYIq
          }
          reverse_proxy prowlarr:9696
        }

        pihole.eve.software {
          basic_auth {
            eve $2a$12$cPqMIXIeSUv/LuhxPPyG.eSdZUBqn2tbNkGMbO0JD5TeI9B0roYIq
          }
          reverse_proxy pihole:80
        }

        owui.eve.software {
          reverse_proxy openwebui:8080
        }

        status.eve.software {
          reverse_proxy uptime_kuma:3001
        }
      '';
    };
  in {
    virtualisation.oci-containers.containers.caddy = {
      image = "caddy:latest";
      ports = [
        "80:80"
        "443:443"
        "443:443/udp"
      ];
      environment = {
      };
      volumes = [
        "${Caddyfile}:/etc/caddy/Caddyfile"
        "/home/evelyn/caddy/data:/data"
      ];
      extraOptions = ["--network=caddy"];
      autoStart = true;
    };
  };
}
