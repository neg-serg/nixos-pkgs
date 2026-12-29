{
  lib,
  buildPythonPackage,
  fetchurl,
  rustPlatform,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydantic-core";
  version = "2.50.4";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/9c0f/34f9ce4ba701dd0b815033ef94d99b56f66200e578ee6052aa3ac26f064e/pydantic_core-2.50.4.tar.gz";
    hash = "sha256-rq07dLaDlr8P6rXVfgULcw3tffVYU8HgSKh+AKrwM8Y=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-AHOFlhGY5ka6wFl4LmhBbmie1einzoyMde7YJ5yWhzw=";
  };

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
  ];

  dependencies = [ typing-extensions ];

  pythonImportsCheck = [ "pydantic_core" ];

  doCheck = false; # tests need the sibling pydantic package (cycle)

  meta = {
    description = "Core validation logic for pydantic written in Rust";
    homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
