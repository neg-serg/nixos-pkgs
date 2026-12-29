{
  lib,
  buildPythonPackage,
  fetchurl,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "uuid7";
  version = "0.1.0";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/5c/19/7472bd526591e2192926247109dbf78692e709d3e56775792fec877a7720/uuid7-0.1.0.tar.gz";
    hash = "sha256-jFeqMu50VtPMaMlcRTC8VxZG3vrAGJXPxzVFRJiUpjw=";
  };

  # Legacy setup.py project without pyproject.toml; setuptools' PEP 517 backend
  # reads setup.cfg/setup.py without build isolation.
  build-system = [ setuptools ];

  # The distribution is named uuid7, the import package uuid_extensions.
  pythonImportsCheck = [ "uuid_extensions" ];

  doCheck = false;

  meta = {
    description = "UUID version 7 generator (imported as uuid_extensions)";
    homepage = "https://github.com/stevesimmons/uuid7";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
})
