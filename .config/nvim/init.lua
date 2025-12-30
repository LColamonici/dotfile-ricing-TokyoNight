-- --- CONFIGURACIÓN BÁSICA ---
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.mouse = 'a'
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- --- GESTOR DE PLUGINS (Lazy.nvim) ---
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- --- PLUGINS ---
require("lazy").setup({
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "storm",
      transparent = true,
      terminal_colors = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd([[colorscheme tokyonight-storm]])
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { theme = "tokyonight" } }
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
    },
    config = function()
      -- Configuración de Mason
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "pyright" }
      })

      -- Configuración de nvim-cmp
      local cmp = require("cmp")
      cmp.setup({
        snippet = {
          expand = function(args) 
            require("luasnip").lsp_expand(args.body) 
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
        })
      })

      -- Capabilities para autocompletado
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Configuración de servidores LSP usando el nuevo sistema
      -- Opción 1: Usando vim.lsp.config (Neovim 0.11+)
      if vim.lsp.config then
        vim.lsp.config('lua_ls', {
          capabilities = capabilities,
          settings = {
            Lua = {
              diagnostics = { globals = { 'vim' } }
            }
          }
        })
        
        vim.lsp.config('pyright', {
          capabilities = capabilities
        })
        
        -- Activar automáticamente los servidores
        vim.lsp.enable('lua_ls')
        vim.lsp.enable('pyright')
      else
        -- Fallback para versiones anteriores de Neovim
        local lspconfig = require('lspconfig')
        
        lspconfig.lua_ls.setup({
          capabilities = capabilities,
          settings = {
            Lua = {
              diagnostics = { globals = { 'vim' } }
            }
          }
        })
        
        lspconfig.pyright.setup({
          capabilities = capabilities
        })
      end
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- Iconos de colores
    },
    config = function()
      require("nvim-tree").setup({
        view = {
          width = 30,
          side = "left",
        },
        renderer = {
          highlight_opened_files = "all",
          root_folder_label = false,
        },
        filters = {
          dotfiles = false, -- Cambia a true si quieres ocultar archivos tipo .config
        },
      })
    end,
  },
})

-- Abrir/Cerrar explorador con Ctrl + n
vim.keymap.set('n', '<C-n>', ':NvimTreeToggle<CR>', { desc = 'Abrir explorador de archivos' })
