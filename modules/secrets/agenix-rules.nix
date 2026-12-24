let
  nixbox = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIORoRhSUcWKsqj/5H6hRU+ycPHj9bLRmSq9b3AmTqzhL";
  nixtop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINY/ygow2tk6wfhIVvxV02lk07ZTYdTYg0Tku3QV8o7P";
  vps = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFifvoNRs1EOFZ1CfKS8VjrcI9sZn3pen8jWxmCOb5EC";
  users = [
    nixbox
    nixtop
  ];
in
{
  "nixtop-wireguard.age".publicKeys = [
    nixtop
  ];
  "nixbox-wireguard.age".publicKeys = [
    nixbox
  ];
  "samba-creds.age".publicKeys = users;

  "postgres-creds.age".publicKeys = [
    nixbox
    nixtop
    vps
  ];

  "cert-creds.age".publicKeys = [
    nixbox
    vps
  ];

  "seed-client.age".publicKeys = [
    nixbox
    vps
  ];

  "cert-ms.age".publicKeys = [
    nixbox
    vps
  ];

  "cert-enc.age".publicKeys = [
    nixbox
    vps
  ];

  "cert-enc-creds.age".publicKeys = [
    nixbox
    vps
  ];
}
