 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#141c29',
    base01 = '#1b2537',
    base02 = '#212e45',
    base03 = '#616771',
    base04 = '#afb2b6',
    base05 = '#f2f2f3',
    base06 = '#f2f2f3',
    base07 = '#f2f2f3',
    base08 = '#fd4663',
    base09 = '#a666cc',
    base0A = '#d6775c',
    base0B = '#6796e4',
    base0C = '#ca96e9',
    base0D = '#93b4ec',
    base0E = '#e9a896',
    base0F = '#f4cabe',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f2f3',          bg = '#141c29' })
  hi('TelescopeBorder',         { fg = '#616771',             bg = '#141c29' })
  hi('TelescopePromptNormal',   { fg = '#f2f2f3',          bg = '#141c29' })
  hi('TelescopePromptBorder',   { fg = '#616771',             bg = '#141c29' })
  hi('TelescopePromptPrefix',   { fg = '#6796e4',             bg = '#141c29' })
  hi('TelescopePromptCounter',  { fg = '#afb2b6',  bg = '#141c29' })
  hi('TelescopePromptTitle',    { fg = '#141c29',             bg = '#6796e4' })
  hi('TelescopePreviewTitle',   { fg = '#141c29',             bg = '#d6775c' })
  hi('TelescopeResultsTitle',   { fg = '#141c29',             bg = '#a666cc' })
  hi('TelescopeSelection',      { fg = '#f2f2f3',          bg = '#212e45' })
  hi('TelescopeSelectionCaret', { fg = '#6796e4',             bg = '#212e45' })
  hi('TelescopeMatching',       { fg = '#6796e4',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f2f3',          bg = '#141c29' })
  hi('MiniPickBorder',         { fg = '#616771',             bg = '#141c29' })
  hi('MiniPickPrompt',   { fg = '#f2f2f3',          bg = '#141c29' })
  hi('MiniPickPromptPrefix',   { fg = '#6796e4',             bg = '#141c29' })
  hi('MiniPickBorderText',    { fg = '#141c29',             bg = '#6796e4' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f2f3',          bg = '#212e45' })
  hi('MiniPickPromptCaret', { fg = '#6796e4',             bg = '#212e45' })
  hi('MiniPickMatchRanges',       { fg = '#6796e4',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
