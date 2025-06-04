
-- local lsp_zero = require('lsp-zero')


-- return lsp_zero.nvim_lua_ls()


return {
settings = {
    Lua = {
      -- Disable telemetry
      telemetry = {enable = false},
      runtime = {
        -- Tell the language server which version of Lua you're using
        -- (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT',
        -- path = runtime_path,
      },
      diagnostics = {
        -- Get the language server to recognize the `vim` global
        globals = {'vim'}
      },
      workspace = {
        checkThirdParty = false,
        library = {
          -- Make the server aware of Neovim runtime files
          vim.env.VIMRUNTIME,
          '${3rd}/luv/library'
        }
      }
    }
  }
}
