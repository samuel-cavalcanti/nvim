local schemastore = require('schemastore')
local lspconfig = require('lspconfig')
local mason_lspconfig = require('mason-lspconfig')


local function jsonls_handler()
        lspconfig.jsonls.setup {
                settings = {
                        json = {
                                schemas = schemastore.json.schemas(),
                                validate = { enable = true },
                        },
                },
        }
end

local function yamlls_handler()
        lspconfig.yamlls.setup {
                settings = {
                        yaml = {
                                schemaStore = {
                                        -- You must disable built-in schemaStore support if you want to use
                                        -- this plugin and its advanced options like `ignore`.
                                        enable = false,
                                        -- Avoid TypeError: Cannot read properties of undefined (reading 'length')
                                        url = "",
                                },
                                schemas = require('schemastore').yaml.schemas(),
                        },
                },
        }
end

require('mason').setup()

mason_lspconfig.setup {
        automatic_enable = {
                exclude = {
                        -- BUG: 'mrcjkb/rustaceanvim' also enables the lsp
                        'rust_analyzer',
                        'jdtls',
                }
        },
        handlers = {
                jsonls = jsonls_handler,
                yamlls = yamlls_handler,
        }
}
