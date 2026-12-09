return {
    'mrjones2014/smart-splits.nvim',
    tag = 'v2.1.1-final', -- last v2 release; v3 is a breaking rewrite
    lazy = false,
    init = function()
        vim.opt.splitbelow = true
        vim.opt.splitright = true
    end,
    opts = {
        at_edge = 'stop',
        multiplexer_integration = 'wezterm',
        cursor_follows_swapped_bufs = true,
    },
    -- keys is a plain list: lazy creates the mappings for you
    keys = {
        -- resize with Alt (matches resize = 'META' in .wezterm.lua)
        { '<A-h>',             function() require('smart-splits').resize_left() end,       desc = 'Resize left' },
        { '<A-j>',             function() require('smart-splits').resize_down() end,       desc = 'Resize down' },
        { '<A-k>',             function() require('smart-splits').resize_up() end,         desc = 'Resize up' },
        { '<A-l>',             function() require('smart-splits').resize_right() end,      desc = 'Resize right' },
        -- move with Ctrl (matches move = 'CTRL' in .wezterm.lua)
        { '<C-h>',             function() require('smart-splits').move_cursor_left() end,  desc = 'Move left' },
        { '<C-j>',             function() require('smart-splits').move_cursor_down() end,  desc = 'Move down' },
        { '<C-k>',             function() require('smart-splits').move_cursor_up() end,    desc = 'Move up' },
        { '<C-l>',             function() require('smart-splits').move_cursor_right() end, desc = 'Move right' },
        -- swap buffers between windows
        { '<leader><leader>h', function() require('smart-splits').swap_buf_left() end,     desc = 'Swap left' },
        { '<leader><leader>j', function() require('smart-splits').swap_buf_down() end,     desc = 'Swap down' },
        { '<leader><leader>k', function() require('smart-splits').swap_buf_up() end,       desc = 'Swap up' },
        { '<leader><leader>l', function() require('smart-splits').swap_buf_right() end,    desc = 'Swap right' },
        -- create splits
        { '<leader>sv',        '<cmd>vsplit<cr>',                                          desc = 'Vertical split' },
        { '<leader>sh',        '<cmd>split<cr>',                                           desc = 'Horizontal split' },
    },
}
