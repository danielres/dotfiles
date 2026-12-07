{ pkgs, inputs, ... }:
{
  # install package
  environment.systemPackages = with pkgs; [
    inputs.noctaliaV5.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
