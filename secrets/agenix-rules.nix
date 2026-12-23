let
  sumee = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHG2SPbpKOYi1kLAIOZGz4Tb2F2okroCt3J2Wq5XrMys sumee@greenery"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFDui74G6stbKJoPcTyWe8NAexbk2TuxghA2zdf7Owma sumee@kaolin"
  ];

  nahida = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINiA3lkgGECrzk08GOhUlSIx5+jQ6WvuERK3nAz617M7"];
  soft = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKBLVW9nABsXKAakbIgzJdRWImREgUyxJ/8yOKpzbE9S"];

  cute = nahida ++ soft;
  # Principle of least privilege, other than Nahida <3
in {
  "secret1.age".publicKeys = nahida;
  "secret2.age".publicKeys = nahida;
  "secret3.age".publicKeys = nahida;
  "secret4.age".publicKeys = nahida;
  "secret5.age".publicKeys = cute;
  "secret6.age".publicKeys = sumee ++ nahida;
  "secret7.age".publicKeys = nahida;
  "secret8.age".publicKeys = nahida;
}
