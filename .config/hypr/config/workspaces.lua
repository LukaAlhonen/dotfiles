-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Add your workspace rules here. Increment the workspace number as you go. Do not have duplicate workspaces.

-- Integrated monitor (MONITOR1)
hl.workspace_rule({ workspace = "4", monitor = MONITOR1, persistent = true })
hl.workspace_rule({ workspace = "5", monitor = MONITOR1, persistent = true })
hl.workspace_rule({ workspace = "6", monitor = MONITOR1, persistent = true })

-- External monitor (MONITOR2)
hl.workspace_rule({ workspace = "1", monitor = MONITOR2, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = MONITOR2, persistent = true })
hl.workspace_rule({ workspace = "3", monitor = MONITOR2, persistent = true })

-- For other layouts such as scrolling, see example below
-- hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true, layout = scroling })

-- workspace=1, monitor:DP-1, persistent:true
-- workspace=2, monitor:DP-1, persistent:true
-- workspace=3, monitor:DP-1, persistent:true
-- workspace=4, monitor:eDP-1, persistent:true
-- workspace=5, monitor:eDP-1, persistent:true
-- workspace=6, monitor:eDP-1, persistent:true
