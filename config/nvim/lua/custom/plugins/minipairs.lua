-- mini.pairs: auto-insert closing brackets/quotes
-- Part of mini.nvim, which is already installed by kickstart Section 4.
-- No vim.pack.add needed here; just activate the module.
--
-- The only non-default in this config is disabling backtick auto-pair
-- (avoids conflicts with markdown code fences). Every other mapping value
-- below matches mini.pairs' defaults and is kept explicit for reference.

require('mini.pairs').setup {
  -- In which modes mappings from this `config` should be created
  modes = { insert = true, command = false, terminal = false },

  -- Global mappings. Each right hand side is a pair info table with:
  -- - action: 'open' | 'close' | 'closeopen'
  -- - pair:   two-character pair string
  -- See :help MiniPairs.map for the full spec.
  mappings = {
    ['('] = { action = 'open',      pair = '()', neigh_pattern = '[^\\].' },
    ['['] = { action = 'open',      pair = '[]', neigh_pattern = '[^\\].' },
    ['{'] = { action = 'open',      pair = '{}', neigh_pattern = '[^\\].' },

    [')'] = { action = 'close',     pair = '()', neigh_pattern = '[^\\].' },
    [']'] = { action = 'close',     pair = '[]', neigh_pattern = '[^\\].' },
    ['}'] = { action = 'close',     pair = '{}', neigh_pattern = '[^\\].' },

    ['"'] = { action = 'closeopen', pair = '""', neigh_pattern = '[^\\].',  register = { cr = false } },
    ["'"] = { action = 'closeopen', pair = "''", neigh_pattern = '[^%a\\].', register = { cr = false } },

    -- Disable backtick auto-pairing to avoid clashing with markdown code fences.
    ['`'] = false,
  },
}
