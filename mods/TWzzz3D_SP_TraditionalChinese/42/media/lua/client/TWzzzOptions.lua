local function localize()
 if tostring(Translator.getLanguage()) ~= "CH" or not PZAPI or not PZAPI.ModOptions then return end
local titles={["Acceleration and braking"]=getText("UI_TWzzz3D_Opt_001"),Impacts=getText("UI_TWzzz3D_Opt_002"),Cornering=getText("UI_TWzzz3D_Opt_003"),["Head motion"]=getText("UI_TWzzz3D_Opt_004"),["Road vibration"]=getText("UI_TWzzz3D_Opt_005"),["Head look"]=getText("UI_TWzzz3D_Opt_006"),["Steering hands"]=getText("UI_TWzzz3D_Opt_007"),Passengers=getText("UI_TWzzz3D_Opt_008"),Ignition=getText("UI_TWzzz3D_Opt_009"),["Subtle body movement"]=getText("UI_TWzzz3D_Opt_010"),["Body movement"]=getText("UI_TWzzz3D_Opt_011"),Throwing=getText("UI_TWzzz3D_Opt_012"),Aiming=getText("UI_TWzzz3D_Opt_013"),Effects=getText("UI_TWzzz3D_Opt_014"),Developer=getText("UI_TWzzz3D_Opt_015")}
local labels={
 follow={getText("UI_TWzzz3D_Opt_016"),getText("UI_TWzzz3D_Opt_017")},
 enabled={getText("UI_TWzzz3D_Opt_018"),getText("UI_TWzzz3D_Opt_019")},
 accelerationEnabled={getText("UI_TWzzz3D_Opt_020"),getText("UI_TWzzz3D_Opt_021")},accelerationStrength={getText("UI_TWzzz3D_Opt_022"),getText("UI_TWzzz3D_Opt_023")},
 brakingEnabled={getText("UI_TWzzz3D_Opt_024"),getText("UI_TWzzz3D_Opt_025")},brakingStrength={getText("UI_TWzzz3D_Opt_026"),getText("UI_TWzzz3D_Opt_027")},
 impactsEnabled={getText("UI_TWzzz3D_Opt_028"),getText("UI_TWzzz3D_Opt_029")},impactStrength={getText("UI_TWzzz3D_Opt_030"),getText("UI_TWzzz3D_Opt_031")},
 corneringEnabled={getText("UI_TWzzz3D_Opt_032"),getText("UI_TWzzz3D_Opt_033")},corneringStrength={getText("UI_TWzzz3D_Opt_034"),getText("UI_TWzzz3D_Opt_035")},
 pitchEnabled={getText("UI_TWzzz3D_Opt_036"),getText("UI_TWzzz3D_Opt_037")},pitchStrength={getText("UI_TWzzz3D_Opt_038"),getText("UI_TWzzz3D_Opt_039")},
 returnSpeed={getText("UI_TWzzz3D_Opt_040"),getText("UI_TWzzz3D_Opt_041")},
 speedShakeEnabled={getText("UI_TWzzz3D_Opt_042"),getText("UI_TWzzz3D_Opt_043")},
 speedShakeStrength={getText("UI_TWzzz3D_Opt_044"),getText("UI_TWzzz3D_Opt_045")},roadVibrationStartSpeed={getText("UI_TWzzz3D_Opt_046"),getText("UI_TWzzz3D_Opt_047")},
 headLookEnabled={getText("UI_TWzzz3D_Opt_048"),getText("UI_TWzzz3D_Opt_049")},
 steeringHandsEnabled={getText("UI_TWzzz3D_Opt_050"),getText("UI_TWzzz3D_Opt_051")},
 steeringHandsStrength={getText("UI_TWzzz3D_Opt_052"),getText("UI_TWzzz3D_Opt_053")},
 passengerLapEnabled={getText("UI_TWzzz3D_Opt_054"),getText("UI_TWzzz3D_Opt_055")},
 ignitionEnabled={getText("UI_TWzzz3D_Opt_056"),getText("UI_TWzzz3D_Opt_057")},
 subtleBodyEnabled={getText("UI_TWzzz3D_Opt_058"),getText("UI_TWzzz3D_Opt_059")},
 subtleBodyStrength={getText("UI_TWzzz3D_Opt_060"),getText("UI_TWzzz3D_Opt_061")},
 bodyMovementEnabled={getText("UI_TWzzz3D_Opt_062"),getText("UI_TWzzz3D_Opt_063")},
 bodyMovementStrength={getText("UI_TWzzz3D_Opt_064"),getText("UI_TWzzz3D_Opt_065")},
 bodyPreview={getText("UI_TWzzz3D_Opt_066"),getText("UI_TWzzz3D_Opt_067")},
 reset={getText("UI_TWzzz3D_Opt_068"),getText("UI_TWzzz3D_Opt_069")},
 attackThrows={getText("UI_TWzzz3D_Opt_070"),getText("UI_TWzzz3D_Opt_071")},
 keyThrow={getText("UI_TWzzz3D_Opt_072"),getText("UI_TWzzz3D_Opt_073")},keyUnderhand={getText("UI_TWzzz3D_Opt_074")},keyRoll={getText("UI_TWzzz3D_Opt_075")},
 crouchRolls={getText("UI_TWzzz3D_Opt_076")},keyCancel={getText("UI_TWzzz3D_Opt_077")},keyCook={getText("UI_TWzzz3D_Opt_078")},autoEquipNext={getText("UI_TWzzz3D_Opt_079")},
 previewMode={getText("UI_TWzzz3D_Opt_080"),getText("UI_TWzzz3D_Opt_081"),{getText("UI_TWzzz3D_Opt_082"),getText("UI_TWzzz3D_Opt_083"),getText("UI_TWzzz3D_Opt_084")}},
 chargeIndicator={getText("UI_TWzzz3D_Opt_085")},autoArc={getText("UI_TWzzz3D_Opt_086")},
 effects={getText("UI_TWzzz3D_Opt_087"),getText("UI_TWzzz3D_Opt_088")},
 fireEffects={getText("UI_TWzzz3D_Opt_089"),getText("UI_TWzzz3D_Opt_090")},effectLights={getText("UI_TWzzz3D_Opt_091")},
 effectQuality={getText("UI_TWzzz3D_Opt_092"),getText("UI_TWzzz3D_Opt_093"),{getText("UI_TWzzz3D_Opt_094"),getText("UI_TWzzz3D_Opt_095"),getText("UI_TWzzz3D_Opt_096")}},debugDraw={getText("UI_TWzzz3D_Opt_097"),getText("UI_TWzzz3D_Opt_098")}
}
 for id,name in pairs({ImmersiveDrivingCamera=getText("UI_TWzzz3D_Opt_099"),ViewpointAdvancedThrowables=getText("UI_TWzzz3D_Opt_100")}) do
  local page=PZAPI.ModOptions:getOptions(id)
  if page and page.data then
   if not name or string.find(name,"UI_TWzzz3D_Opt_",1,true) then return end
   page.name=name
   for _,o in ipairs(page.data) do
    local v=labels[o.id]
    if v then
     o.name=v[1]
     if v[2] then o.tooltip=v[2] end
     if v[3] and o.values and #o.values==3 then for j=1,3 do o.values[j]=v[3][j] end end
    elseif o.type=="title" and titles[o.name] then o.name=titles[o.name] end
   end
   print("[TWzzz3D] CH JSON "..id.." "..name)
  end
 end
