{ config, pkgs, lib, inputs, ... }:

{
  programs.nixvim.lsp = {
      servers.jsonls = {
        enable = true;
      };
      servers.html = {
        enable = true;
      };
      servers.clangd = {
        enable = true;
        package = pkgs.clang-tools;

        config = {
          cmd = [
            "clangd"
              "--background-index"
              "--query-driver=/nix/store/690gdmlf4n08zg7glbwz8f1kzssamph8-androidsdk/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/bin/*clang*"
          ];
        };
      };
      servers.pyright = {
        enable = true;
      };

      servers.lua_ls = {
	enable = true;
	package = pkgs.lua-language-server;

	config = {
          Lua = {
            workspace = {
              checkThirdParty = false;
            };
            telemetry = {
              enable = false;
            };
            diagnostics = {
              globals = [ "vim" ];
            };
          };
        };
      };

      servers.zls = {
	  enable = true;
	  package = pkgs.zls_0_14;
	  config = {
	    zls = {
	      completion_label_details = false;
	    };
	  };
      };

      servers.nixd = {
	enable = true;
	package = pkgs.nixd;
        config = {
	  nix = {
            autoArchive = true;
          };
        };
      };

      servers.nil_ls = {
        enable = true;
        package = pkgs.nil;
        config.settings.nil.nix.flake.autoArchive = true;
      };

      servers.harper_ls = {
        enable = true;
        package = pkgs.harper;
        config = {
	  filetypes = [ "markdown" ];
          settings = {
            "harper-ls" = {
              linters = {
                SpellCheck = true;
                SentenceCapitalization = true;
                UnclosedQuotes = true;
                LongSentences = true;
                RepeatedWords = true;
                Spaces = true;
                CorrectNumberSuffix = true;
                SpelledNumbers = false;
                WrongApostrophe = false;
              };
              codeActions = {
                ForceStable = false;
              };
              diagnosticSeverity = "hint";
              dialect = "Australian";
              isolateEnglish = false;
              maxFileLength = 120000;
            };
          };
        };
      };

      servers.ts_ls = {
	enable = true;
	package = pkgs.typescript-language-server;
	config = {
	  cmd = [ "typescript-language-server" "--stdio" ];
	  filetypes = [
	    "javascript"
	    "javascriptreact"
	    "javascript.jsx"
	    "typescript"
	    "typescriptreact"
	    "typescript.tsx"
	  ];
	};
      };

      servers.jdtls = {
	enable = true;
	package = pkgs.jdt-language-server;
      };

      onAttach = ''
        local options = { buffer = bufnr }
      '';
  };
}
