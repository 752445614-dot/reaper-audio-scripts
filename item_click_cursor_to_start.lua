local _, _, section, cmd = reaper.get_action_context()

local last_item = nil
local last_count = -1

local function main()
  local count = reaper.CountSelectedMediaItems(0)
  local item = reaper.GetSelectedMediaItem(0, 0)

  if item ~= last_item or count ~= last_count then
    last_item = item
    last_count = count

    if item and count == 1 then
      local pos = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
      reaper.SetEditCurPos(pos, false, false)
    end
  end

  reaper.defer(main)
end

local function on_exit()
  reaper.SetToggleCommandState(section, cmd, 0)
  reaper.RefreshToolbar2(section, cmd)
end

reaper.SetToggleCommandState(section, cmd, 1)
reaper.RefreshToolbar2(section, cmd)
reaper.atexit(on_exit)

main()
