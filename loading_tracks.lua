--ask user for track count 
local ok,input =reaper.GetUserInputs("Create Tracks",1,"Track Count","5")

if not ok then return end

local count =tonumber(input)

if not count or count <=0 or count%1~=0

then reaper.ShowMessageBox("Please enter a positive integer.","Invalid Input",0)

return end

if count >1000 then reaper.ShowMessageBox("Maximum track count is 1000.","Warning",0)

return end


reaper.Undo_BeginBlock()

for i =1,count do

local trackIndex=reaper.CountTracks(0)

reaper.InsertTrackAtIndex(trackIndex,true)

end

reaper.TrackList_AdjustWindows(false)

reaper.UpdateArrange()


reaper.Undo_EndBlock("Create"..count.."tracks",-1)
