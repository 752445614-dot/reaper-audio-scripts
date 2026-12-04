local count=reaper.CountSelectedMediaItems(0)
if count==0 then return end

reaper.ClearConsole()

for i =0, count-1 do

local item=reaper.GetSelectedMediaItem(0,i)
local take=reaper.GetActiveTake(item)

local name="空片段"
if take ~=nil then
name =reaper.GetTakeName(take)
end

local pos=reaper.GetMediaItemInfo_Value(item, "D_POSITION")
local len=reaper.GetMediaItemInfo_Value(item,"D_LENGTH")

local info =string.format("%d. %s |开始：%.2fs|时长：%2fs\n",i+1,name,pos,len)
reaper.ShowConsoleMsg(info)

end
