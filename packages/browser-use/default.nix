{ python3 }:

let
  # Private Python set pinned to browser-use 1.0.12's exact `==` requirements:
  # nixpkgs ships different versions of pydantic(-core), pydantic-ai-slim/graph,
  # google-genai, openai, websockets and genai-prices, and lacks the four
  # browser-use/CDP packages and uuid7. Overrides stay local to this closure.
  python = python3.override {
    packageOverrides = self: _super: {
      browser-harness = self.callPackage ./python/browser-harness.nix { };
      cdp-use = self.callPackage ./python/cdp-use.nix { };
      fetch-use = self.callPackage ./python/fetch-use.nix { };
      genai-prices = self.callPackage ./python/genai-prices.nix { };
      google-genai = self.callPackage ./python/google-genai.nix { };
      openai = self.callPackage ./python/openai.nix { };
      pydantic = self.callPackage ./python/pydantic.nix { };
      pydantic-ai-slim = self.callPackage ./python/pydantic-ai-slim.nix { };
      pydantic-core = self.callPackage ./python/pydantic-core.nix { };
      pydantic-graph = self.callPackage ./python/pydantic-graph.nix { };
      uuid7 = self.callPackage ./python/uuid7.nix { };
      websockets = self.callPackage ./python/websockets.nix { };
    };
  };
in
python.pkgs.callPackage ./python/browser-use.nix { }
