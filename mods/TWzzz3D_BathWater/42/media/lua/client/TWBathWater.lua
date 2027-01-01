local done = false
local function loadBathWater()
    if done or not Viewpoint or not Viewpoint.ModelPacks then return end
    done = Viewpoint.ModelPacks.register("TWzzz3D_BathWater","media/tw-bath/models.properties")
    print("[TWBathWater] registration: "..tostring(done))
end
Events.OnGameBoot.Add(loadBathWater)
Events.OnGameStart.Add(loadBathWater)
