{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  uv-dynamic-versioning,
  anyio,
  logfire-api,
  pydantic,
  typing-inspection,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydantic-graph";
  version = "2.66.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/9f/60/e098cf08a7cad7dce38f2dbb7b977e93ea6204e99f61c33bcc76df71a7bf/pydantic_graph-2.66.0.tar.gz";
    hash = "sha256-rzH9OtXzRGVWonCxThpDsSmW9LtSoFEfWPc526yts/k=";
  };

  build-system = [
    hatchling
    uv-dynamic-versioning
  ];

  # Sdist carries no .git metadata for uv-dynamic-versioning.
  env.UV_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;

  dependencies = [
    anyio
    logfire-api
    pydantic
    typing-inspection
  ];

  pythonImportsCheck = [ "pydantic_graph" ];

  doCheck = false;

  meta = {
    description = "Graph and state machine library for pydantic-ai";
    homepage = "https://github.com/pydantic/pydantic-ai/tree/main/pydantic_graph";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
