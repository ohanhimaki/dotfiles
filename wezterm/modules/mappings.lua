local wezterm = require("wezterm")
local act = wezterm.action
local user_config = require("config")

-- Windows maps Finnish Ö to VK_OEM_3, which WezTerm calls Grave.
local finnish_o = wezterm.target_triple:find("windows") and "phys:Grave" or "phys:Semicolon"

local keys = {
	{ key = finnish_o, mods = "ALT", action = act.SendString("[") },
	{ key = "phys:Quote", mods = "ALT", action = act.SendString("]") },
	{ key = finnish_o, mods = "ALT|SHIFT", action = act.SendString("{") },
	{ key = "phys:Quote", mods = "ALT|SHIFT", action = act.SendString("}") },
	-- Let terminal apps receive Ctrl+L instead of opening the debug overlay.
	{
		key = "L",
		mods = "CTRL",
		action = act.DisableDefaultAssignment,
	},
	{
		key = "w",
		mods = "CMD",
		action = act.CloseCurrentPane({ confirm = true }),
	},
	-- Send ESC+CR for Shift+Enter, same as Windows Terminal config.
	-- Plain "\n" does not survive herdr; ESC+CR does.
	{
		key = "Enter",
		mods = "SHIFT",
		action = act.SendString("\x1b\r"),
	},

	-- activate resize mode
	{
		key = "r",
		mods = "LEADER",
		action = act.ActivateKeyTable({
			name = "resize_pane",
			one_shot = false,
		}),
	},

	-- focus panes
	{
		key = "h",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Left"),
	},
	{
		key = "l",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Right"),
	},
	{
		key = "k",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Up"),
	},
	{
		key = "j",
		mods = "LEADER",
		action = act.ActivatePaneDirection("Down"),
	},

	-- add new panes
	{
		key = "D",
		mods = "LEADER",
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "d",
		mods = "LEADER",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "s",
		mods = "LEADER",
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "v",
		mods = "LEADER",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	-- show launcher menu
	{
		key = "p",
		mods = "LEADER",
		action = act.ShowLauncher,
	},
	-- toggle opacity
	{
		key = "o",
		mods = "LEADER",
		action = wezterm.action_callback(function(window, _pane)
			local overrides = window:get_config_overrides() or {}
			if (overrides.window_background_opacity or user_config.opacity.default) == user_config.opacity.opaque then
				overrides.window_background_opacity = user_config.opacity.transparent
			else
				overrides.window_background_opacity = user_config.opacity.opaque
			end
			window:set_config_overrides(overrides)
		end),
	},

	-- Workspace management
	-- Show workspace switcher
	{
		key = "t",
		mods = "LEADER",
		action = act.ShowLauncherArgs({ flags = "FUZZY|WORKSPACES" }),
	},
	-- Prompt for workspace name to switch to or create
	{
		key = "n",
		mods = "LEADER",
		action = act.PromptInputLine({
			description = wezterm.format({
				{ Attribute = { Intensity = "Bold" } },
				{ Foreground = { AnsiColor = "Fuchsia" } },
				{ Text = "Enter name for new workspace" },
			}),
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					window:perform_action(
						act.SwitchToWorkspace({
							name = line,
						}),
						pane
					)
				end
			end),
		}),
	},
	-- Rename current workspace
	{
		key = "R",
		mods = "LEADER|SHIFT",
		action = act.PromptInputLine({
			description = "Rename workspace:",
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					wezterm.mux.rename_workspace(
						wezterm.mux.get_active_workspace(),
						line
					)
				end
			end),
		}),
	},
}

for i = 1, 9 do
	table.insert(keys, {
		key = tostring(i),
		mods = "LEADER",
		action = act.ActivateTab(i - 1),
	})
end

return {
	leader = { key = "a", mods = "CTRL" },
	keys = keys,

	key_tables = {
		resize_pane = {
			{ key = "LeftArrow", action = act.AdjustPaneSize({ "Left", 5 }) },
			{ key = "h", action = act.AdjustPaneSize({ "Left", 5 }) },

			{ key = "RightArrow", action = act.AdjustPaneSize({ "Right", 5 }) },
			{ key = "l", action = act.AdjustPaneSize({ "Right", 5 }) },

			{ key = "UpArrow", action = act.AdjustPaneSize({ "Up", 2 }) },
			{ key = "k", action = act.AdjustPaneSize({ "Up", 2 }) },

			{ key = "DownArrow", action = act.AdjustPaneSize({ "Down", 2 }) },
			{ key = "j", action = act.AdjustPaneSize({ "Down", 2 }) },

			{ key = "Escape", action = "PopKeyTable" },
		},
	},
}
