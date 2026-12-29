{
  lib,
  buildPythonPackage,
  fetchurl,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "websockets";
  version = "15.0.1";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/21/e6/26d09fab466b7ca9c7737474c52be4f76a40301b08362eb2dbc19dcc16c1/websockets-15.0.1.tar.gz";
    hash = "sha256-glRN4CB2uvugOM4FXuZBLWjaE6tH8MYMq4JzRt6Cje4=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "websockets" ];

  doCheck = false;

  meta = {
    description = "Implementation of the WebSocket Protocol (RFC 6455 & 7692)";
    homepage = "https://github.com/python-websockets/websockets";
    license = lib.licenses.bsd3;
    maintainers = [ ];
  };
})
