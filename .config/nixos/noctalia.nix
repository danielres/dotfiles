{ pkgs, inputs, ... }:
{
  # install package
  environment.systemPackages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default

    # New v5
    inputs.noctaliaV5.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
