-- Only marks client render objects. Never replace sprites or write to the world.
local salt = {Lavender=1,Citrus=2,Floral=3,Forest=4,Herb=5,Rose=6}
local function api()
    local a=Viewpoint and Viewpoint.Addons and Viewpoint.Addons["twzzz.visuals"]
    return a and a.Visuals
end
local failed=false
local function mark(obj,k)
    if failed or not obj then return end
    local v=api()
    if not v or not v.mark then return end
    local ok,err=pcall(v.mark,obj,k)
    if not ok then
        failed=true
        print("[TWVisuals] mark failed "..tostring(err))
    end
end
local function updateTub(tub)
    local k=0
    if not tub:hasBubbleBath() then k=salt[tub:getWaterData("bathSalt") or false] or 0 end
    mark(tub.tfcObject,k)
    mark(tub.linkedTfcObject,k)
end
local function init()
    print("[TWVisuals] addon available "..tostring(api()~=nil))
    if isClient() then return end
    local ok,T=pcall(require,"TubFluidContainer/TABAS_STubFluidContainer")
    if not ok or not T or not T.setWaterColor or T.twzzzHook then return end
    local original=T.setWaterColor
    T.twzzzHook=true
    T.setWaterColor=function(self,...)
        local result=original(self,...)
        if self.tfcObject then pcall(updateTub,self) end
        return result
    end
end
local function inspect(o)
    if not o or not api() then return end
    if instanceof(o,"IsoMannequin") then
        local name=o:getMannequinScriptName() or ""
        mark(o,string.find(name,"Scarecrow",1,true) and 7 or 0)
    elseif o:getSprite() then
        local name=o:getSprite():getName()
        if name and string.find(name,"tabas_bath_water_01_",1,true)==1 then
            local data=o:getModData()
            if not data.isLinked then
                local bubbles=type(data.bubbleBath)=="number" and data.bubbleBath>getGameTime():getWorldAgeHours()
                local k=bubbles and 0 or (salt[data.bathSalt or false] or 0)
                mark(o,k)
                if data.linkedX and data.linkedY and o:getSquare() then
                    local other=getCell():getGridSquare(data.linkedX,data.linkedY,o:getSquare():getZ())
                    if other then
                        local objects=other:getObjects()
                        for i=0,objects:size()-1 do
                            local link=objects:get(i)
                            local sp=link:getSprite()
                            if sp and string.find(sp:getName() or "","tabas_bath_water_01_",1,true)==1 then
                                mark(link,k)
                            end
                        end
                    end
                end
            end
        end
    end
end
local last,delay=nil,0
local function nearby()
    delay=delay+1
    if delay<45 then return end
    delay=0
    local player=getPlayer()
    if failed or not player or not api() then return end
    local sq=player:getCurrentSquare()
    if not sq or sq==last then return end
    last=sq
    local cell=getCell()
    for x=sq:getX()-4,sq:getX()+4 do
        for y=sq:getY()-4,sq:getY()+4 do
            local tile=cell:getGridSquare(x,y,sq:getZ())
            if tile then
                local list=tile:getObjects()
                for i=0,list:size()-1 do inspect(list:get(i)) end
            end
        end
    end
end
Events.OnGameStart.Add(init)
Events.OnTick.Add(nearby)
Events.OnObjectAdded.Add(inspect)

