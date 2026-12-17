{pkgs, inputs, ...}: with pkgs; [
	alacritty
	thunderbird
	opencode
	slack
	(inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default)
]
