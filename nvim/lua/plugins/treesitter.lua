return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local parsers = {
                "c",
                "cpp",
                "lua",
                "vim",
                "vimdoc",
                "bash",
                "rust",
                "ron",
                "toml",
                "json",
                "yaml",
                "markdown",
                "markdown_inline",
                "python",
            }

            require("nvim-treesitter").install(parsers)

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
}
