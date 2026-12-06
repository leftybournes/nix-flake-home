{
  config,
  pkgs,
  lib,
  inputs,
  user,
  username,
  ...
}:
{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;
  };

  environment = {
    systemPackages = with pkgs; [
      pi-coding-agent
    ];
  };
}
