return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = { mason = false },
        nil_ls = { mason = false },
        pyright = { mason = false },
        ruff = { mason = false },
        vtsls = { mason = false },
        html = { mason = false },
        cssls = { mason = false },
        jsonls = { mason = false },
        yamlls = { mason = false },
        dockerls = { mason = false },
        marksman = { mason = false },
        gopls = { mason = false },
        clangd = { mason = false },
        bashls = { mason = false },
      },
    },
  },
}