end
Events.OnGameBoot.Add(localize)
Events.OnGameStart.Add(localize)
-- Only update displayed text when the GPU Fix window opens or refreshes.
local lastValues=nil
local function displayGpu()
 local w=ViewpointGpuFixWindow
 if not w or not w.shown or not w.panel then return end
 local p=w.panel
 if not p.rows or not p.v or lastValues==p.v then return end
 lastValues=p.v
 if tostring(Translator.getLanguage())~="CH" then return end
local gpuRows={
 prep={getText("UI_TWzzz3D_Opt_101"),getText("UI_TWzzz3D_Opt_102"),getText("UI_TWzzz3D_Opt_103")},
 warm={getText("UI_TWzzz3D_Opt_104"),getText("UI_TWzzz3D_Opt_105"),getText("UI_TWzzz3D_Opt_106")},
 shader={getText("UI_TWzzz3D_Opt_107"),getText("UI_TWzzz3D_Opt_108"),getText("UI_TWzzz3D_Opt_109")},
 pose={getText("UI_TWzzz3D_Opt_110"),getText("UI_TWzzz3D_Opt_111"),getText("UI_TWzzz3D_Opt_112")},
 memory={getText("UI_TWzzz3D_Opt_113"),getText("UI_TWzzz3D_Opt_114"),getText("UI_TWzzz3D_Opt_115")}
}
 if gpuRows.prep[1]=="UI_TWzzz3D_Opt_101" then return end
 p.subLines={getText("UI_TWzzz3D_Opt_116")}
 if p.bClose then p.bClose:setTitle(getText("UI_TWzzz3D_Opt_117")) end
 for _,r in ipairs(p.rows) do
  local a=gpuRows[r.key]
  if a then
   r.title=a[1]
   r.lines={a[2],a[3]}
   r.recX=42+getTextManager():MeasureStringX(UIFont.Medium,r.title)
   if r.rec=="Recommended: ON" then r.rec=getText("UI_TWzzz3D_Opt_118") elseif r.rec=="Recommended: OFF" then r.rec=getText("UI_TWzzz3D_Opt_119") end
   local note=p.v[r.key.."Note"]
   if note=="not run at the start of a world: Viewpoint's setup is not finished (or waits for a restart)" and p.whyLines and p.whyLines[r.key] and not p.whyLines[r.key].bad then
    p.whyLines[r.key].lines={getText("UI_TWzzz3D_Opt_120"),getText("UI_TWzzz3D_Opt_121")}
   end
  end
 end
 if p.place then p:place() end
