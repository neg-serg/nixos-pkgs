{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  anyio,
  httpx2,
  jiter,
  pydantic,
  sniffio,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "openai";
  version = "3.31.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/73/99/d0c5b9e60eb131bfe5f6f818e9b25650b64004ff84512c0f7e00a246b826/openai-3.31.0.tar.gz";
    hash = "sha256-WBEO26msrynLKmdaHLzM3Z8v20kyuu1HTchHp2OeXQI=";
  };

  build-system = [ hatchling ];

  # Relax exact backend pin: nixpkgs ships hatchling 1.33.0.
  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail 'hatchling==1.32.4' 'hatchling'
  '';

  dependencies = [
    anyio
    httpx2
    jiter
    pydantic
    sniffio
    typing-extensions
  ];

  pythonImportsCheck = [ "openai" ];

  doCheck = false;

  meta = {
    description = "Python client library for the OpenAI API";
    homepage = "https://github.com/openai/openai-python";
    license = lib.licenses.asl20;
    maintainers = [ ];
  };
})
