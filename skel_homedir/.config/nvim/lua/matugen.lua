 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#2c0934',
    base01 = '#3b0c45',
    base02 = '#4a0f57',
    base03 = '#6d6170',
    base04 = '#b5afb6',
    base05 = '#f3f2f3',
    base06 = '#f3f2f3',
    base07 = '#f3f2f3',
    base08 = '#fd4663',
    base09 = '#e98093',
    base0A = '#e980c7',
    base0B = '#d680e9',
    base0C = '#ec92a3',
    base0D = '#dc92ec',
    base0E = '#ec92cf',
    base0F = '#f4bee2',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f3',          bg = '#2c0934' })
  hi('TelescopeBorder',         { fg = '#6d6170',             bg = '#2c0934' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f3',          bg = '#2c0934' })
  hi('TelescopePromptBorder',   { fg = '#6d6170',             bg = '#2c0934' })
  hi('TelescopePromptPrefix',   { fg = '#d680e9',             bg = '#2c0934' })
  hi('TelescopePromptCounter',  { fg = '#b5afb6',  bg = '#2c0934' })
  hi('TelescopePromptTitle',    { fg = '#2c0934',             bg = '#d680e9' })
  hi('TelescopePreviewTitle',   { fg = '#2c0934',             bg = '#e980c7' })
  hi('TelescopeResultsTitle',   { fg = '#2c0934',             bg = '#e98093' })
  hi('TelescopeSelection',      { fg = '#f3f2f3',          bg = '#4a0f57' })
  hi('TelescopeSelectionCaret', { fg = '#d680e9',             bg = '#4a0f57' })
  hi('TelescopeMatching',       { fg = '#d680e9',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f3',          bg = '#2c0934' })
  hi('MiniPickBorder',         { fg = '#6d6170',             bg = '#2c0934' })
  hi('MiniPickPrompt',   { fg = '#f3f2f3',          bg = '#2c0934' })
  hi('MiniPickPromptPrefix',   { fg = '#d680e9',             bg = '#2c0934' })
  hi('MiniPickBorderText',    { fg = '#2c0934',             bg = '#d680e9' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f3',          bg = '#4a0f57' })
  hi('MiniPickPromptCaret', { fg = '#d680e9',             bg = '#4a0f57' })
  hi('MiniPickMatchRanges',       { fg = '#d680e9',             bold = true })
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
