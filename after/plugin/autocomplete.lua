require('luasnip.loaders.from_vscode').lazy_load()
require('luasnip.loaders.from_vscode').lazy_load { paths = { "./snippets" } }
require('luasnip').config.setup {}
local cmp = require('cmp')

local function tab_complete(select_opts)
        -- https://github.com/VonHeikemen/lsp-zero.nvim/blob/d502a22640d0ff4752547c6d71f117a1bb2bb653/lua/lsp-zero/cmp-mapping.lua#L28
        return cmp.mapping(function(fallback)
                local col = vim.fn.col('.') - 1

                if cmp.visible() then
                        cmp.select_next_item(select_opts)
                elseif col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') then
                        fallback()
                else
                        cmp.complete()
                end
        end, { 'i', 's' })
end


local function format(opts)
        -- https://github.com/VonHeikemen/lsp-zero.nvim/blob/d502a22640d0ff4752547c6d71f117a1bb2bb653/lua/lsp-zero/cmp.lua#L15
        opts = opts or {}
        local maxwidth = opts.max_width or false

        local details = type(opts.details) == 'boolean' and opts.details or false

        local fields = details
            and { 'abbr', 'kind', 'menu' }
            or { 'abbr', 'menu', 'kind' }

        return {
                fields = fields,
                format = function(entry, item)
                        local n = entry.source.name
                        local label = ''

                        if n == 'nvim_lsp' then
                                label = '[LSP]'
                        elseif n == 'nvim_lua' then
                                label = '[nvim]'
                        else
                                label = string.format('[%s]', n)
                        end

                        if details and item.menu ~= nil then
                                item.menu = string.format('%s %s', label, item.menu)
                        else
                                item.menu = label
                        end

                        if maxwidth and #item.abbr > maxwidth then
                                local last = item.kind == 'Snippet' and '~' or ''
                                item.abbr = string.format(
                                        '%s %s',
                                        string.sub(item.abbr, 1, maxwidth),
                                        last
                                )
                        end

                        return item
                end,
        }
end


cmp.setup({
        sources = {
                { name = 'nvim_lua' },
                { name = 'nvim_lsp' },
                { name = 'luasnip' },
                { name = 'spell',   keyword_length = 5 },
                { name = 'path' },
                { name = 'buffer',  keyword_length = 5 },
        },
        window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
                ['<C-Space>'] = cmp.mapping.complete(),
                ['<Tab>'] = tab_complete(),
                ['<CR>'] = cmp.mapping.confirm({ select = false }),
                ['<S-Tab>'] = cmp.mapping.select_prev_item({ behavior = 'select' }),
                -- ['<C-f>'] = cmp_action.luasnip_jump_forward(),
                -- ['<C-b>'] = cmp_action.luasnip_jump_backward(),
        }),
        formatting = format(),

})

-- Set configuration for specific filetype.
cmp.setup.filetype('gitcommit', {
        sources = cmp.config.sources({
                { name = 'git' }, -- You can specify the `git` source if [you were installed it](https://github.com/petertriho/cmp-git).
        }, {
                { name = 'buffer' },
        })
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
                { name = 'buffer' }
        }
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({
                { name = 'path' }
        }, {
                { name = 'cmdline' }
        })
})
