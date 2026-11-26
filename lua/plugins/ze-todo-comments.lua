-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
--
-- TODO: example
-- HACK: example
-- WARN: example
-- FIX: example
-- PERF: example
-- NOTE: example
-- TEST: example

return {
  {
    "folke/todo-comments.nvim",
    opts = {
      signs = false,
      keywords = {
        TODO = { alt = { "IDEA", "FEATURE" } },
        HACK = { alt = { "DEBUG", "TRACE", "VERIFY" } },
        WARN = {
          alt = {
            "WARNING",
            "XXX",
            "ERROR",
            "EROR",
            "FATAL",
            "SAFETY",
            "UNSAFE",
          },
        },
        FIX = { alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
        PERF = {
          alt = {
            "OPTIM",
            "PERFORMANCE",
            "OPTIMIZE",
            "REFACTOR",
            "CLEANUP",
            "DEPRECATED",
          },
        },
        NOTE = { alt = { "INFO", "DOCS", "DOC", "MARK", "QUESTION" } },
        TEST = { alt = { "TESTING", "PASSED", "FAILED" } },
      },
    },
  },
}
