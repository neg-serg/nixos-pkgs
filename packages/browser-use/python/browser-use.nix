{
  lib,
  buildPythonPackage,
  fetchurl,
  hatchling,
  anthropic,
  browser-harness,
  genai-prices,
  google-genai,
  idna,
  mcp,
  openai,
  pillow,
  pydantic,
  pydantic-ai-slim,
  python-dotenv,
  tiktoken,
  uuid7,
}:

buildPythonPackage (finalAttrs: {
  pname = "browser-use";
  version = "1.0.12";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/d1/de/9a1d0c131e4cd9151f222862e893a9f515e57b323db7e8b0a4613e596680/browser_use-1.0.12.tar.gz";
    hash = "sha256-OXYEEnoYUo0WXgeJU/KDv3ZSMaRgKHYH1kQ7vSJpPwY=";
  };

  build-system = [ hatchling ];

  # Relax exact backend pin: nixpkgs ships hatchling 1.33.0.
  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail 'hatchling==1.32.0' 'hatchling'
  '';

  # anthropic, openai (+tiktoken) and google-genai cover the
  # pydantic-ai-slim[anthropic,google,openai] extras pinned by browser-use.
  dependencies = [
    anthropic
    browser-harness
    genai-prices
    google-genai
    idna
    mcp
    openai
    pillow
    pydantic
    pydantic-ai-slim
    python-dotenv
    tiktoken
    uuid7
  ];

  pythonImportsCheck = [
    "browser_use"
    "browser_use.agent.loop"
    "browser_use.llm"
  ];

  doCheck = false; # tests are not shipped in the sdist

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    export HOME="$TMPDIR"
    $out/bin/browser-use --help > /dev/null

    runHook postInstallCheck
  '';

  meta = {
    description = "Browser agent and CDP automation CLI on raw CDP";
    homepage = "https://github.com/browser-use/browser-use";
    license = lib.licenses.mit;
    mainProgram = "browser-use";
    platforms = lib.platforms.linux;
    maintainers = [ ];
  };
})
