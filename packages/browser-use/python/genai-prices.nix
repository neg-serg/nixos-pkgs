{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  uv-dynamic-versioning,
  httpx2,
  pydantic,
}:

buildPythonPackage (finalAttrs: {
  pname = "genai-prices";
  version = "0.2.1";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/48/1f/f5748da2ef5ce0a3d7735cbfc499cc76d8333876fd4d5942bf72e03e01f7/genai_prices-0.2.1.tar.gz";
    hash = "sha256-08GWguY644J+fRZvySwPaZQ/RGqlhyXzgJAwHKHK420=";
  };

  build-system = [
    hatchling
    uv-dynamic-versioning
  ];

  # Sdist carries no .git metadata for uv-dynamic-versioning.
  env.UV_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;

  dependencies = [
    httpx2
    pydantic
  ];

  pythonImportsCheck = [ "genai_prices" ];

  doCheck = false;

  meta = {
    description = "Calculate prices for calling LLM inference APIs";
    homepage = "https://github.com/pydantic/genai-prices";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
