{ config, pkgs, ... }: {

	hardware.graphics.enable = true;
	hardware.nvidia = {
		modesetting.enable = true;
		open = true;
		nvidiaSettings = true;
		package = config.boot.kernelPackages.nvidiaPackages.stable;
	};

	hardware.bluetooth = {
		enable = true;
		powerOnBoot = true;
		settings = {
			General = {
				Experimental = true;
				FastConnectable = true;
			};
			Policy = {
				AutoEnable = true;
			};
		};
	};

	i18n.inputMethod = {
		enable = true;
		type = "fcitx5";

		fcitx5 = {
			waylandFrontend = true;
			addons = with pkgs; [ fcitx5-hangul fcitx5-gtk ];
		};
	};

}
