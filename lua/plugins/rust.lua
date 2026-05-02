return {
  {
    "AstroNvim/astrolsp",
    opts = {
      config = {
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              procMacro = {
                enable = true,
                ignored = {
                  leptos_macro = {
                    -- optional: --
                    -- "component",
                    "server",
                  },
                },
              },
              cargo = {
                allFeatures = true,
                extraEnv = { CARGO_PROFILE_RUST_ANALYZER_INHERITS = "dev" },
                extraArgs = { "--profile", "rust-analyzer" },
              },
              checkOnSave = {
                command = "clippy",
              },
              rustfmt = {
                overrideCommand = { "leptosfmt", "--stdin", "--rustfmt" },
              },
              check = { command = "clippy", extraArgs = { "--no-deps" } },
            },
          },
        },
      },
    },
  },
}
