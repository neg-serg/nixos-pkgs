{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "fetch-use";
  version = "0.4.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/5d/2d/66784fa8b66a04f170ad8f6598688b30b3a194dad4185b36d53da4ae1505/fetch_use-0.4.0.tar.gz";
    hash = "sha256-lRGYfUkH7G2sUB4h1mlG0QCY9mtdIbwqukGJzYG6GJo=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "fetch_use" ];

  doCheck = false; # no tests in the sdist

  meta = {
    description = "Fetch helper library for browser-use";
    homepage = "https://github.com/browser-use/fetch-use";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
