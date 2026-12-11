-- Treesitter
require("nvim-treesitter").install({
    "bash",
    "c",
    "c_sharp",
    "cmake",
    "cpp",
    "css",
    "html",
    "java",
    "javascript",
    "json",
    "yaml",
    "lua",
    "make",
    "nix",
    "python",
    "query",
    "rust",
    "vim",
    "vimdoc",
})

-- Completion
require("mini.completion").setup()

-- Auto-pairs
require("mini.pairs").setup()

-- Snippets
require("mini.snippets").setup({
    -- markdown_inline: the injected TS lang for markdown body text reports as
    -- "markdown_inline" -- remap it to load markdown.json (per mini.snippets docs).
    snippets = {
        require("mini.snippets").gen_loader.from_lang({
            lang_patterns = { markdown_inline = { "markdown.json" } },
        }),
    },
    -- default <C-j>; jump_next/prev stay <C-l>/<C-h>
    mappings = { expand = "<C-k>" },
})

-- Git
require("mini.git").setup()
