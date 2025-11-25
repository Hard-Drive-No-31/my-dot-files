local colors = {
    bone        = "#E0C0A0",
    softbone    = "#C0C0A0",
    olive       = "#808060",
    ashyellow   = "#A0A080",
    black       = "#000000",
    shadow      = "#202020",
    teal        = "#304860",
    brightbone  = "#F0D8B8",
    red         = "#C07C60",
    dimred      = "#705C60",
    cyan        = "#608080",
}

local theme = {}

function theme.setup()
    vim.cmd("highlight clear")
    vim.cmd("set termguicolors")
    if vim.g.colors_name then
        vim.cmd("hi clear")
    end
    vim.g.colors_name = "gashadokuro"

    local function hi(group, opts)
        vim.api.nvim_set_hl(0, group, opts)
    end

    -- UI
    hi("Normal",        { fg = colors.bone,  bg = colors.black })
    hi("NormalFloat",   { fg = colors.bone,  bg = colors.shadow })
    hi("FloatBorder",   { fg = colors.teal,  bg = colors.shadow })

    hi("CursorLine",    { bg = colors.shadow })
    hi("CursorColumn",  { bg = colors.shadow })
    hi("CursorLineNr",  { fg = colors.brightbone })

    hi("LineNr",        { fg = colors.olive })
    hi("Visual",        { bg = colors.teal })
    hi("Search",        { bg = colors.ashyellow, fg = colors.black })
    hi("IncSearch",     { bg = colors.red, fg = colors.black })

    hi("StatusLine",    { fg = colors.bone, bg = colors.shadow })
    hi("StatusLineNC",  { fg = colors.olive, bg = colors.black })

    hi("VertSplit",     { fg = colors.shadow })
    hi("WinSeparator",  { fg = colors.shadow })

    -- Syntax
    hi("Comment",       { fg = colors.olive, italic = true })
    hi("Keyword",       { fg = colors.teal })
    hi("Identifier",    { fg = colors.bone })
    hi("Function",      { fg = colors.brightbone })
    hi("String",        { fg = colors.ashyellow })
    hi("Number",        { fg = colors.red })
    hi("Constant",      { fg = colors.dimred })
    hi("Type",          { fg = colors.softbone })
    hi("Boolean",       { fg = colors.red })
    hi("Operator",      { fg = colors.bone })

    -- Diagnostics
    hi("DiagnosticError", { fg = colors.red })
    hi("DiagnosticWarn",  { fg = colors.ashyellow })
    hi("DiagnosticInfo",  { fg = colors.cyan })
    hi("DiagnosticHint",  { fg = colors.softbone })

    -- Treesitter overrides
    hi("@comment",  { fg = colors.olive })
    hi("@keyword",  { fg = colors.teal })
    hi("@string",   { fg = colors.ashyellow })
    hi("@function", { fg = colors.brightbone })
    hi("@type",     { fg = colors.softbone })
    hi("@variable", { fg = colors.bone })
    hi("@constant", { fg = colors.dimred })

    -- Popup menus
    hi("Pmenu",       { bg = colors.shadow, fg = colors.bone })
    hi("PmenuSel",    { bg = colors.teal, fg = colors.brightbone })
    hi("PmenuSbar",   { bg = colors.black })
    hi("PmenuThumb",  { bg = colors.shadow })

    -- Git
    hi("DiffAdd",    { bg = "#203020" })
    hi("DiffChange", { bg = "#302020" })
    hi("DiffDelete", { bg = "#402020" })
end

return theme

