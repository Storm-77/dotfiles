return {
    'nvim-treesitter/nvim-treesitter',
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        -- Mason is configured in after/plugin, but parser installation starts earlier.
        local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
        vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
        local treesitter = require("nvim-treesitter")
        treesitter.setup({})
        -- Keep the previously installed languages as well as both Markdown parsers.
        treesitter.install({
            "angular", "bash", "c", "c_sharp", "cpp", "csv", "diff",
            "dockerfile", "editorconfig", "git_config", "gitcommit", "gitignore",
            "html", "hyprlang", "ini", "javascript", "json", "lua",
            "make", "markdown", "markdown_inline", "nix", "python", "scss",
            "sql", "ssh_config", "toml", "typescript", "vim", "vimdoc",
            "xml", "yaml",
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("me.treesitter", { clear = true }),
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
                if lang and vim.treesitter.language.add(lang) then
                    vim.treesitter.start(args.buf, lang)
                end
            end,
        })

    end,
}
