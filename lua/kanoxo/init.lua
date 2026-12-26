local palette = require("kanoxo.palette")
local spec = require("kanoxo.spec")

local M = {}

M.config = {
  variant = "wave",
  transparent = false,
  dimInactive = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
  },
  overrides = {},
  on_highlights = nil,
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

local function apply_transparent(p)
  return vim.tbl_extend("force", p, {
    bg = "NONE",
    bg_dim = "NONE",
    bg_dark = "NONE",
    bg_float = "NONE",
    bg_menu = "NONE",
  })
end

local function osc11_reply(hex)
  local r = tonumber(hex:sub(2, 3), 16)
  local g = tonumber(hex:sub(4, 5), 16)
  local b = tonumber(hex:sub(6, 7), 16)
  return string.format("\27]11;rgb:%02x%02x/%02x%02x/%02x%02x\007", r, r, g, g, b, b)
end

function M.load(variant)
  variant = variant or M.config.variant
  M.config.variant = variant
  local p = palette[variant]
  if not p then
    vim.notify("kanoxo: unknown variant '" .. variant .. "'. Use 'wave' or 'dragon'.", vim.log.levels.ERROR)
    return
  end
  local bg_hex = p.bg

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "kanoxo_" .. variant

  if M.config.transparent then
    p = apply_transparent(p)
  end

  local s = spec.get(p)
  require("kanoxo.theme").apply(s, M.config)

  if M.config.terminal_colors then
    for i = 0, 15 do
      vim.g["terminal_color_" .. i] = s.terminal[i]
    end
    -- With transparent=true, Normal has no bg, so Neovim answers OSC 11
    -- background queries from :terminal children with black. Palette-reading
    -- programs (e.g. opencode's "system" theme) then derive wrong colors
    -- inside Neovim terminals. Answer with the real palette bg ourselves.
    local group = vim.api.nvim_create_augroup("kanoxo_terminal_queries", { clear = true })
    vim.api.nvim_create_autocmd("TermRequest", {
      group = group,
      desc = "kanoxo: answer OSC 11 background queries with palette bg",
      callback = function(ev)
        local seq = ev.data.sequence
        if seq:match("^\27%]11;") and seq:find("?", 1, true) then
          local ok, job = pcall(vim.api.nvim_buf_get_var, ev.buf, "terminal_job_id")
          if ok then
            vim.fn.chansend(job, osc11_reply(bg_hex))
          end
        end
      end,
    })
  end
end

return M
