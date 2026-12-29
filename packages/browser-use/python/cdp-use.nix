{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  httpx,
  typing-extensions,
  websockets,
}:

buildPythonPackage (finalAttrs: {
  pname = "cdp-use";
  version = "1.4.5";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/f7/7a/c549417e8c5e4dface6d5d828cd7dc72502dcea33a99f5324abf5a853ce9/cdp_use-1.4.5.tar.gz";
    hash = "sha256-DaOjLfRjNqA/9aIrxrxELNfS8tUKEY/UhW8p039tJqA=";
  };

  build-system = [ hatchling ];

  dependencies = [
    httpx
    typing-extensions
    websockets
  ];

  pythonImportsCheck = [ "cdp_use" ];

  doCheck = false; # no tests in the sdist

  meta = {
    description = "Python CDP client for browser automation";
    homepage = "https://github.com/browser-use/cdp-use";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
