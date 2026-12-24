# Sardry（Matrix クライアント）の nightly ビルド。正式リリースはまだない
# 更新は ./update.sh（nightly は push のたびに差し替わり、古い .deb は消える）
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  dpkg,
  makeWrapper,
  wrapGAppsHook3,
  alsa-lib,
  at-spi2-core,
  cairo,
  fontconfig,
  gdk-pixbuf,
  glib,
  gtk3,
  harfbuzz,
  libdrm,
  libepoxy,
  libgbm,
  libglvnd,
  libpulseaudio,
  libsecret,
  libx11,
  libxcomposite,
  libxdamage,
  libxext,
  libxfixes,
  libxi,
  libxrandr,
  pango,
  pipewire,
  wayland,
  xdg-user-dirs,
  zlib,
}:

let
  source = lib.importJSON ./source.json;
in
stdenv.mkDerivation {
  pname = "sardry-nightly";
  inherit (source) version;

  src = fetchurl {
    name = "sardry-nightly.deb";
    url = "https://github.com/sardry-dev/sardry/releases/download/nightly/sardry-nightly_${
      lib.replaceStrings [ "+" ] [ "%2B" ] source.version
    }-1_amd64.deb";
    inherit (source) hash;
  };

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    makeWrapper
    wrapGAppsHook3
  ];

  buildInputs = [
    at-spi2-core
    cairo
    fontconfig
    gdk-pixbuf
    glib
    gtk3
    harfbuzz
    libdrm
    libepoxy
    libgbm
    libpulseaudio
    libsecret
    libx11
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxi
    libxrandr
    pango
    stdenv.cc.cc.lib
    wayland
    zlib
  ];

  # dlopen されるもの。全 ELF の RUNPATH に足す
  # 同梱 lib/ も必要（autoPatchelf が $ORIGIN を消すため、vodozemac や sqlite3 が見つからなくなる）
  appendRunpaths = [
    "${placeholder "out"}/lib/sardry-nightly/lib"
    (lib.makeLibraryPath [
      alsa-lib
      libglvnd
      libpulseaudio
      pipewire
    ])
  ];

  dontWrapGApps = true;
  dontStrip = true; # libapp.so（Dart AOT）を壊さない

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib $out/share
    cp -r usr/lib/sardry-nightly $out/lib/
    cp -r usr/share/applications usr/share/icons $out/share/
    substituteInPlace $out/share/applications/*.desktop \
      --replace-fail /usr/bin/sardry-nightly sardry-nightly

    # 配布元から消えても、インストール中は .deb が GC されず再ビルドできるようにする
    mkdir -p $out/nix-support
    echo $src > $out/nix-support/source

    runHook postInstall
  '';

  preFixup = ''
    makeWrapper $out/lib/sardry-nightly/sardry $out/bin/sardry-nightly \
      "''${gappsWrapperArgs[@]}" \
      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
  '';

  meta = {
    description = "Matrix client with chat and persistent voice channels (nightly)";
    homepage = "https://github.com/sardry-dev/sardry";
    license = lib.licenses.agpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "sardry-nightly";
  };
}
