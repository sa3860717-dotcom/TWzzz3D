-- SP only. Never replace objects or change inventory, X/Y or floor level.
if isClient() or isServer() then return end
local seen, pending, falling = {}, {}, {}
local function props(o)
    local s = o:getSprite()
    return s and s:getProperties()
end
local function tabletop(p) return p and p:has("IsTableTop") end
local function tableHeight(o,p)
    if p and p:has("IsTable") and p:has("Surface") then
        return o:getRenderYOffset() + (tonumber(p:get("Surface")) or 0)
    end
end
local function burnt(s)
    local f=s:getFloor()
    local sp=f and f:getSprite()
    local name=sp and sp:getName()
    return name and string.find(name,"floors_burnt_",1,true)==1
end
local function watching(s)
    local pl=getPlayer()
    local here=pl and pl:getCurrentSquare()
    if not here or not here:getRoom() or here:getRoom()~=s:getRoom()
        or here:getZ()~=s:getZ() or not s:isCanSee(pl) then return false end
    local dx,dy=s:getX()+0.5-pl:getX(),s:getY()+0.5-pl:getY()
    local angle=pl:getForwardDirection():getDirection()
    local dist=dx*dx+dy*dy
    return dist>0 and dist<=36 and
        dx*math.cos(angle)+dy*math.sin(angle)>0.707107*math.sqrt(dist)
end
local function visible(s)
    local ok,result=pcall(watching,s)
    return ok and result
end
local function traceFire(f)
    local s=f and (instanceof(f,"IsoGridSquare") and f or f:getSquare())
    if not s then return end
    local list=s:getObjects()
    for i=0,list:size()-1 do
        local o=list:get(i)
        local h=tableHeight(o,props(o))
        if h and h>0 then seen[s]={h=h,obj=o,watch=false,age=0} end
    end
end
local function drop(o,s,h,item,animate)
    if not animate then
        falling[o]=nil
        if item then o:setOffZ(0) else o:setRenderYOffset(0) end
        return
    end
    if not falling[o] then falling[o]={sq=s,h=h,item=item,t=0} end
end
local reports=0
local function check(s,prior,animate,near)
    if not s:getFloor() or (not near and not prior and not burnt(s)) then return end
    local list=s:getObjects()
    local top,h,ambiguous=nil,prior,false
    for i=0,list:size()-1 do
        local o=list:get(i)
        local p=props(o)
        if p and not instanceof(o,"IsoWorldInventoryObject") then
            if tabletop(p) then
                local y=o:getRenderYOffset()
                if top or y<0 or y>96 or (h and math.abs(h-y)>1) then ambiguous=true end
                top=o
                if y>0 then h=y end
            elseif p:has("IsTable") or (p:has("Surface") and (tonumber(p:get("Surface")) or 0)>0) then
                return "support"
            end
        end
    end
    if h and (h<=0 or h>96) then ambiguous=true end
    local items=s:getWorldObjects()
    for i=0,items:size()-1 do
        local o=items:get(i)
        local z=o:getOffZ()
        if z>0 and not falling[o] then
            drop(o,s,z,true,animate)
            if reports<12 then
                reports=reports+1
                print("[BurnDrop] loose item height "..tostring(z).." -> "..tostring(o:getOffZ()))
            end
        end
    end
    if ambiguous then return "loose-only" end
    if top and h then drop(top,s,h,false,animate) end
    return "checked"
end
local function around(s,findBurn)
    local room=s:getRoom()
    if not room then return false end
    local cell=getCell()
    local x,y,z=s:getX(),s:getY(),s:getZ()
    for i=x-1,x+1 do for j=y-1,y+1 do
        if i~=x or j~=y then
            local a=cell:getGridSquare(i,j,z)
            if a and a:getRoom()==room then
                if findBurn then
                    if burnt(a) then return true end
                elseif pending[a]==nil and not seen[a] and not burnt(a) then
                    check(a,nil,false,true)
                end
            end
        end
    end end
    return false
end
local last,wait,logs=nil,0,0
local function revisit()
    wait=wait-1
    if wait>0 then return end
    wait=60
    local pl=getPlayer()
    local here=pl and pl:getCurrentSquare()
    if not here or here==last then return end
    last=here
    local room=here:getRoom()
    if not room then return end
    local cell=getCell()
    local x,y,z=here:getX(),here:getY(),here:getZ()
    for i=x-1,x+1 do for j=y-1,y+1 do
        local s=cell:getGridSquare(i,j,z)
        if s and s:getRoom()==room and pending[s]==nil and not seen[s] then
            local items=s:getWorldObjects()
            if items:size()>0 then
                local direct=burnt(s)
                local n=not direct and around(s,true) and 1 or 0
                local state="skip"
                local before=items:get(0):getOffZ()
                if direct or n>0 then state=check(s,nil,false,not direct) end
                if logs<20 and (direct or n>0 or items:size()==3) then
                    logs=logs+1
                    print("[BurnDrop] "..i..","..j.." count="..items:size().." burnt="..tostring(direct).." adjacent="..n.." z="..tostring(before).." result="..tostring(state))
                end
            end
        end
    end end
end
local function tick()
    for s,d in pairs(pending) do
        pending[s]=nil
        if d then
            check(s,d.h,d.animate and visible(s))
        elseif s:getWorldObjects():size()>0 then
            check(s,nil,false)
        end
        if burnt(s) then around(s,false) end
    end
    for s,d in pairs(seen) do
        d.age=d.age+1
        if d.age>3600 or d.obj:getSquare()~=s or d.obj:getObjectIndex()<0
            or tableHeight(d.obj,props(d.obj))~=d.h then
            seen[s]=nil
        else
            d.watch=visible(s)
        end
    end
    for o,d in pairs(falling) do
        if o:getSquare()~=d.sq or o:getObjectIndex()<0 then falling[o]=nil
        else
            d.t=d.t+1
            local t=math.min(1,d.t/14)
            local v=d.h*(1-t*t)
            if d.item then o:setOffZ(v) else o:setRenderYOffset(v) end
            if t>=1 then falling[o]=nil end
        end
    end
end
local function load(s)
    seen[s],pending[s]=nil,nil
    if burnt(s) then
        check(s,nil,false)
        pending[s]=false
    end
end
local function burn(s)
    local d=seen[s]
    seen[s]=nil
    if not pending[s] then
        pending[s]={h=d and d.h,animate=d and d.watch and visible(s)}
    end
end
local function forget(s)
    if pending[s]~=nil then pending[s]=nil end
    if seen[s] then seen[s]=nil end
    for o,d in pairs(falling) do if d.sq==s then falling[o]=nil end end
end
local function reset() seen,pending,falling={},{},{} end
-- Disable on first API failure instead of flooding the game log.
local failed=false
local function guard(fn)
    return function(a)
        if failed then return end
        local ok,err=pcall(fn,a)
        if not ok then
            failed=true
            reset()
            print("[BurnDrop] stopped: "..tostring(err))
        end
    end
end
Events.OnNewFire.Add(guard(traceFire))
Events.OnGridBurnt.Add(guard(burn))
Events.LoadGridsquare.Add(guard(load))
Events.ReuseGridsquare.Add(guard(forget))
local update=guard(tick)
local retry=false
Events.OnTick.Add(function()
    update()
    if not retry or failed then return end
    local ok,err=pcall(revisit)
    if not ok then retry=false; print("[BurnDrop] revisit disabled: "..tostring(err)) end
end)
Events.OnGameStart.Add(function() retry=true; last=nil; wait=30; print("[BurnDrop] 0.3.6 SP loaded") end)

