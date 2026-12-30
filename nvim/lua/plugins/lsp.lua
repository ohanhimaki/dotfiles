local servers = {
  "cssls",
  "eslint",
  "html",
  "jsonls",
  "markdown_oxide",
  "tailwindcss",
  pyright = {
    settings = {
      -- Ruff hoitaa importtien järjestämisen.
      pyright = { disableOrganizeImports = true },
    },
    before_init = function(_, config)
      if not config.root_dir then
        return
      end
      local bin = vim.fn.has("win32") == 1 and "Scripts/python.exe" or "bin/python"
      for _, venv in ipairs({ ".venv", "venv" }) do
        local python = vim.fs.joinpath(config.root_dir, venv, bin)
        if vim.uv.fs_stat(python) then
          config.settings.python = vim.tbl_deep_extend("force", config.settings.python or {}, {
            pythonPath = python,
          })
          return
        end
      end
    end,
  },
  ruff = {
    on_attach = function(client)
      -- Pyright antaa hover-tiedot.
      client.server_capabilities.hoverProvider = false
    end,
  },
  lua_ls = {
    root_markers = { ".git", ".luarc.json", ".luarc.jsonc", "stylua.toml" },
    settings = {
      Lua = {
        runtime = { version = "LuaJIT" },
        diagnostics = { globals = { "vim", "Snacks", "MiniDiff", "MiniFiles" } },
        workspace = {
          checkThirdParty = false,
          library = { vim.env.VIMRUNTIME },
        },
        telemetry = { enable = false },
      },
    },
  },
  ts_ls = {
    filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    settings = {
      javascript = {
        inlayHints = {
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayParameterNameHints = "all",
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayVariableTypeHints = true,
        },
      },
      typescript = {
        inlayHints = {
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayParameterNameHints = "all",
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayVariableTypeHints = true,
        },
      },
    },
  },
}

local mason_servers = {
  "cssls",
  "eslint",
  "html",
  "jsonls",
  "lua_ls",
  "markdown_oxide",
  "pyright",
  "ruff",
  "tailwindcss",
  "ts_ls",
}

local function restart_lsp_client(client_name)
  vim.notify("Restarting LSP client: " .. client_name)
  vim.api.nvim_cmd({ cmd = "lsp", args = { "restart", client_name } }, {})
end

local function select_lsp_client(bufnr)
  local client_names = {}
  local seen = {}

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
    if not seen[client.name] then
      seen[client.name] = true
      table.insert(client_names, client.name)
    end
  end

  table.sort(client_names)

  if #client_names == 0 then
    vim.notify("No LSP clients attached to this buffer", vim.log.levels.WARN)
    return
  end

  vim.ui.select(client_names, { prompt = "Restart LSP client:" }, function(client_name)
    if client_name then
      restart_lsp_client(client_name)
    end
  end)
end

return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "saghen/blink.cmp",
      {
        "mason-org/mason.nvim",
        lazy = false,
        opts = {
          registries = {
            "github:mason-org/mason-registry",
            "github:Crashdummyy/mason-registry",
          },
        },
      },
      {
        "mason-org/mason-lspconfig.nvim",
        lazy = false,
        opts = function()
          return {
            automatic_enable = false,
            ensure_installed = vim.env.NVIM_V2_SKIP_INSTALL == "1" and {} or mason_servers,
          }
        end,
      },
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        lazy = false,
        opts = {
          ensure_installed = {
            "csharpier",
            "netcoredbg",
            "prettier",
            "roslyn",
            "stylua",
            "xmlformatter",
          },
          run_on_start = vim.env.NVIM_V2_SKIP_INSTALL ~= "1",
          start_delay = 1000,
        },
      },
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      for name, config in pairs(servers) do
        if type(name) == "number" then
          name = config
          config = {}
        end
        vim.lsp.config(name, config)
        vim.lsp.enable(name)
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("nvim_v2_lsp_attach", { clear = true }),
        callback = function(args)
          local function map(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
          end

          map("gd", function()
            require("config.lsp_navigation").definition_or_references()
          end, "Definition or references")
          map("gD", function()
            Snacks.picker.lsp_declarations()
          end, "Declarations")
          map("gR", function()
            Snacks.picker.lsp_references()
          end, "References")
          map("gI", function()
            Snacks.picker.lsp_implementations()
          end, "Implementations")
          map("gy", function()
            Snacks.picker.lsp_type_definitions()
          end, "Type definitions")
          map("K", vim.lsp.buf.hover, "Hover")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cr", vim.lsp.buf.rename, "Rename")
          map("<leader>ss", function()
            Snacks.picker.lsp_symbols()
          end, "Document symbols")
          map("<leader>sS", function()
            Snacks.picker.lsp_workspace_symbols()
          end, "Workspace symbols")
          map("<leader>lsr", function()
            select_lsp_client(args.buf)
          end, "Restart")
        end,
      })
    end,
  },
}
