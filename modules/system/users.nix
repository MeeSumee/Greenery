{
  config,
  inputs,
  sources,
  lib,
  pkgs,
  users,
  ...
}: let
  inherit (lib) mkEnableOption mkMerge mkIf pipe flatten genAttrs mkForce;
in {
  imports = [inputs.hjem.nixosModules.default];

  # Options maker
  options.greenery.system = {
    sumee.enable = mkEnableOption "Enable the SUMEE user";
    nahida.enable = mkEnableOption "MY WIFE WANTS TO USE MY COMPUTER(s)";
  };

  config = mkMerge [
    # WHERE DOES THE STOMEE LIVE???
    (mkIf (config.greenery.system.sumee.enable && config.greenery.system.enable) {
      age.secrets.secret6 = {
        file = ../../secrets/secret6.age;
        owner = "sumee";
      };
      users.users = {
        sumee = {
          isNormalUser = true;
          description = "Sumee";
          extraGroups = ["networkmanager" "wheel" "fuse"];
          openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGg78BA24qgFIDr0+8xgx1TH5PSOQd8qrtCwlyGUvTi0 本当に愛してぇる"
            "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAfrdGkILvufDOJ6cAdawqxXo0n4wsrEI6QjKU+geSxi/BIL6aszcUyAg75cGVlveD+qLZsZ4+PLQEd+lS+7gPHVaSGN6ox6BJg17L0eHIrcmDTu30VwkoP4Cw7aCBLDIePDd1IxjzKUk9ryIGXLoMMGEFoP5WzH+9crSNF4jhdyscTKIm5LAGKzJRBipwy2KUdPd7W3sCJ8ibLt6QdLOyuJG1cFwfaqDcLa+RzVkanjP7WViq8SIpmq8Hig78ob8ox8lznigC9Kcao37dvTtgLd6Kh9RJzkLM8IbD+aQbH8XEW5Eb4JFZHH3MSTNVapIeSX7/rODHsCMt2+kAUgFz49BN4PRkO45U3m1qECciav/IwG9MniH2/w5jqIbi0cio4ig479pj8WLvODXDAMCga6S8FPPC9SwbIKsXZuG4gcmxxlI+Ft5rwCNe1K2ghFV0B6WjBhA1rfOdBnHbf2xuag9qUE2fYzWN+wrxrZRowT8TP+c8e73A6AlBvH4r794wYmQzhClkokIHpr3Y6W56JZWzAcCmERLn3AJaHwbqk1duIxW4NpJc/99H/zUFcJq0ZOP5ARy/tiHEuUmn0DxKzZG63ECOhQvz2ugN+uo6PizSam4uwbgfWchxxJye0KkuAJTQebYhHUpuolK7xgZj2xK3NfzISTAeKjpQ8HcBKh6CyU9sdmrdepjlYMWQHRbhbqUD0mOL3kbJwdw+xZjy4aWbEmxYRMHNHGFBywoBs7CuZzXefpBNre8/Fa7ordmLjJMF6S3d+vNrGnwjJrBTifqJFYqRLXOzHJG8h/7IbHKRptkQ7f3dlP8p7PlcPKfztFRSSasznVimcJuAY5SizlnDOGMFUsOvgQtkEK0dgkqfCLAMkkRnbW7V9veQrGLrl20wc5/3s++IerHTk6cl0M6e2/Uf0ojFNNC9xt010rHKBtZ8y4lamXgq5w7c9ZGB9bv0qjcWSqXxH03Ba7xLX+DALA9VKYRHe4UQdUh/a6h2DT4EoVUBSGYdgUAFn++SjrIZm7zS24LRKxeVtrGoX2HYdExEmWeguiJ55FReoKygg6DK9NosOPOJ/6Jc4U5EOUeKh7qKhk2t3mCRF/oSfGkXMPAF3OXU1EgG9LLRNpblyBaZWMCuCoyoMHjqxYHy9eDqdoSvZF7TyCr4TRRUw7SDy1oy2NuWWQWIV4TugUIf2+wkZqXYqhjS6x9MuWLRcbrJbS946dTclzX2uo/9qOzx8m/K+PtPI0iMwzoQVvndwbkXxZ3eGjph1lI98SHWYkjEEBwBb6y8rsmsSVVyPolQYKqJIkTD40S4p5vkeRgow8h/pNv9tdl6nzyqJXcUafimAaK97TwsaHUN2Mg37XKBXXzqI1stzV6TPUrxFWvNh5c1eJmaQc6k9U2VHLdrSOmZXITSrR8axzv9EV10+UewLBi1LPCL+b1FpMXbxXrrujpESK1DdVMPFQj+yWCrlrXp2pcJ/NaOC/8QcD9/x14MGMKjFaByw7IST9l08tgJF4Px3ZFvVDsRUDeGuRGpupUnnDYKYNo2bpQC+J6a80Afk+dDAdUtiKz5V1O1SrpsbR/PjPrPp3t6rlvYGfQOEMC1QBZ8ErpBHdgsbbL/ttBI8BD0kz8uDrrpGsUOTs+Cgy8QSQ/LJ3DP3ECshoRwisDzacb7fJmO6FW1UGdYeGeuKZ8GtjUvi9N2M8y+o4Qmuzu0qKhPkgPBbanS9azHJkkyg7lMblhpNCg9wh2nJwBQlEpxngTB04Z3plT+FHiHqXX9CbqxZE7OqqyhUCXZ 墨@蓝宝石"
            "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAPk05J7jhZkBW7FthZtgsRjHJcdYt9n9ENdTFcm8StXxu2v12hM2e4tpmKqXobENAMQD2n4YCJTZkTw6t4JYdBSKQ534D6D3qce+KOGpDYAhJMt5QElW1roaJ3WCn6QHh9mkHZE7cwGTCEvy1ayhaLRcCbcsJsBCfVZWqZCux6AX1FMqVp7VeXCOx9V+B48wfFJlv7fbL/kZi+Ac7EtK60XeZrP52nq7RMhqpZOjsY3EfKUtpN/pyn5mU5OY23/rnR5xwvis8haaxwYVIcFXUvCAsFJT0rzj6B3T5Cn5vnnPDL+8I58ox0hlXpLLxJEmesMPDqPe25Suca/xeAkIgLPfClQeQQsNcMtNgRXcoifb8VMLqhg5ACJAsMes8PEJgiUeSyVmwfKWf97J32VBdH+LURoMaRWIZTEPT3vABBFQBQ9rGlYK5e4esemnuFJgRZdN2IX+1Ci7oeR1qMl06blvlFJRaqaxuG+eGLFxHEB7Y4X2zaXNJPmTJgYOB3d/WQzgI+g16p9QXk+ByHpS0C1CRwbQnFlrysDhF8GiLhuov5hDOT7muYW2zvCPKhpLdQERgxmjfUs8LVBUrDSvrWGar2afW2Cuha8oDGBWPpVGJ2PlVy5P8HiRSWT+uoRvHeWc7vOdhFVVVBIsdXRUDuudD84vSYjx1n9uugtNoNbKR1vLz6bK9KG8KRAsaBhVFApAKWsU9XItsqXX7qpcrI0JMYJGjmVGuvuvPwAESshFHvOvqaIMZgidUvsZXcIlyAy0PvCiqdzzTEiKB97eABewxM/sVftVZMwTnOM5SEt8c2tH9kho+G+KEUOC9pNu804ElE6S60lZFNoBai9PcZqbVFuOI/4G+EUiW5iIID6gp8B+lqrSd6JcCnFBIEvKBQHWhb3oDYORnQ4xvBVC82OFIsa0l6xsnxmlQVGsvttxKtf5LQ14JUQ2YkLqJ1t6fx5ljx7OlgKiD1qYeJcqnu+aLXLD6m6IRV0nNllAM/CBJhxeZ+TPfJMbFePdi5O+7tse1MxGPClTxqdjfBk4r1kyK5sg5OeKy3esy55r9RBP1C4J9q6OPwTvVU4qcIpLmzoCSVt+Uzb/6WZxI0840S1U4RMdVdxV5BaQAYrDoTVzTSyLKKpA61F3QN7zy072V+hMzooAR8VS70oJfPp9mGgQWL/5OccB22LFh0A/9VkPKFSWJOqshlQR1+YiWdLVdjI6v5hD7L0zQx2j8dseAQt0qhZucwYOhWiS6uMn72CUEBXF1pE5KuB3f1nEk2e/ppv63YWSlD6b1UkVfIUVQT6uGZffxCtI/9WR3puFv/QgacTNktmsmrexE+/N5P2bgk/aou+hyXT02R3MK1fvBqfTRELt9A+bLXMtFgzgn87mPZOmsUr1Zzy3abUhek9aBl8V4dHhiMCbauhuItLND8KOJmYdlVz3E/98lemVrzR47qwSzDMbBFyKoSfsC2AN2Sp3p8urUy0xefypytniAlN63AOYDns8jSUYGH/xzeMf6kIaC4RcI3zpD6InjXQO7OrKl0Bzd4Grdx80XuBPicLrrKk3Gdbf6ooDKDERjMSltIWDxvM/eqi44Xi8Kl0Zc9X7nhkpClaCsykgKSKrauEVaBUNYQXQ92Q7I1plDrCWhQU0EKciCJcncvKRs/Hc9u51rsJ4AHnU593ZAoF1nqhO6r789JWz056mEPE9peCNjhOGQVPojDaQYMwojL+aFJF8iVEhrYek3aeK+1c0UEEuq6bTedCKS/kXfbpXYRYQoHtvlt99B/RfzHw0pJYz5 墨@石英"
          ];
          hashedPasswordFile = config.age.secrets.secret6.path;
        };
      };

      # Set face icon for sumee
      systemd.tmpfiles.rules = pipe users [
        (builtins.filter (user: config.hjem.users.${user}.files.".face.icon".source != null))
        (builtins.map (user: [
          "f+ /var/lib/AccountsService/users/${user}  0600 root root -  [User]\\nIcon=/var/lib/AccountsService/icons/${user}\\n"
          "L+ /var/lib/AccountsService/icons/${user}  -    -    -    -  ${config.hjem.users.${user}.files.".face.icon".source}"
        ]))
        flatten
      ];

      # hjem config for sumee
      hjem.users = genAttrs users (user: {
        enable = true;
        directory = config.users.users.${user}.home;
        clobberFiles = mkForce true;
        files = let
          # Make face.icon at /home/user/
          faceIcon = let
            pfp = pkgs.fetchurl {
              name = "monitoring-vivian.jpg";
              url = "https://cdn.donmai.us/original/22/3a/__vivian_banshee_zenless_zone_zero_and_1_more_drawn_by_pyogo__223ad637e74d7f5bd860e08e7ea435ad.png?download=1";
              hash = "sha256-oCx5xtlR4Kq4WGcdDHMbeMd7IiSA3RKsnh+cpD+4UY0=";
            };
          in
            # Crops the image using imagemagick
            pkgs.runCommandWith {
              name = "cropped-${pfp.name}";
              derivationArgs.nativeBuildInputs = [pkgs.imagemagick];
            } ''
              magick ${pfp} -crop 1000x1000+1340+280 - > $out
            '';
          # Enables transparent  btop by overwritting source
          btop-transparent = let
            from = [''theme[main_bg]="#191724"''];
            to = [''theme[main_bg]=""''];
          in
            builtins.replaceStrings from to (builtins.readFile (sources.rosebtop + "/rose-pine.theme"));
        in {
          ".face.icon".source = faceIcon;
          ".config/btop/btop.conf".source = ../../dots/btop/btop.conf;
          ".config/btop/themes/rose-pine.theme".text = btop-transparent;
        };
      });
    })

    # SHE'S MAKING A SUPERCOMPUTER IN MINECRAFT AGAIN????
    (mkIf (config.greenery.system.nahida.enable && config.greenery.system.enable) {
      users.users = {
        nahida = {
          isNormalUser = true;
          description = "Nahida";
          extraGroups = ["networkmanager" "wheel"];
        };
      };
    })
  ];
}
