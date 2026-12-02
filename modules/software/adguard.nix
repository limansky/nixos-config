{
  cacert,
  fetchurl,
  makeWrapper,
  stdenv,
}:
stdenv.mkDerivation {
  pname = "adguardvpn-cli";
  version = "1.9.3-nightly.5";
  src = fetchurl {
    url = "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.3-nightly.5/adguardvpn-cli-1.9.3-nightly.5-linux-x86_64.tar.gz";
    sha256 = "y3rbDukbe2C6KEelT9bg1YfNcTU9LuXDt7gYWnsb0Qw=";
  };
  phases = [
    "unpackPhase"
    "installPhase"
  ];
  nativeBuildInputs = [
    makeWrapper
  ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/opt
    mkdir -p $out/bin
    cp -v adguardvpn-cli adguardvpn-cli.sig bash-completion.sh $out/opt
    makeWrapper $out/opt/adguardvpn-cli $out/bin/adguardvpn-cli \
      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
    runHook postInstall
  '';
}
