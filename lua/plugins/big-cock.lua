return {
  -- 1. Syntaxe Coqtail
  {
    "whonore/coqtail",
    ft = { "coq" },
    init = function()
      vim.g.coqtail_supported = 1
      vim.g.loaded_coqtail = 1
      vim.g.loaded_coqtail_ftplugin = 1
      vim.g.coqtail_no_mappings = 1
    end,
  },

  -- 2. Client LSP et panneaux
  {
    "tomtomjhj/coq-lsp.nvim",
    ft = { "coq" },
    dependencies = {
      "neovim/nvim-lspconfig",
      "whonore/coqtail",
    },
    opts = {
      lsp = {
        autostart = true,
        cmd = { "/home/breadman/.opam/default/bin/coq-lsp" },
      },
    },
  },
}
