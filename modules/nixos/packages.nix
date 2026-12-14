{nixpkgs, pkgs, ...}: {
  programs.firefox.enable = true;
  # workaround to fix fount issue in firefox and thunderbird
  environment.sessionVariables.XDG_DATA_DIRS = [
		"${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
		"${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
	];


  # For Zotero
  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];

  environment.systemPackages = with pkgs; [
    brightnessctl
    psi-notify
    poweralertd
    playerctl
    psmisc
    grim
    slurp
    imagemagick
    swappy
    ffmpeg_6-full
    wl-screenrec
    wl-clipboard
    wl-clip-persist
    cliphist
    xdg-utils
    wtype
    wlrctl
    waybar
    rofi
    dunst
    wlogout
    git
    micro
    steam-run
    zellij
    ripgrep
    jq
    cmatrix
    networkmanagerapplet
    wev
    btop
    vim
    unzip
    unstable.signal-desktop
    unstable.karere
    telegram-desktop
    lsd
    wireshark
    krita
    zoom-us
    nodejs
    inkscape
    nwg-look
    obs-studio
    libreoffice
    drawio
    onlyoffice-desktopeditors
    unstable.discord
    vlc
    sops
    age
    gcc
    jdk21
    maven
    vscode
    unstable.proton-vpn
    gnumake
    sqlite
    go
    cockatrice
    teams-for-linux
    prismlauncher
    ansible
    terraform
    atop
    zotero
    gdu
    graphviz
    solc
    gopls
    flamegraph
    melonds
    perf
    claude-code
    unstable.mistral-vibe
  ];
}
