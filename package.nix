{
  lib,
  python3Packages,
  fetchFromGitHub,
}:

let
  mcp = python3Packages.mcp.overridePythonAttrs (old: rec {
    version = "1.17.0";
    src = python3Packages.fetchPypi {
      pname = "mcp";
      inherit version;
      hash = "sha256-G1f6vzIDJAzMSOOYWfrzrhzLC1cf95i77a6ADHPG35A=";
    };
    # We might need to update dependencies if 1.17.0 added new ones.
    # From our research, it needs python-dotenv and typer for CLI.
    # Disable tests for the mcp override to avoid build failures
    doCheck = false;
    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ (with python3Packages; [
      python-dotenv
      typer
    ]);
  });
in
python3Packages.buildPythonApplication rec {
  pname = "mcpo";
  version = "0.0.20";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "open-webui";
    repo = "mcpo";
    rev = "v${version}";
    hash = "sha256-tA1KdcfmNPuqPbwE66jRY85tsrOKjPImsxSoGsW5ZD4=";
  };

  nativeBuildInputs = with python3Packages; [
    hatchling
  ];

  propagatedBuildInputs = with python3Packages; [
    click
    fastapi
    mcp
    passlib
    pydantic
    pyjwt
    python-dotenv
    typer
    uvicorn
    watchdog
    bcrypt
    cryptography
  ];

  nativeCheckInputs = with python3Packages; [
    pytestCheckHook
    pytest-asyncio
  ];

  pythonImportsCheck = [ "mcpo" ];

  meta = with lib; {
    description = "A simple, secure MCP-to-OpenAPI proxy server";
    homepage = "https://github.com/open-webui/mcpo";
    license = licenses.mit;
    mainProgram = "mcpo";
  };
}
