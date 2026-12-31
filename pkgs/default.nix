{
  pkgs,
  lib,
  ...
}:
lib.fix (self: let
  inherit (pkgs) callPackage;
  # NOTE TO SELF
  # If you're unsure what the new revision format is, just type main or random characters
  # and the caddy build will tell you the correct revision
  revision = "v0.0.0-20261209051128-6aee672bb174";
in {
  stmc-cursor = callPackage ./stmc.nix {};
  davinci = callPackage ./davinci.nix {};
  frigate-yolo-model = callPackage ./frigate-yolo-model.nix {};
  dickord = pkgs.equibop.override {
    withTTS = false;
    withMiddleClickScroll = true;
  };
  caddyscale = pkgs.caddy.withPlugins {
    plugins = [
      "github.com/tailscale/caddy-tailscale@${revision}"
      # "github.com/caddy-dns/cloudflare@v0.2.4"
    ];
    hash = "sha256-6v+y5qHPl2NYQlY+EIc9oiqhO3LujrQXXfMWjQT8GOk=";
  };
})
