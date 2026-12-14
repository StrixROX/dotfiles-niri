return {
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "VeryLazy",
    opts = {
      provider_selector = function(_, filetype, buftype)
        if buftype == "terminal" or filetype == "snacks_dashboard" then
          return ""
        end
        return { "treesitter", "indent" }
      end,
    },
  },
}
