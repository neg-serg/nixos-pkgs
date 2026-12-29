{
  lib,
  buildPythonPackage,
  fetchurl,
  setuptools,
  cdp-use,
  fetch-use,
  pillow,
  websockets,
}:

buildPythonPackage (finalAttrs: {
  pname = "browser-harness";
  version = "0.1.16";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/b3/49/186dcc421a30b0bcf58120c330a7cee3faa85247f44227539907528298e1/browser_harness-0.1.16.tar.gz";
    hash = "sha256-N8UCfw3ewvbEvlrMrPJuONPWdr5rgT3K/3svOcqWgCs=";
  };

  build-system = [ setuptools ];

  # Relax exact backend pin: nixpkgs ships setuptools 83.0.0.
  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail 'setuptools==84.1.0' 'setuptools'
  '';

  dependencies = [
    cdp-use
    fetch-use
    pillow
    websockets
  ];

  pythonImportsCheck = [ "browser_harness" ];

  doCheck = false; # no tests in the sdist

  meta = {
    description = "CDP daemon, browser helpers and CLI for browser-use";
    homepage = "https://github.com/browser-use/browser-harness";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
