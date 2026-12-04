local count =reaper.CountSelectedTracks(0)
if cout==0 then return end


for i =0,count-1 do
local track =reaper.GetSelectedTrack(0,i)
reaper.SetMediaTrackInfo_Value(track,"D_VOL",1)
end
