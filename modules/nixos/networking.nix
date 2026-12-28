{ self, inputs, ... }:
{
  flake.nixosModules.networking =
    { pkgs, ... }:
    {
      services.tailscale.enable = true;

      networking = {
        networkmanager = {
          enable = true;
          dispatcherScripts = [
            {
              type = "basic";
              source = pkgs.writeShellScript "protonvpn-mtu" ''
                if [[ "$2" == "up" ]] && [[ "$1" == "proton0" ]]; then
                  ${pkgs.iproute2}/bin/ip link set dev "$1" mtu 1350
                fi
              '';
            }
          ];
        };
        firewall = {
          checkReversePath = "loose";
          trustedInterfaces = [ "tailscale0" ];
          allowedTCPPorts = [
            3000
            11434
            27036
            27037
          ];
          allowedUDPPorts = [
            27031
            27036
          ];
        };
      };
    };
}
