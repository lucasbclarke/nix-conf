{ pkgs, ... }:
{
  programs.pi-coding-agent = {
    enable = true;

    extraPackages = with pkgs; [ nodejs fd ripgrep ];

    settings = {
      defaultProvider = "ollama";
      defaultModel = "gemma4:12b";

      packages = [
        "npm:@parke.dev/pi-file-search"
        "npm:@accolver/bash-guard"
        "git:github.com/tomsej/pi-ext"
        "git:github.com/badlogic/pi-skills"
      ];
    };

    models = {
      providers = {
        ollama = {
          baseUrl = "http://100.108.132.113:11434/v1";
          api = "openai-completions";
          apiKey = "ollama";
          models = [
            { id = "gemma4:12b"; }
          ];
          modelOverrides."gemma4:12b" = {
            contextWindow = 65536;
            maxTokens     = 16384;
          };
        };
      };
    };
  };
}
