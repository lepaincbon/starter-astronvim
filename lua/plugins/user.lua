-- Configuration personnalisée AstroNvim (format v4+)
-- Emplacement : lua/plugins/user.lua

---@type LazySpec
return {

  -- == 1. Ajout de nouveaux plugins ==

  -- Présence Discord
  { "andweeb/presence.nvim", event = "VeryLazy" },

  -- Affichage de la signature des fonctions LSP pendant la saisie
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function() require("lsp_signature").setup() end,
  },

  -- == 2. Personnalisation de l'accueil (Alpha) ==

  {
    "goolord/alpha-nvim",
    opts = function(_, opts)
      -- Import propre du thème dashboard
      local dashboard = require "alpha.themes.dashboard"

      -- En-tête personnalisé (bannière ASCII)
      dashboard.section.header.val = {
        " █████  ███████ ████████ ██████   ██████",
        "██   ██ ██          ██    ██   ██ ██    ██",
        "███████ ███████    ██    ██████  ██    ██",
        "██   ██      ██    ██    ██   ██ ██    ██",
        "██   ██ ███████    ██    ██   ██  ██████",
        " ",
        "    ███    ██ ██    ██ ██ ███    ███",
        "    ████   ██ ██    ██ ██ ████  ████",
        "    ██ ██  ██ ██    ██ ██ ██ ████ ██",
        "    ██  ██ ██ ██    ██ ██ ██  ██  ██",
        "    ██   ████  ██████  ██ ██      ██",
      }

      -- Retourne la table d'options du thème
      return dashboard.opts
    end,
  },

  -- == 3. Désactiver un plugin par défaut ==
  -- Sur AstroNvim v4, better-escape est désormais sous ce nom :
  { "max397574/better-escape.nvim", enabled = false },

  -- == 4. Personnalisation de LuaSnip (format AstroNvim v4) ==
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      -- Charge la configuration par défaut fournie par lazy.nvim/astronvim
      require("luasnip").setup(opts)

      -- Ajoute le support des snippets JavaScript dans les fichiers React (.jsx)
      local luasnip = require "luasnip"
      luasnip.filetype_extend("javascript", { "javascriptreact" })
    end,
  },

  -- == 5. Règles personnalisées pour nvim-autopairs ==
  {
    "windwp/nvim-autopairs",
    config = function(plugin, opts)
      -- Initialise avec les options par défaut
      local npairs = require "nvim-autopairs"
      npairs.setup(opts)

      local Rule = require "nvim-autopairs.rule"
      local cond = require "nvim-autopairs.conds"

      -- Ajout des règles personnalisées
      npairs.add_rules {
        -- Règle pour les dollars en LaTeX
        Rule("$", "$", { "tex", "latex" })
          :with_pair(cond.not_after_regex "%%")
          :with_pair(cond.not_before_regex("xxx", 3))
          :with_move(cond.none())
          :with_del(cond.not_after_regex "xx")
          :with_cr(cond.none()),

        -- Exclusion sur les fichiers Vimscript
      }
    end,
  },
}
