

local installed_lsps = {
        "spring-boot-tools",
        "gopls",
        "dockerls",
        "volar",
        "yamlls",
        "tflint",
        "ts_ls",
        "rust_analyzer",
        "taplo",
        "ruff",
        "clangd",
        "pyright",
        "lua_ls",
        "docker_compose_language_service",
        "bashls",
        "cmake",
        "eslint",
        "jdtls",
        "jinja_lsp",
        "jsonls",
        "marksman",
        "terraformls",
}
--
for _, lsp in ipairs(installed_lsps) do
        vim.lsp.enable(lsp)
end

vim.diagnostic.config{ virtual_text=false,  virtual_lines = {
        current_line =true
}}
vim.lsp.inlay_hint.enable(true)
