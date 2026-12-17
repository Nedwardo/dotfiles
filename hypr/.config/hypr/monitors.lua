local TOTAL_WORKSPACES = 10
local last_layout

local function ordered_monitors()
	local monitors = {}
	for _, monitor in ipairs(hl.get_monitors() or {}) do
		if not monitor.is_mirror then
			monitors[#monitors + 1] = monitor
		end
	end
	table.sort(monitors, function(first, second)
		if first.x ~= second.x then
			return first.x < second.x
		end
		return first.y < second.y
	end)
	return monitors
end

local function target_monitor(workspace_id, monitors)
	return monitors[(workspace_id - 1) % #monitors + 1].name
end

local function place_workspace(workspace, monitors)
	local workspace_id = tonumber(workspace.id)
	if not workspace_id or workspace_id < 1 then
		return
	end
	local wanted_monitor = target_monitor(workspace_id, monitors)
	local current_monitor = workspace.monitor and workspace.monitor.name
	if current_monitor ~= wanted_monitor then
		hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(workspace_id), monitor = wanted_monitor }))
	end
end

local function distribute()
	local monitors = ordered_monitors()

	local names = {}
	for index, monitor in ipairs(monitors) do
		names[index] = monitor.name
	end
	local layout = table.concat(names, ",")
	if layout == last_layout then
		return
	end
	last_layout = layout

	if #monitors < 2 then
		return
	end

	for workspace_id = 1, TOTAL_WORKSPACES do
		hl.workspace_rule({
			workspace = tostring(workspace_id),
			monitor = target_monitor(workspace_id, monitors),
			default = workspace_id <= #monitors,
		})
	end

	for _, workspace in ipairs(hl.get_workspaces() or {}) do
		place_workspace(workspace, monitors)
	end
end

local function on_workspace_created(workspace)
	local monitors = ordered_monitors()
	if #monitors < 2 then
		return
	end
	place_workspace(workspace, monitors)
end

distribute()
hl.on("monitor.layout_changed", distribute)
hl.on("workspace.created", on_workspace_created)
