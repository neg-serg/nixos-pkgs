{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  uv-dynamic-versioning,
  anyio,
  genai-prices,
  griffelib,
  httpx2,
  opentelemetry-api,
  pydantic-graph,
  pydantic,
  typing-inspection,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydantic-ai-slim";
  version = "2.66.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/cf/35/f8330c6797a3a3646e90c5a05354441a159f7451ff077182a2ea001f61df/pydantic_ai_slim-2.66.0.tar.gz";
    hash = "sha256-eJaPp1CG3a6QOb2qOTnpUQ8VpA1fH1j7Pe0EOG+SkvI=";
  };

  build-system = [
    hatchling
    uv-dynamic-versioning
  ];

  # Sdist carries no .git metadata for uv-dynamic-versioning.
  env.UV_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;

  dependencies = [
    anyio
    genai-prices
    griffelib
    httpx2
    opentelemetry-api
    pydantic-graph
    pydantic
    typing-inspection
  ];

  pythonImportsCheck = [ "pydantic_ai" ];

  doCheck = false;

  meta = {
    description = "AI Agent Framework, the Pydantic way (slim core)";
    homepage = "https://github.com/pydantic/pydantic-ai";
    license = lib.licenses.mit;
    mainProgram = "pai";
    maintainers = [ ];
  };
})
