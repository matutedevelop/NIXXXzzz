{ pkgs, inputs, scripts, ... }:
with pkgs;
[

  # # Adds the 'hello' command to your environment. It prints a friendly
  # # "Hello, world!" when run.
  # pkgs.hello

  # # It is sometimes useful to fine-tune packages, for example, by applying
  # # overrides. You can do that directly here, just don't forget the
  # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
  # # fonts?
  #(pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" "JetBrainsMono" "IosevkaTerm" "Monoid"]; })
  # # You can also create simple shell scripts directly inside your
  # # configuration. For example, this adds a command 'my-hello' to your
  # # environment:
  # (pkgs.writeShellScriptBin "my-hello" ''
  #   echo "Hello, ${config.home.username}!"
  # '')


  #Dev
  home-manager
  pokemonsay
  pokemon-colorscripts-mac
  #n8n
  fzf
  bat
  wget
  ripgrep
  btop
  fd
  postman


  # gpu
  nvtopPackages.nvidia
  mesa-demos
  gpu-viewer
  wgpu-utils
  wgpu-native
  supergfxctl
  # bc
  nvidia-container-toolkit
  cudaPackages.cudnn
  devenv
  mlflow-server



  # Agents

  # opencode
  # codex
  # vllm
  inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi




  #containers
  docker

  #Cloud
  google-cloud-sdk-gce
  cloudflared

  # zen
  inputs.zen-browser.packages.${pkgs.system}.default
  chromium
  chromedriver
  playwright-driver



  # Hyperland requirements

  hyprshot
  hyprpaper
  hyprlock
  hypridle
  hyprpolkitagent
  hyprshade
  qt5.qtwayland
  qt6.qtwayland
  hyprpicker
  wayland
  libxkbcommon


  # Desktop
  waybar
  inputs.quickshell.packages.x86_64-linux.default
  swaynotificationcenter
  libnotify
  fastfetch
  nemo-with-extensions
  waypaper
  #cavalier
  vlc
  vesktop
  davinci-resolve
  libreoffice-fresh
  matugen

# quickshell rice dependencies
awww
  cava
  grim
  

  # Minecraft
  prismlauncher

  #lenovo-legion
  liquidctl
  coolercontrol.coolercontrol-gui


  # Databases
  #postgresql_18
  duckdb


  # Utilities

  imagemagick
  hyprpicker
  pavucontrol
  swayimg
  rofi
  rofi-power-menu
  rofi-bluetooth
  rofi-network-manager
  # tint
  pandoc
  wlrctl
  pulseaudioFull
  playerctl
  pamixer
  brightnessctl
  pdf2svg
  xclip
  #cliphist
  wl-clipboard
  jq
  #open-webui
  # gnuplot
  obs-studio
  scripts.rofiAudio
  scripts.setWallpaper
  scripts.hyproled
  scripts.hyproledo
  scripts.batteryNotify
  scripts.cavaWaybar
  scripts.mdToTypst
  scripts.tmuxTermToggle


  #Knowledge

  zathura
  sioyek
  obsidian
  typst
  anki-bin


  # Haskell
  haskell-ci
  fourmolu
  (ghc.withPackages
    (hsPkgs: with hsPkgs; [
      turtle # Faster startup time with all external shell commands
      shh # Piping operators and other goodies
      shh-extras # Try shh as an interactive shell
    ])
  )




  # python
  #uv
  maturin
  (python313.withPackages (ps: with ps; [

    # Jupyter
    pip

    qdrant-client
    jupyterlab
    xgboost
    openai
    ipywidgets
    ipycanvas
    marimo
    ruff

    nltk
    google-genai
    # ollama

    # azure-storage-blob

    fastparquet
    xlib
    #mpl-typst
    #typst
    #plotly
    pandas
    openpyxl
    #opencv4
    geopandas
    polars
    pyarrow
    #requests
    numpy
    scipy
    matplotlib
    seaborn
    altair
    vegafusion
    vl-convert-python
    #tkinter
    scikit-learn
    kneed
    umap-learn
    statsmodels
    patsy
    unidecode
    # torch
    #torchWithCuda
    #torch-bin
    yfinance
    jax
    cupy
    numba
    dask
    pydantic
    pywal
    graphviz
    optuna
    pympler

    nicegui
    rich
    selenium
    webdriver-manager

    pyspark
    duckdb
    huggingface-hub

    fastapi
    uvicorn

    prefect
    wandb
    # mlflow
    #bcrypt
    #pymc
    #arviz
    playwright

  ]))
  ty
  jetbrains.datagrip
  jetbrains.pycharm


  # Productivity
  gimp3
  #inkscape

  # C
  gcc
  zeromq

  # Rust
  rustc
  rustfmt
  cargo
  clippy

  # Matlab kindoff
  # octave

  # Go
  go
  gopls
  golangci-lint
  delve


  #JS
  nodejs_24
  bun

  # # R
  # (rstudioWrapper.override {
  #   packages = with rPackages; [
  #     tidyverse
  #     fpp3
  #     httr
  #     ggplot2
  #     knitr
  #     rmarkdown
  #     tidyverse
  #     fpp3
  #
  #     learnr
  #     nycflights13
  #
  #     #     here
  #     #     rmarkdown
  #     #
  #     #
  #     #     # agricolae
  #     #     # EnvStats
  #     #     # rmarkdown
  #     #     # fastDummies
  #     #     # knitr
  #     #     # yaml
  #     #     # htmltools
  #     #     # dplyr
  #     #     # ggplot2
  #     #     # languageserver
  #     #     # readxl
  #     #     # moments
  #     #     # BSDA
  #     #     # tidyr
  #   ];
  # })
  # (rWrapper.override {
  #   packages = with rPackages; [
  #     #
  #     tidyverse
  #     fpp3
  #     here
  #     rmarkdown
  #     #     fastDummies
  #     #     knitr
  #     #     yaml
  #     #     htmltools
  #     #     dplyr
  #     #     ggplot2
  #     #     languageserver
  #     #     readxl
  #     #     moments
  #     #     BSDA
  #     #
  #     #
  #   ];
  # })

  # positron-bin

]