end
Events.OnPostUIDraw.Add(displayGpu)

local function twPages()
 if tostring(Translator.getLanguage()) ~= "CH" or not PZAPI or not PZAPI.ModOptions then return end
 local dict={
  ["Hands-On Interactions"]="UI_TWzzz3D_HandsTitle",
  ["General"]="UI_TWzzz3D_Pages_1",
  ["Animations only (no gameplay changes)"]="UI_TWzzz3D_Pages_2",
  ["Interactions"]="UI_TWzzz3D_Pages_3",
  ["Doors and curtains"]="UI_TWzzz3D_Pages_4",
  ["Light switches and lamps"]="UI_TWzzz3D_Pages_5",
  ["Stoves, microwaves, washers, TVs and radios"]="UI_TWzzz3D_Pages_6",
  ["Reach to the container's height when looting"]="UI_TWzzz3D_Pages_7",
  ["Show the real blade when sharpening"]="UI_TWzzz3D_Pages_8",
  ["Inventory"]="UI_TWzzz3D_Pages_9",
  ["Reach for your bag when opening the inventory"]="UI_TWzzz3D_Pages_10",
  ["Take and put away items one-handed"]="UI_TWzzz3D_Pages_11",
  ["Heavy carrying"]="UI_TWzzz3D_Pages_12",
  ["Carry heavy items in your arms"]="UI_TWzzz3D_Pages_13",
  ["Show the carried item's 3D model"]="UI_TWzzz3D_Pages_14",
  ["First person (Viewpoint)"]="UI_TWzzz3D_Pages_15",
  ["Reach heights"]="UI_TWzzz3D_Pages_16",
  ["Use the world setting"]="UI_TWzzz3D_Pages_17",
  ["By camera"]="UI_TWzzz3D_Pages_18",
  ["Always raised into view"]="UI_TWzzz3D_Pages_19",
  ["Always at the real height"]="UI_TWzzz3D_Pages_20",
  ["Camera feels heavy carries"]="UI_TWzzz3D_Pages_21",
  ["Look at the hand"]="UI_TWzzz3D_Pages_22",
  ["Doors, switches and appliances react instantly as in vanilla (the hand movement plays just after), looting keeps vanilla's timing, opening your bag holds nothing up, and heavy items are not put in your hands for you."]="UI_TWzzz3D_Pages_23",
  ["Grab the handle and push the door, sweep the curtain aside."]="UI_TWzzz3D_Pages_24",
  ["Reach up and flick the switch."]="UI_TWzzz3D_Pages_25",
  ["Turn the knob or press the button."]="UI_TWzzz3D_Pages_26",
  ["High for wall cabinets, chest height for counters, low for crates and coolers."]="UI_TWzzz3D_Pages_27",
  ["Hold the knife, machete or axe being sharpened instead of the stand-in knife."]="UI_TWzzz3D_Pages_28",
  ["Swing the backpack round to your hip, pull a satchel forward, or pat your pockets."]="UI_TWzzz3D_Pages_29",
  ["While the bag is open, one hand reaches out for what you take from a shelf or the floor, or put back."]="UI_TWzzz3D_Pages_30",
  ["Picking up a generator, a fridge or other heavy item puts it in both hands, so it is carried visibly."]="UI_TWzzz3D_Pages_31",
  ["Draw the item between your hands. Off: only the carrying pose."]="UI_TWzzz3D_Pages_32",
  ["Raised into view in first person and at the real height otherwise (by camera), or always one of them."]="UI_TWzzz3D_Pages_33",
  ["The view dips, leans back and sways with the weight you carry. Needs the Hands-On Camera addon active in Viewpoint."]="UI_TWzzz3D_Pages_34",
  ["The view glances toward the switch, knob or handle you reach for. Needs the Hands-On Camera addon active in Viewpoint."]="UI_TWzzz3D_Pages_35",
  ["Open doors are solid: the swung-open leaf blocks you and zombies like a wall. The doorway itself stays open."]="UI_TWzzz3D_Pages_36",
  ["Open doors block movement"]="UI_TWzzz3D_Pages_37",
  ["Double doors (experimental)"]="UI_TWzzz3D_Pages_38",
  ["Debug logging"]="UI_TWzzz3D_Pages_39",
  ["Every setting of the mod, with what it does, in a window of its own. Changes are saved as you make them and kept across restarts and mod updates. Export and import them to share."]="UI_TWzzz3D_Pages_40",
  ["Open the Real Limbs settings"]="UI_TWzzz3D_Pages_41",
  ["Open the settings while you play"]="UI_TWzzz3D_Pages_42",
  ["Kick"]="UI_TWzzz3D_Pages_43",
  ["Aim down sights"]="UI_TWzzz3D_Pages_44",
  ["ADS control"]="UI_TWzzz3D_Pages_45",
  ["Aim (right mouse) raises the sights"]="UI_TWzzz3D_Pages_46",
  ["Hold the ADS key while aiming"]="UI_TWzzz3D_Pages_47",
  ["Hip fire; ADS key toggles sights (remembered)"]="UI_TWzzz3D_Pages_48",
  ["DayZ: click right mouse = sights, hold = hip fire"]="UI_TWzzz3D_Pages_49",
  ["Aiming takes priority over menus"]="UI_TWzzz3D_Pages_50",
  ["ADS from third person switches to first person"]="UI_TWzzz3D_Pages_51",
  ["ADS transition speed"]="UI_TWzzz3D_Pages_52",
  ["ADS mouse sensitivity"]="UI_TWzzz3D_Pages_53",
  ["Magnified scope sensitivity"]="UI_TWzzz3D_Pages_54",
  ["Hide Viewpoint's crosshair while aiming down sights"]="UI_TWzzz3D_Pages_55",
  ["Stop the gun clipping open near the camera while aiming"]="UI_TWzzz3D_Pages_56",
  ["No depth-of-field blur while aiming down sights"]="UI_TWzzz3D_Pages_57",
  ["Iron sight / red dot distance (long guns)"]="UI_TWzzz3D_Pages_58",
  ["Weapon handling feel (visual)"]="UI_TWzzz3D_Pages_59",
  ["Weapon sway"]="UI_TWzzz3D_Pages_60",
  ["Sway amount"]="UI_TWzzz3D_Pages_61",
  ["Camera recoil"]="UI_TWzzz3D_Pages_62",
  ["Recoil amount"]="UI_TWzzz3D_Pages_63",
  ["Hip-fire spread"]="UI_TWzzz3D_Pages_64",
  ["Weapon inertia when turning"]="UI_TWzzz3D_Pages_65",
  ["Steady aim (hold breath)"]="UI_TWzzz3D_Pages_66",
  ["Weapon rest and bipods"]="UI_TWzzz3D_Pages_67",
  ["Deploy bipods automatically"]="UI_TWzzz3D_Pages_68",
  ["Iron sight / red dot zoom while steadying"]="UI_TWzzz3D_Pages_69",
  ["Physical weapon presence"]="UI_TWzzz3D_Pages_70",
  ["Physical weapon collision"]="UI_TWzzz3D_Pages_71",
  ["Other players' guns collide too"]="UI_TWzzz3D_Pages_72",
  ["Collision start distance (cm)"]="UI_TWzzz3D_Pages_73",
  ["Compressed pose strength"]="UI_TWzzz3D_Pages_74",
  ["Collision smoothing"]="UI_TWzzz3D_Pages_75",
  ["Low ready when not aiming (first person)"]="UI_TWzzz3D_Pages_76",
  ["Low ready amount"]="UI_TWzzz3D_Pages_77",
  ["Optics"]="UI_TWzzz3D_Pages_78",
  ["Scope eye box (lens shadow when misaligned)"]="UI_TWzzz3D_Pages_79",
  ["Scope lens size on screen"]="UI_TWzzz3D_Pages_80",
  ["Scope zoom"]="UI_TWzzz3D_Pages_81",
  ["Reticle brightness"]="UI_TWzzz3D_Pages_82",
  ["Illuminated reticle colour"]="UI_TWzzz3D_Pages_83",
  ["Red"]="UI_TWzzz3D_Pages_84",
  ["Picture-in-picture scopes and sights"]="UI_TWzzz3D_Pages_85",
  ["Picture-in-picture quality"]="UI_TWzzz3D_Pages_86",
  ["High"]="UI_TWzzz3D_Pages_87",
  ["Without picture-in-picture, magnified scopes magnify the whole first-person view behind a lens mask."]="UI_TWzzz3D_Pages_88",
  ["Scope zoom and zeroing"]="UI_TWzzz3D_Pages_89",
  ["Variable zoom on high-power scopes"]="UI_TWzzz3D_Pages_90",
  ["Mouse wheel changes scope zoom"]="UI_TWzzz3D_Pages_91",
  ["Show zoom and zero when changed"]="UI_TWzzz3D_Pages_92",
  ["Developer"]="UI_TWzzz3D_Pages_93",
  ["Developer / calibration mode"]="UI_TWzzz3D_Pages_94",
  ["Debug weapon collision (needs developer mode)"]="UI_TWzzz3D_Pages_95",
  ["Green"]="UI_TWzzz3D_Pages_96",
  ["Amber"]="UI_TWzzz3D_Pages_97",
  ["Black"]="UI_TWzzz3D_Pages_98",
  ["Mid (default)"]="UI_TWzzz3D_Pages_99",
  ["UI Size"]="UI_TWzzz3D_Pages_100",
  ["Choose the dashboard asset resolution."]="UI_TWzzz3D_Pages_101",
  ["Dashboard shortcuts"]="UI_TWzzz3D_Pages_102",
  ["Show the seat-switch and sleep shortcuts beside vehicle dashboards."]="UI_TWzzz3D_Pages_103",
  ["Tooltips"]="UI_TWzzz3D_Pages_104",
  ["Choose which dashboard tooltips to show."]="UI_TWzzz3D_Pages_105",
  ["Dashboard texture size"]="UI_TWzzz3D_Pages_106",
  ["Show seat-switch and sleep shortcuts"]="UI_TWzzz3D_Pages_107",
  ["Show button tooltips"]="UI_TWzzz3D_Pages_108",
  ["Show engine condition when hovering mouse over check/stop engine light"]="UI_TWzzz3D_Pages_109",
  ["Damage overlays"]="UI_TWzzz3D_Pages_110",
  ["Choose effect opacity for dynamic cracks and stains."]="UI_TWzzz3D_Pages_111",
  ["Cracks & stains intensity"]="UI_TWzzz3D_Pages_112",
  ["Full (default)"]="UI_TWzzz3D_Pages_113",
  ["Medium"]="UI_TWzzz3D_Pages_114",
  ["Low"]="UI_TWzzz3D_Pages_115",
  ["Off"]="UI_TWzzz3D_Pages_116",
  ["The settings are in the Viewpoint GPU Fix window."]="UI_TWzzz3D_Pages_117",
  ["Press the key below in the game to open or close it."]="UI_TWzzz3D_Pages_118",
  ["Viewpoint GPU Fix: open or close the window"]="UI_TWzzz3D_Pages_119",
  ["Drawers and doors stay open"]="UI_TWzzz3D_Pages_120",
  ["Keep furniture open"]="UI_TWzzz3D_Pages_121",
  ["Open / close what you look at"]="UI_TWzzz3D_Pages_122",
  ["Open only with the key"]="UI_TWzzz3D_Pages_123",
  ["Open with the inventory window"]="UI_TWzzz3D_Pages_124",
  ["Fridge light and freezer frost"]="UI_TWzzz3D_Pages_125",
  ["Spread items evenly over the shelves"]="UI_TWzzz3D_Pages_126",
  ["Sound volume"]="UI_TWzzz3D_Pages_127",
  ["Vine models (restart the game to apply)"]="UI_TWzzz3D_Pages_128",
  ["Detailed"]="UI_TWzzz3D_Pages_129",
  ["Performance (low-poly)"]="UI_TWzzz3D_Pages_130",
  ["Gunworks: Toggle underbarrel"]="UI_TWzzz3D_Pages_131",
  ["Gunworks: Open weapon loader UI"]="UI_TWzzz3D_Pages_132",
  ["Gunworks: Cycle fire mode"]="UI_TWzzz3D_Pages_133",
  ["Gunworks: Switch bipod stance mode"]="UI_TWzzz3D_Pages_134",
  ["Gunworks: Place bipod (toggle mode)"]="UI_TWzzz3D_Pages_135",
  ["Minimal Sidebar"]="UI_TWzzz3D_Pages_136",
  ["Enable Mod"]="UI_TWzzz3D_Pages_137",
  ["Show Heart on Pulse"]="UI_TWzzz3D_Pages_138",
  ["Animation Speed"]="UI_TWzzz3D_Pages_139",
  ["Enable or disable the Minimal Sidebar fade effects."]="UI_TWzzz3D_Pages_140",
  ["If enabled, the heart icon will appear when taking damage even if the sidebar is hidden."]="UI_TWzzz3D_Pages_141",
  ["Increase or decrease the speed of the animations."]="UI_TWzzz3D_Pages_142",
  ["Laser Toggle Animation (Tien)"]="UI_TWzzz3D_Pages_143",
  ["Play the Guns of Tien button-press animation when using the VLS laser toggle."]="UI_TWzzz3D_Pages_144",
  ["Laser Toggle Click"]="UI_TWzzz3D_Pages_145",
  ["Colour Cycle Click"]="UI_TWzzz3D_Pages_146",
  ["Dot Only Mode"]="UI_TWzzz3D_Pages_147",
  ["Hide the laser beam while keeping its impact dot and contact illumination."]="UI_TWzzz3D_Pages_148",
  ["Laser Beam Brightness"]="UI_TWzzz3D_Pages_149",
  ["Laser Beam Thickness (percent)"]="UI_TWzzz3D_Pages_150",
  ["Contact Brightness"]="UI_TWzzz3D_Pages_151",
  ["Contact Illumination Radius"]="UI_TWzzz3D_Pages_152",
  ["Set the spread of the contact light. At 0, the impact dot remains visible without contact light."]="UI_TWzzz3D_Pages_153",
  ["Use Legacy Beam Render (Thick Beam)"]="UI_TWzzz3D_Pages_154",
  ["Atmospheric VFX"]="UI_TWzzz3D_Pages_155",
  ["Off (Solid Beam)"]="UI_TWzzz3D_Pages_156",
  ["Display laser during reloads"]="UI_TWzzz3D_Pages_157",
  ["Crosshair Mode (laser enabled)"]="UI_TWzzz3D_Pages_158",
  ["Minimal (70 percent centre circle)"]="UI_TWzzz3D_Pages_159",
  ["Hidden (laser only)"]="UI_TWzzz3D_Pages_160",
  ["Zombie Laser Collision"]="UI_TWzzz3D_Pages_161",
  ["Laser Stops at Crosshair"]="UI_TWzzz3D_Pages_162",
  ["Limit the beam to the crosshair distance. Off lets it extend to its normal range or the first collision."]="UI_TWzzz3D_Pages_163",
  ["On"]="UI_TWzzz3D_Pages_164",
  ["Subtle"]="UI_TWzzz3D_Pages_165",
  ["Full"]="UI_TWzzz3D_Pages_166",
  ["Lite"]="UI_TWzzz3D_Pages_167",
  ["Vanilla"]="UI_TWzzz3D_Pages_168",
 }
 local function tr(s)
  if type(s)~="string" or not dict[s] then return s end
  local t=getText(dict[s])
  if t and t~=dict[s] then return t end
  return s
 end
 for _,id in ipairs({"HandsOnInteractions","PhysicalDoors","RealLimbs","ProjectViewpointADS","RealisticDash","ViewpointGpuFix","ShelfContents3D","WallVines3D","Gunworks","MinimalSideBar","VLS_Universal","FunctionalLaserSights","ViewpointLaser"}) do
  local page=PZAPI.ModOptions:getOptions(id)
  if page and page.data then
   page.name=tr(page.name)
   for _,o in ipairs(page.data) do
    o.name=tr(o.name)
    o.text=tr(o.text)
    o.tooltip=tr(o.tooltip)
    if type(o.values)=="table" then
     for j,v in ipairs(o.values) do if type(v)=="string" then o.values[j]=tr(v) end end
    end
   end
  end
 end
 print("[TWzzz3D] CH personal options v3")
end
Events.OnGameBoot.Add(twPages)
Events.OnGameStart.Add(twPages)
