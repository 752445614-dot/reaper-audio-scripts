reaper.ShowConsoleMsg("hello Reaper Lua!\n")
local trackCount = reaper.CountTracks(0)

reaper.ShowConsoleMsg("Track count:"..trackCount.."\n")

local selectedCount = reaper.CountSelectedTracks(0)
reaper.ShowConsoleMsg("Selected tracks:"..selectedCount.."\n")