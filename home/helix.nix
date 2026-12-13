{ pkgs, helix, ... }:
{
  programs.helix = {
    enable = true;
    package = helix.packages."${pkgs.system}".helix;
    extraPackages = with pkgs; [
      rustc
      rust-analyzer
      rustfmt
      clippy

      # rustup
      gcc # for rust lsp in helix
      clang-tools
      black
      texlab
      marksman
      python314Packages.python-lsp-server
      nil
      nixfmt-rfc-style
      kdePackages.qtdeclarative
    ];
    settings = {
      theme = "gruvbox";
      editor = {
        line-number = "absolute";
        bufferline = "always";
        cursorline = true;
        mouse = true;
        rulers = [ 80 ];
        search = {
          smart-case = false;
        };
        lsp = {
          display-messages = true;
          display-inlay-hints = true;
        };
        soft-wrap = {
          enable = true;
        };
        file-picker = {
          hidden = false;
        };
        cursor-shape = {
          normal = "block";
          insert = "bar";
          select = "underline";
        };
        whitespace = {
          render = {
            space = "all";
            tab = "all";
            newline = "none";
          };
          characters = {
            tab = "→";
          };
        };
        indent-guides = {
          render = true;
          character = "╎";
          skip-levels = 1;
        };
        statusline = {
          left = [
            "mode"
            "spinner"
          ];
          center = [ "file-name" ];
          right = [
            "diagnostics"
            "selections"
            "position"
            "file-encoding"
            "file-line-ending"
            "file-type"
          ];
          separator = "│";
          mode = {
            normal = "NORMAL";
            insert = "INSERT";
            select = "SELECT";
          };
        };
      };
      keys.normal = {
        ins = "insert_mode";

        r = [
          "move_prev_word_end"
        ];

        C-j = [
          "extend_to_line_bounds"
          "delete_selection"
          "paste_after"
        ];
        C-k = [
          "extend_to_line_bounds"
          "delete_selection"
          "move_line_up"
          "paste_before"
        ];
        C-h = [
          "move_prev_word_start"
          "move_char_left"
          "move_char_right"
        ];
        C-l = [
          "move_next_word_start"
          "move_char_left"
          "move_char_right"
        ];

        esc = [
          "normal_mode"
          ":format"
          ":write-all"
        ];
      };
      keys.insert = {
        S-tab = "unindent";

        A-j = "move_line_down";
        A-k = "move_line_up";
        A-h = "move_char_left";
        A-l = "move_char_right";
        A-o = "open_below";
        A-p = "open_above";

        C-j = [
          "extend_to_line_bounds"
          "delete_selection"
          "paste_after"
        ];
        C-k = [
          "extend_to_line_bounds"
          "delete_selection"
          "move_line_up"
          "paste_before"
        ];
        C-h = [
          "move_prev_word_start"
          "move_char_left"
          "move_char_right"
        ];
        C-l = [
          "move_next_word_start"
          "move_char_right"
        ];
      };
    };
    languages = {
      language-server = {
        rust-analyzer.config = {
          check.command = "clippy";
        };

        qmlls = {
          command = "qmlls";
          args = [
            "--build-dir"
            "build"
          ];
        };
      };
      language = [
        {
          name = "rust";
          formatter = {
            command = "rustfmt";
            args = [
              "--edition=2024"
              "--config"
              "max_width=80"
            ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
          diagnostic-severity = "hint";
        }
        {
          name = "cpp";
          formatter = {
            command = "clang-format";
            args = [ "--style={BasedOnStyle: LLVM, IndentWidth: 4}" ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
        {
          name = "c";
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
        {
          name = "nix";
          formatter = {
            command = "nixfmt";
          };
          indent = {
            tab-width = 2;
            unit = "  ";
          };
        }
        {
          # TODO https://github.com/helix-editor/helix/discussions/8567
          name = "python";
          formatter = {
            command = "black";
            args = [
              "-"
              "--quiet"
            ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
        {
          name = "latex";
          formatter = {
            command = "prettier";
            args = [
              "--parser"
              "latex-parser"
            ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
        {
          name = "html";
          formatter = {
            command = "prettier";
            args = [
              "NODE_PATH=${pkgs.prettier}/lib/node_modules"
              "${pkgs.prettier}/bin/prettier"
              "--plugin"
              "${pkgs.prettier-plugin-jinja-template}/lib/node_modules/prettier-plugin-jinja-template/lib/index.js"
              "--parser"
              "jinja-template"
            ];
          };
        }
        {
          name = "css";
          formatter = {
            command = "prettier";
            args = [
              "--parser"
              "css"
            ];
          };
        }
        {
          name = "qml";
          language-servers = [ "qmlls" ];
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
      ];
    };
  };
}
