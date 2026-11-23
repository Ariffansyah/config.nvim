-- Custom Base16 colorscheme - matches Waywallen "Minecraft Japanese Cabin" + Noctalia "Minecraft Cabin" palette
-- (~/.config/noctalia/palettes/Minecraft Cabin.json); block names in comments
local colors = {
  base00 = "#10151d", -- Background - night lake
  base01 = "#1d2533", -- Lighter bg - deepslate
  base02 = "#3b3550", -- Selection - dusk lavender
  base03 = "#6b7289", -- Comments - stone
  base04 = "#b9aec4", -- Muted fg - mist
  base05 = "#ebe3e8", -- Foreground - clouds
  base06 = "#d8cfdc", -- Light fg
  base07 = "#fbf5f3", -- Bright white - snow
  base08 = "#e06c5a", -- Red - redstone / boat
  base09 = "#f0a070", -- Orange - copper
  base0A = "#f2bc6b", -- Yellow - lantern
  base0B = "#9ccf6e", -- Keywords - grass
  base0C = "#f2a7d8", -- Functions / main accent - cherry leaves
  base0D = "#6f9be0", -- Types - water
  base0E = "#72d6c9", -- Operators - diamond
  base0F = "#b07a52", -- Brown - oak planks
}

vim.g.colors_name = "base16"

-- Terminal colors - same as Noctalia palette / ghostty
local terminal_ansi_colors = {
  "#1d2533", -- black (deepslate)
  "#e06c5a", -- red (redstone)
  "#8fc46a", -- green (grass)
  "#f2bc6b", -- yellow (lantern)
  "#6f9be0", -- blue (water)
  "#e79ad0", -- magenta (cherry)
  "#72d6c9", -- cyan (diamond)
  "#d8cfdc", -- white (mist)
  "#6b7289", -- bright black (stone)
  "#ff8a78", -- bright red
  "#b5e08a", -- bright green (lime)
  "#ffd88a", -- bright yellow (gold)
  "#9cc0ff", -- bright blue
  "#ffbde8", -- bright magenta (petals)
  "#9cf0e4", -- bright cyan
  "#fbf5f3", -- bright white (snow)
}

for i, color in ipairs(terminal_ansi_colors) do
  vim.g["terminal_color_" .. (i - 1)] = color
end

vim.cmd("highlight clear")

local highlights = {
  -- Base colors
  Normal = { bg = colors.base00, fg = colors.base05 },
  NormalFloat = { bg = colors.base00, fg = colors.base05 },
  FloatBorder = { fg = colors.base0B, bg = colors.base00 },
  CursorLine = { bg = colors.base01 },
  Visual = { bg = colors.base02, fg = colors.base05 },

  -- LSP Diagnostics
  DiagnosticError = { fg = colors.base08, bold = true },
  DiagnosticWarn = { fg = colors.base0A, bold = true },
  DiagnosticInfo = { fg = colors.base05 },
  DiagnosticHint = { fg = colors.base04 },
  DiagnosticUnderlineError = { undercurl = true, sp = colors.base08 },
  DiagnosticUnderlineWarn = { undercurl = true, sp = colors.base0A },

  -- Statusline / Bottom Bar (Separation from code)
  StatusLine = { fg = colors.base05, bg = colors.base01 }, -- Light bg for contrast
  StatusLineNC = { fg = colors.base03, bg = colors.base01 }, -- Inactive bar
  MsgArea = { fg = colors.base05, bg = colors.base00 }, -- Command area contrast
  ModeMsg = { fg = colors.base0B, bold = true }, -- "INSERT" / "NORMAL" text

  -- Neo-tree / Sidebars
  NeoTreeNormal = { bg = colors.base00 },
  NeoTreeNormalNC = { bg = colors.base00 },

  -- Generic UI elements
  Directory = { fg = colors.base0C, bold = true },
  SpecialKey = { fg = colors.base0C },
  Title = { fg = colors.base0C, bold = true },
  Keyword = { fg = colors.base0B },
  Identifier = { fg = colors.base0C },
  Function = { fg = colors.base0C },
  Statement = { fg = colors.base0B },
  PreProc = { fg = colors.base0C },
  Operator = { fg = colors.base0E },

  -- Telescope
  TelescopeNormal = { fg = colors.base0C },
  TelescopeBorder = { fg = colors.base0C },
  TelescopePromptPrefix = { fg = colors.base0C },
  TelescopePromptNormal = { fg = colors.base0C },
  TelescopePromptBorder = { fg = colors.base0C },
  TelescopeSelection = { fg = colors.base0C, bg = colors.base02, bold = true },
  TelescopeSelectionCaret = { fg = colors.base0C },
  TelescopeMatching = { fg = colors.base0C, bold = true },

  -- LazyVim specific
  LazyH1 = { fg = colors.base0C, bold = true },
  LazyH2 = { fg = colors.base0C, bold = true },
  LazyButton = { fg = colors.base0C },
  LazyButtonActive = { fg = colors.base0C, bold = true },
  LazyComment = { fg = colors.base03 },

  -- Scrollbar and UI elements
  Cursor = { bg = colors.base0C, fg = colors.base00 },
  TermCursorNC = { bg = colors.base0C },
}

for group, opts in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- Transparent background (lives here so :colorscheme re-applies it)
for _, group in ipairs({
  "Normal",
  "NormalFloat",
  "NormalNC",
  "FloatBorder",
  "Pmenu",
  "Terminal",
  "EndOfBuffer",
  "FoldColumn",
  "Folded",
  "SignColumn",
  "WhichKeyFloat",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeVertSplit",
  "NeoTreeWinSeparator",
  "NeoTreeEndOfBuffer",
  "NotifyINFOBody",
  "NotifyERRORBody",
  "NotifyWARNBody",
  "NotifyTRACEBody",
  "NotifyDEBUGBody",
  "NotifyINFOTitle",
  "NotifyERRORTitle",
  "NotifyWARNTitle",
  "NotifyTRACETitle",
  "NotifyDEBUGTitle",
  "NotifyINFOBorder",
  "NotifyERRORBorder",
  "NotifyWARNBorder",
  "NotifyTRACEBorder",
  "NotifyDEBUGBorder",
}) do
  vim.api.nvim_set_hl(0, group, { bg = "none" })
end
