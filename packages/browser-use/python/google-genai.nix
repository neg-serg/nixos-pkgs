{
  lib,
  buildPythonPackage,
  fetchurl,
  packaging,
  pkginfo,
  setuptools,
  twine,
  anyio,
  distro,
  google-auth,
  httpx,
  pydantic,
  requests,
  sniffio,
  tenacity,
  typing-extensions,
  websockets,
}:

buildPythonPackage (finalAttrs: {
  pname = "google-genai";
  version = "2.34.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/22/89/4621aee9cb183efa5b8a187f0e315c49fddcfb8cd7f238b4a3bf4946dcd0/google_genai-2.34.0.tar.gz";
    hash = "sha256-jhgs8/czhBZ7loYc8K71ECtQcPLbHqEQAoeekTgG7zc=";
  };

  build-system = [
    packaging
    pkginfo
    setuptools
    twine
  ];

  # Upstream caps tenacity <9.2.0, nixpkgs ships 9.2.0.
  pythonRelaxDeps = [ "tenacity" ];

  dependencies = [
    anyio
    distro
    google-auth
    httpx
    pydantic
    requests
    sniffio
    tenacity
    typing-extensions
    websockets
  ]
  ++ google-auth.optional-dependencies.requests;

  pythonImportsCheck = [ "google.genai" ];

  doCheck = false; # tests need GOOGLE_GENAI_REPLAYS_DIRECTORY fixtures

  meta = {
    description = "Google Generative AI Python SDK";
    homepage = "https://github.com/googleapis/python-genai";
    license = lib.licenses.asl20;
    maintainers = [ ];
  };
})
