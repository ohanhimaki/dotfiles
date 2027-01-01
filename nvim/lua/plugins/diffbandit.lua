return {
  {
    "CoreyKaylor/diffbandit.nvim",
    -- The standalone CLI still invokes the Git commands directly on E.
    cmd = { "DiffBandit", "DiffBanditGit", "DiffBanditGitCurrent", "DiffBanditGitCommit", "DiffBanditGitCompare" },
    opts = {},
    keys = {
      {
        "<leader>gb",
        function()
          local actions = require("config.repo_actions")
          require("git_repos").open({ actions = actions.defaults, action = actions.diffbandit })
        end,
        desc = "DiffBandit",
      },
    },
  },
}
