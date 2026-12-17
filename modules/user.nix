{ config, pkgs, ...}: {

	users.users.aiden = {
		isNormalUser = true;
		extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
		shell = pkgs.fish;
	};

}
