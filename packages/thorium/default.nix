{ pkgs }:

let
  mkThorium = { pname, version, url, variant, hash }:
    let
      src = pkgs.fetchurl { inherit url hash; };
      appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      extraInstallCommands = ''
        install -m 444 -D ${appimageContents}/thorium-browser.desktop $out/share/applications/thorium-browser.desktop
        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/thorium-browser.png $out/share/icons/hicolor/512x512/apps/thorium-browser.png
        substituteInPlace $out/share/applications/thorium-browser.desktop \
          --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
      '';

      meta = with pkgs.lib; {
        description = "Thorium Browser (${variant}) - A fast and secure web browser";
        homepage = "https://thorium.rocks";
        license = licenses.bsd3;
        maintainers = with maintainers; [ Rishabh5321 ];
        platforms = [ "x86_64-linux" ];
        mainProgram = "thorium";
      };
    };
in
{
  thorium-avx = mkThorium {
    pname = "thorium";
    version = "159.0.8154.74";
    variant = "AVX";
    url = "https://github.com/gz83/thorium/releases/download/M159.0.8154.74/Thorium_Browser_159.0.8154.74_AVX.AppImage";
    hash = "sha256-2uyPBT8R2oyyw1f3uLuG7Qzopz/aDYO6Szyaihhdddo="; # Replace with the actual hash
  };
  thorium-avx2 = mkThorium {
    pname = "thorium";
    version = "M159.0.8154.74";
    variant = "AVX2";
    url = "https://github.com/gz83/thorium/releases/download/M159.0.8154.74/Thorium_Browser_159.0.8154.74_AVX2.AppImage";
    hash = "sha256-yDivm1UnrLLbK0gqgUWEEXybErGXssvPagrDszyyIYI=";
  };
  thorium-sse3 = mkThorium {
    pname = "thorium";
    version = "159.0.8154.74";
    variant = "SSE3";
    url = "https://github.com/gz83/thorium/releases/download/M159.0.8154.74/Thorium_Browser_159.0.8154.74_SSE3.AppImage";
    hash = "sha256-YYprTO/YBAZZHNd641tmAnWrSNpQvhMCDDeUzzejF0I=";
  };
  thorium-sse4 = mkThorium {
    pname = "thorium";
    version = "159.0.8154.74";
    variant = "SSE4";
    url = "https://github.com/gz83/thorium/releases/download/M159.0.8154.74/Thorium_Browser_159.0.8154.74_SSE4.AppImage";
    hash = "sha256-FY1swE/6iDbTe4AXEvOM4U8hMdVano+DQTdypfD6uOc=";
  };
}
