# MCPO: MCP-to-OpenAPI Proxy

**MCPO** is a specialized proxy server designed to bridge the gap between the **Model Context Protocol (MCP)** and standard **OpenAPI/HTTP** interfaces. It allows AI agents, LLMs, and traditional web applications to interact with MCP servers through a familiar RESTful API.

## Why MCPO?

The Model Context Protocol (MCP) typically uses STDIO or SSE for communication, which can be difficult to integrate into cloud environments or standard web architectures. MCPO wraps an MCP server and exposes its tools, resources, and prompts as standard OpenAPI endpoints, complete with:

*   **Automatic OpenAPI Schema:** Dynamic generation of endpoints based on the underlying MCP server.
*   **Authentication:** API Key protection for secure exposure.
*   **Hot Reload:** Update your MCP configuration without restarting the proxy.
*   **Infrastructure Friendly:** Easily deployable as a sidecar or standalone service.

## Installation (Nix)

This repository includes a Nix Flake for easy installation and reproducible environments.

### Run Directly
You can run MCPO without installing it using `nix run`:

```bash
nix run github:open-webui/mcpo -- --port 8000 -- nix run nixpkgs#mcp-nixos
```

### Add to your Flake
Add MCPO as an input to your own `flake.nix`:

```nix
{
  inputs.mcpo.url = "github:open-webui/mcpo";
  # ...
}
```

## Usage

MCPO requires a "command" to execute your MCP server. It manages the lifecycle of this child process.

### Basic Command
```bash
mcpo --name "My Proxy" -- nix run nixpkgs#mcp-server-filesystem -- /path/to/search
```

### Options
*   `-p, --port`: Port to listen on (default: 8000).
*   `-k, --api-key`: Set an API key for authentication.
*   `--strict-auth`: Require the API key for all endpoints, including `/docs`.
*   `--type`: Transport type for the child server (default: `stdio`).

## Development

Enter the development environment with all dependencies pre-installed:

```bash
nix develop
```

Run tests:
```bash
nix build .#mcpo --print-build-logs
```

## License
MIT

---

**Disclaimer:** This repository contains code and documentation generated with the assistance of AI.
