if true then return {} end

return {
  {
    "RRethy/base16-nvim",
    priority = 1000,
    config = function()
      require("base16-colorscheme").setup {
        base00 = "#12140c",
        base01 = "#12140c",
        base02 = "#8b8f83",
        base03 = "#8b8f83",
        base04 = "#e1e7d7",
        base05 = "#fcfff7",
        base06 = "#fcfff7",
        base07 = "#fcfff7",
        base08 = "#ffa594",
        base09 = "#ffa594",
        base0A = "#ccf27f",
        base0B = "#a4ff9c",
        base0C = "#eaffbf",
        base0D = "#ccf27f",
        base0E = "#deff9c",
        base0F = "#deff9c",
      }

      vim.api.nvim_set_hl(0, "Visual", {
        bg = "#8b8f83",
        fg = "#fcfff7",
        bold = true,
      })
      vim.api.nvim_set_hl(0, "Statusline", {
        bg = "#ccf27f",
        fg = "#12140c",
      })
      vim.api.nvim_set_hl(0, "LineNr", { fg = "#8b8f83" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#eaffbf", bold = true })

      vim.api.nvim_set_hl(0, "Statement", {
        fg = "#deff9c",
        bold = true,
      })
      vim.api.nvim_set_hl(0, "Keyword", { link = "Statement" })
      vim.api.nvim_set_hl(0, "Repeat", { link = "Statement" })
      vim.api.nvim_set_hl(0, "Conditional", { link = "Statement" })

      vim.api.nvim_set_hl(0, "Function", {
        fg = "#ccf27f",
        bold = true,
      })
      vim.api.nvim_set_hl(0, "Macro", {
        fg = "#ccf27f",
        italic = true,
      })
      vim.api.nvim_set_hl(0, "@function.macro", { link = "Macro" })

      vim.api.nvim_set_hl(0, "Type", {
        fg = "#eaffbf",
        bold = true,
        italic = true,
      })
      vim.api.nvim_set_hl(0, "Structure", { link = "Type" })

      vim.api.nvim_set_hl(0, "String", {
        fg = "#a4ff9c",
        italic = true,
      })

      vim.api.nvim_set_hl(0, "Operator", { fg = "#e1e7d7" })
      vim.api.nvim_set_hl(0, "Delimiter", { fg = "#e1e7d7" })
      vim.api.nvim_set_hl(0, "@punctuation.bracket", { link = "Delimiter" })
      vim.api.nvim_set_hl(0, "@punctuation.delimiter", { link = "Delimiter" })

      vim.api.nvim_set_hl(0, "Comment", {
        fg = "#8b8f83",
        italic = true,
      })

      local current_file_path = vim.fn.stdpath "config" .. "/lua/plugins/dankcolors.lua"
      if not _G._matugen_theme_watcher then
        local uv = vim.uv or vim.loop
        _G._matugen_theme_watcher = uv.new_fs_event()
        _G._matugen_theme_watcher:start(
          current_file_path,
          {},
          vim.schedule_wrap(function()
            local new_spec = dofile(current_file_path)
            if new_spec and new_spec[1] and new_spec[1].config then
              new_spec[1].config()
              print "Theme reload"
            end
          end)
        )
      end
    end,
  },
}
