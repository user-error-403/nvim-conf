return {
  "cajames/copy-reference.nvim",
  opts = {},
  keys = {
    { "wf", "<cmd>CopyReference file<cr>", mode = { "v" }, desc = "Get: file path" },
    { "wl", "<cmd>CopyReference line<cr>", mode = { "v" }, desc = "Get: line reference" },
  },
}
