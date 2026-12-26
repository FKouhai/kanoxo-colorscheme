local M = {}

-- wave: palette blend — accents moved 35% toward Oxocarbon counterparts
-- (HSLuv blend-hex), backgrounds/grays only 15% (35% warmed slate to mauve);
-- warm fg and orange/yellow held.
M.wave = {
  -- backgrounds (dark < dim < bg < float; slate lightly desaturated)
  bg       = "#1f1d23",
  bg_dim   = "#17161a",
  bg_dark  = "#111013",
  bg_sel   = "#31293b",
  bg_float = "#2a2538",
  bg_menu  = "#1b191f",
  border   = "#483d55",
  -- foregrounds (warm Kanagawa fuji held, comment grays blended toward neutral)
  fg       = "#dcd7ba",
  fg_dim   = "#c8c4a0",
  fg_dark  = "#7e718b",
  comment  = "#9487a2",
  operator = "#a59bb1",
  none     = "NONE",
  -- accents (blended toward verbatim Oxocarbon dark; orange/yellow held)
  red      = "#e84c7b",
  orange   = "#e89060",
  yellow   = "#d9a656",
  green    = "#54bf6c",
  teal     = "#3ed4cf",
  blue     = "#7daaff",
  purple   = "#b58ff6",
  pink     = "#eb91b5",
  -- bright variants (lighter versions for terminal)
  red_br   = "#f66a95",
  green_br = "#62cf7b",
  yellow_br= "#e8bc6a",
  blue_br  = "#92c3ff",
  purple_br= "#c29afa",
  teal_br  = "#55ded8",
  white    = "#dcd7ba",
  black    = "#111013",
  -- tinted diff backgrounds (blended toward Oxocarbon)
  diff_add_bg    = "#192f29",
  diff_change_bg = "#441f24",
  diff_delete_bg = "#361f23",
}

-- dragon: Kanagawa-led — warm umber backgrounds, muted earthy accents.
M.dragon = {
  -- backgrounds (dark < dim < bg < float; warm stone)
  bg       = "#181616",
  bg_dim   = "#131111",
  bg_dark  = "#0e0c0c",
  bg_sel   = "#2d2a2a",
  bg_float = "#221e1e",
  bg_menu  = "#1b1919",
  border   = "#453b3b",
  -- foregrounds (warm stone comment for contrast)
  fg       = "#cac8c0",
  fg_dim   = "#b8b4ac",
  fg_dark  = "#7c6c6c",
  comment  = "#8c7d7d",
  operator = "#948888",
  none     = "NONE",
  -- accents (muted, Kanagawa earth; cool trio blended 15% toward Oxocarbon)
  red      = "#c07070",
  orange   = "#c08a5e",
  yellow   = "#c4a882",
  green    = "#8aaa8a",
  teal     = "#6ea396",
  blue     = "#83a5c4",
  purple   = "#a18fcd",
  pink     = "#c1949c",
  -- bright variants (lighter versions for terminal)
  red_br   = "#d48888",
  green_br = "#a3bfa3",
  yellow_br= "#d8bc98",
  blue_br  = "#9ebbd5",
  purple_br= "#b4a4da",
  teal_br  = "#84bbad",
  white    = "#cac8c0",
  black    = "#0e0c0c",
  -- tinted diff backgrounds
  diff_add_bg    = "#1d2a22",
  diff_change_bg = "#2b2520",
  diff_delete_bg = "#2e2020",
}

return M
