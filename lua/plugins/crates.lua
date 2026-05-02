return {
  "AstroNvim/astrolsp",
  opts = {
    mappings = {
      n = {
        ["<leader>R"] = { desc = "Rust Crates" },
        -- Toggle the help for crates (show/hide UI elements)
        ["<leader>Rh"] = {
          "<cmd> lua require('crates').toggle()<CR>",
          desc = "Toggle Help (Show/Hide virtual text and diagnostics)",
        },

        -- Update crate on the current line
        ["<leader>Ru"] = {
          "<cmd> lua require('crates').upgrade_crate()<CR>",
          desc = "Upgrade current crate",
        },

        -- Update all crates in the buffer
        ["<leader>RU"] = {
          "<cmd> lua require('crates').upgrade_all_crates()<CR>",
          desc = "Upgrade all crates",
        },

        -- Update crate on the current line
        ["<leader>Rup"] = {
          "<cmd> lua require('crates').update_crate()<CR>",
          desc = "Update current crate",
        },

        -- Update selected crates
        ["<leader>Rupv"] = {
          "<cmd> lua require('crates').update_crates()<CR>",
          desc = "Update selected crates",
        },

        -- Open crate homepage
        ["<leader>Rhm"] = {
          "<cmd> lua require('crates').open_homepage()<CR>",
          desc = "Open crate homepage",
        },

        -- Open crate repository
        ["<leader>Rr"] = {
          "<cmd> lua require('crates').open_repository()<CR>",
          desc = "Open crate repository",
        },

        -- Open crate documentation
        ["<leader>Rd"] = {
          "<cmd> lua require('crates').open_documentation()<CR>",
          desc = "Open crate documentation",
        },

        -- Open crate on crates.io
        ["<leader>Ri"] = {
          "<cmd> lua require('crates').open_crates_io()<CR>",
          desc = "Open crate on crates.io",
        },

        -- Open crate lib.rs page
        ["<leader>Rl"] = {
          "<cmd> lua require('crates').open_lib_rs()<CR>",
          desc = "Open crate lib.rs page",
        },

        -- Show crate details popup
        ["<leader>Rp"] = {
          "<cmd> lua require('crates').show_popup()<CR>",
          desc = "Show crate details popup",
        },

        -- Show crate versions popup
        ["<leader>Rv"] = {
          "<cmd> lua require('crates').show_versions_popup()<CR>",
          desc = "Show crate versions popup",
        },

        -- Show crate features popup
        ["<leader>Rf"] = {
          "<cmd> lua require('crates').show_features_popup()<CR>",
          desc = "Show crate features popup",
        },

        -- Show crate dependencies popup
        ["<leader>Rdp"] = {
          "<cmd> lua require('crates').show_dependencies_popup()<CR>",
          desc = "Show crate dependencies popup",
        },

        -- Focus the crate popup
        ["<leader>Rfo"] = {
          "<cmd> lua require('crates').focus_popup()<CR>",
          desc = "Focus crate popup",
        },

        -- Hide the crate popup
        ["<leader>Rfh"] = {
          "<cmd> lua require('crates').hide_popup()<CR>",
          desc = "Hide crate popup",
        },
        -- 文件重命名
        ["<leader>Rn"] = {
          "<cmd> lua require('astrocore').rename_file()<CR>", -- 启动 nvim-tree 重命名功能
          desc = "Rename File in Nvim-Tree",
        },
      },
    },
  },
}
