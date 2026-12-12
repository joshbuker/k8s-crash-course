{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.kind
    pkgs.kubectl
  ];

  shellHook = ''
    unset TZ
    if [[ $- == "i" ]]; then
      exec zsh
    fi
  '';
}
