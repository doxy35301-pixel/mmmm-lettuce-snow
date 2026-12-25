{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    # Core Base & Fallbacks
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    freefont_ttf

    # Web & Document Standards
    liberation_ttf
    dejavu_fonts

    # Interface & UI
    inter
    ubuntu-classic

    # Terminal / Monospace / Dev Icons
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only

    # Legacy Symbol Font (Fetched via GitHub mirror overlay)
  ];
}
