{
  pkgs,
  inputs,
}:
inputs.wrapper-modules.lib.wrapPackage [
  { inherit pkgs; }
  {
    package = pkgs.mitos.override {
      grammarsOverlay = pkgs.lib.composeExtensions pkgs.mitos.defaultGrammarsOverlay (
        final: prev: {
          tree-sitter-svelte = prev.tree-sitter-svelte.overrideAttrs (old: {
            env = old.env // {
              CFLAGS = "${old.env.CFLAGS} -fno-strict-aliasing";
            };
          });
        }
      );
    };
    env.MITOS_CONFIG_DIR = ./config;
  }
]
