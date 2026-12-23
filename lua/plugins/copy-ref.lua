return {
  "cajames/copy-reference.nvim",
  opts = {},
  keys = {
    { "wf", "<cmd>CopyReference file<cr>", mode = { "n", "v" }, desc = "Get: file path" },
    { "wl", "<cmd>CopyReference line<cr>", mode = { "n", "v" }, desc = "Get: line reference" },
  },
}
