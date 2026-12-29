{
  lib,
  buildPythonPackage,
  fetchurl,
  hatch-fancy-pypi-readme,
  hatchling,
  annotated-types,
  pydantic-core,
  typing-extensions,
  typing-inspection,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydantic";
  version = "2.14.3";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/b4/fc/1203d011145c98ddce3cd2f505bb54375ef8d43223053df6bfcf3c746f46/pydantic-2.14.3.tar.gz";
    hash = "sha256-EFTyN/TUcz5aMOHiMzvTOiAEq5qxUQvQU6mjG7SOIy0=";
  };

  build-system = [
    hatch-fancy-pypi-readme
    hatchling
  ];

  dependencies = [
    annotated-types
    pydantic-core
    typing-extensions
    typing-inspection
  ];

  pythonImportsCheck = [ "pydantic" ];

  doCheck = false;

  meta = {
    description = "Data validation and settings management using Python type hinting";
    homepage = "https://github.com/pydantic/pydantic";
    license = lib.licenses.mit;
    mainProgram = "pydantic";
    maintainers = [ ];
  };
})
