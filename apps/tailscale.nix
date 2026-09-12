{ pkgs, inputs, ... }:
{
	services.tailscale.enable = true;
	#services.tailscale.authKeyFile ="./keys/tailscale_key";
	services.tailscale.authKeyFile = "/home/Sisyphus/.dotfiles/tailscale-key";
}
