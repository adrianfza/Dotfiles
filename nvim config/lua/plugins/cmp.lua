return {
  {
    "saghen/blink.cmp",
    version = "*",
    opts = {
      -- Professor's keymap preset: <C-y> accept, <C-n>/<C-p> select, <C-space> docs
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
        },
      },
      sources = {
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100,
          },
        },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
  },
}
