{
  pkgs,
  ...
}:

let
  lock = "${pkgs.swaylock}/bin/swaylock -f -c 000000";
  display = status: "${pkgs.sway}/bin/swaymsg 'output * power ${status}'";
in
{

  # don't allow usb devices to wake up the system
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{power/wakeup}="disabled"
  '';

  systemd.user.services.swayidle = {
    description = "swayidle (lock before sleep)";
    partOf = [ "sway-session.target" ];
    after = [ "sway-session.target" ];
    wantedBy = [ "sway-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = builtins.concatStringsSep " " [
        "${pkgs.swayidle}/bin/swayidle -w"
        "before-sleep '${lock}'"
        "lock '${lock}'"
        "unlock \"${display "on"}\""
      ];
      Restart = "on-failure";
      RestartSec = 1;
    };
  };
}
