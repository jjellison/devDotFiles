return {
	{ 'williamboman/mason.nvim', opts = {} },
	{ 'hrsh7th/cmp-nvim-lsp', opts = {}},
    { 'folke/lazydev.nvim', ft = 'lua', opts = {} },
    { 'j-hui/fidget.nvim',       opts = {} },
    {
        'L3MON4D3/LuaSnip',
        keys = {
            { '<C-l>', function() require('luasnip').jump(1) end,  mode = { 'i', 's' }, desc = 'Snippet: next stop' },
            { '<C-j>', function() require('luasnip').jump(-1) end, mode = { 'i', 's' }, desc = 'Snippet: previous stop' },
        },
    },
    {
        'neovim/nvim-lspconfig',
        dependencies = { 'hrsh7th/cmp-nvim-lsp' },
        config = function()
            -- '*' applies to every server, at the lowest priority in the merge
            vim.lsp.config('*', {
                capabilities = require('cmp_nvim_lsp').default_capabilities(),
            })
            vim.lsp.config('clangd', {
                cmd = {
                    'clangd',
                    '--offset-encoding=utf-16',
                },
            })
        end,
    },
    {
      'williamboman/mason-lspconfig.nvim',
      dependencies = { 'williamboman/mason.nvim' },
      opts = {
        ensure_installed = { 'clangd', 'lua_ls' },
      },
    },
	{
		'hrsh7th/nvim-cmp',
            dependencies = {
              'L3MON4D3/LuaSnip',
              'hrsh7th/cmp-nvim-lsp',
              'hrsh7th/cmp-path',
              'saadparwaiz1/cmp_luasnip',
            },
		opts = function()
			local cmp = require('cmp')
			local kind_icons = {
				Text = "",
				Method = "󰆧",
				Function = "󰊕",
				Constructor = "",
				Field = "󰇽",
				Variable = "󰂡",
				Class = "󰠱",
				Interface = "",
				Module = "",
				Property = "󰜢",
				Unit = "",
				Value = "󰎠",
				Enum = "",
				Keyword = "󰌋",
				Snippet = "",
				Color = "󰏘",
				File = "󰈙",
				Reference = "",
				Folder = "󰉋",
				EnumMember = "",
				Constant = "󰏿",
				Struct = "",
				Event = "",
				Operator = "󰆕",
				TypeParameter = "󰅲",
			}

			return {
                completion = { completeopt = 'menu,menuone,noinsert' },
                mapping = cmp.mapping.preset.insert({
                    ['<C-Space>'] = cmp.mapping.complete(),
                }),
                snippet = {
					expand = function(args)
						require('luasnip').lsp_expand(args.body)
                    end
                },
                sources = {
                    { name = 'nvim_lsp' },
                    { name = 'luasnip' },
                    { name = 'path' },
                },
				window = {
					completion = {
						col_offset = -3,
						side_padding = 0
					}
				},
				formatting = {
					fields = { 'kind', 'abbr', 'menu' },
					format = function(entry, vim_item)
						vim_item.kind = " " .. kind_icons[vim_item.kind] .. " "
						vim_item.menu = ({
							buffer = "[Buffer]",
                            nvim_lsp = "[LSP]",
                            luasnip = "[LuaSnip]",
                            path = "[Path]",
							nvim_lua = "[Lua]",
							latex_symbols = "[LaTeX]",
						})[entry.source.name]
						return vim_item
					end
				},
                experimental = {
                    ghost_text = true
                },
			}
		end
	}
}
