local function stop_insert()
  vim.cmd.stopinsert()
end

local git_repos = require("git_repos")
local repo_actions = require("config.repo_actions")

local function dashboard_file(item, ctx)
  local cwd = vim.fn.getcwd()
  local absolute = vim.fn.fnamemodify(item.file, ":p")
  local relative = vim.fs.relpath(cwd, absolute)
  local in_cwd = relative ~= nil
  local filename = in_cwd and relative or vim.fn.fnamemodify(absolute, ":~")
  filename = filename:gsub("\\", "/")

  if ctx.width and #filename > ctx.width then
    filename = vim.fn.pathshorten(filename)
  end

  local directory, file = filename:match("^(.*)/(.+)$")
  if in_cwd then
    return directory and { { directory .. "/", hl = "SnacksDashboardDir" }, { file, hl = "SnacksDashboardSpecial" } }
      or { { filename, hl = "SnacksDashboardSpecial" } }
  end

  return directory and { { directory .. "/", hl = "SnacksDashboardDir" }, { file, hl = "SnacksDashboardKey" } }
    or { { filename, hl = "SnacksDashboardKey" } }
end

return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent_mode = true,
      overrides = {
        NormalFloat = { fg = "#ebdbb2", bg = "#151515" },
        FloatBorder = { fg = "#a89984", bg = "#151515" },
        MiniDiffOverChange = { link = "MiniDiffOverDelete" },
        MiniDiffOverChangeBuf = { link = "MiniDiffOverAdd" },
        MiniDiffOverContext = { link = "Normal" },
      },
    },
    config = function(_, opts)
      vim.o.background = "dark"
      require("gruvbox").setup(opts)
      vim.cmd.colorscheme("gruvbox")
    end,
  },
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 900,
    opts = {
      bigfile = { enabled = true },
      dashboard = {
        enabled = true,
        formats = {
          file = dashboard_file,
        },
        sections = {
          { section = "header" },
          { section = "keys", gap = 0, padding = 1 },
          {
            section = "recent_files",
            title = "Recent Files - cwd",
            limit = 5,
            padding = 1,
            cwd = true,
          },
          {
            section = "recent_files",
            title = "Recent Files - all",
            limit = 5,
            padding = 1,
          },
          { section = "startup" },
        },
        preset = {
          header = [[
    ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
    ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
    ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
    ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
    ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
    ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
          keys = {
            { icon = " ", key = "e", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
      explorer = { enabled = true },
      lazygit = { enabled = true },
      notifier = { enabled = true },
      picker = {
        enabled = true,
        sources = {
          buffers = {
            layout = { preset = "vscode" },
          },
        },
      },
      quickfile = { enabled = true },
      terminal = { enabled = true },
    },
    keys = {
      {
        "<leader>,",
        function()
          Snacks.picker.buffers({ on_show = stop_insert })
        end,
        desc = "Buffers",
      },
      {
        "<leader>fb",
        function()
          Snacks.picker.buffers({ on_show = stop_insert })
        end,
        desc = "Buffers",
      },
      {
        "<leader>fA",
        function()
          Snacks.picker.files({ ignored = true })
        end,
        desc = "Files (ignored)",
      },
      {
        "<leader>f?",
        function()
          Snacks.picker.pick()
        end,
        desc = "All pickers",
      },
      {
        "<leader><space>",
        function()
          Snacks.picker.smart({ on_show = stop_insert })
        end,
        desc = "Smart Find Files",
      },
      {
        "<leader>fh",
        function()
          Snacks.picker.help()
        end,
        desc = "Help",
      },
      {
        "<leader>fk",
        function()
          Snacks.picker.keymaps()
        end,
        desc = "Keymaps",
      },
      {
        "<leader>fd",
        function()
          Snacks.picker.diagnostics()
        end,
        desc = "Diagnostics",
      },
      {
        "<leader>fo",
        function()
          Snacks.picker.recent()
        end,
        desc = "Recent files",
      },
      {
        "<leader>fp",
        function()
          Snacks.picker.recent({ filter = { cwd = true }, on_show = stop_insert })
        end,
        desc = "Recent files (cwd)",
      },
      {
        "<leader>fc",
        function()
          Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
        end,
        desc = "Config files",
      },
      {
        "<leader>fl",
        function()
          Snacks.picker.files({ cwd = vim.fn.stdpath("data") .. "/lazy" })
        end,
        desc = "Lazy plugin files",
      },
      {
        "<leader>fn",
        function()
          Snacks.picker.notifications({ on_show = stop_insert })
        end,
        desc = "Notifications",
      },
      {
        "<leader>fz",
        function()
          Snacks.picker.lines()
        end,
        desc = "Buffer lines",
      },
      {
        "<leader>fgo",
        function()
          Snacks.picker.grep({ cwd = vim.fn.expand("~/ohanhimaki") })
        end,
        desc = "Grep (~/ohanhimaki)",
      },
      {
        "<leader>fgr",
        function()
          Snacks.picker.git_log_file()
        end,
        desc = "Git log file",
      },
      {
        "<leader>ma",
        function()
          Snacks.picker.marks()
        end,
        desc = "Marks",
      },
      {
        "<leader>cm",
        function()
          Snacks.picker.git_log()
        end,
        desc = "Git commits",
      },
      {
        "<leader>gt",
        function()
          Snacks.picker.git_status()
        end,
        desc = "Git status",
      },
      {
        "<leader>fgg",
        function()
          git_repos.open({ actions = repo_actions.defaults, action = repo_actions.changes })
        end,
        desc = "Git status",
      },
      {
        "<leader>fgG",
        function()
          git_repos.open({
            actions = repo_actions.defaults,
            action = repo_actions.changes,
            force_root = true,
            force_picker = true,
          })
        end,
        desc = "Git status (choose repository)",
      },
      {
        "<leader>e",
        function()
          Snacks.picker.explorer()
        end,
        desc = "Explorer",
      },
      {
        "<leader>gg",
        function()
          git_repos.open({ actions = repo_actions.defaults, action = repo_actions.lazygit })
        end,
        desc = "LazyGit",
      },
      {
        "<leader>gG",
        function()
          git_repos.open({
            actions = repo_actions.defaults,
            action = repo_actions.lazygit,
            force_root = true,
            force_picker = true,
          })
        end,
        desc = "LazyGit (choose repository)",
      },
      {
        "<leader>gr",
        function()
          git_repos.open({
            actions = repo_actions.defaults,
            force_root = true,
            force_picker = true,
          })
        end,
        desc = "Git repositories",
      },
      {
        "<leader>gc",
        function()
          Snacks.lazygit.log_file()
        end,
        desc = "LazyGit current file",
      },
      {
        "<C-g>",
        function()
          Snacks.terminal()
        end,
        mode = { "n", "t" },
        desc = "Terminal",
      },
      {
        "<leader>bd",
        function()
          Snacks.bufdelete()
        end,
        desc = "Delete buffer",
      },
      {
        "<leader>bo",
        function()
          Snacks.bufdelete.other()
        end,
        desc = "Delete other buffers",
      },
    },
  },
  {
    "2kabhishek/seeker.nvim",
    dependencies = { "folke/snacks.nvim" },
    cmd = { "Seeker" },
    opts = {
      picker_provider = "snacks",
    },
    keys = {
      { "<leader>fa", "<cmd>Seeker files<cr>", desc = "Files (Seeker)" },
      { "<leader>ff", "<cmd>Seeker git_files<cr>", desc = "Git files (Seeker)" },
      { "<leader>fw", "<cmd>Seeker grep<cr>", desc = "Grep (Seeker)" },
      { "<leader>fw", ":Seeker grep_word<cr>", mode = "x", desc = "Grep selection (Seeker)" },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      sort = { "local", "order", "group", "desc", "alphanum", "mod" },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer keymaps",
      },
    },
  },
}
