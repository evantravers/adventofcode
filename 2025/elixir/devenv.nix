{ pkgs, inputs, ... }:

{
  # https://devenv.sh/basics/
  env.GREET = "";

  # https://devenv.sh/packages/
  packages = [
    pkgs.git
    inputs.expert.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # https://devenv.sh/scripts/
  enterShell = ''
  '';

  # https://devenv.sh/languages/
  languages.elixir.enable = true;
}
