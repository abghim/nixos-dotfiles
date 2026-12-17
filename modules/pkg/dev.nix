{pkgs, ...}: with pkgs; [
	tree-sitter
	nil lua-language-server qt6.qtdeclarative
	nixpkgs-fmt
	nodejs
	gcc
	caddy
	rustup
	uv
	bun
	process-compose
	docker docker-compose
	zip unzip
	wine64
	lua
]
