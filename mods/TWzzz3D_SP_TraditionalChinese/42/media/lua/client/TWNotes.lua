local function applyTWnotes()
 if tostring(Translator.getLanguage()) ~= "CH" or not NoteContentPool or not LetterContentPools then return end
 local reader=getModFileReader("TWzzz3D_SP_TraditionalChinese","media/TWNotes.txt",false)
 if not reader then return end
 local entries={}
 local function index(pool,prefix)
  if type(pool)~="table" then return end
  for _,v in ipairs(pool) do
   if v.id then entries[prefix..v.id]=v end
  end
 end
 index(NoteContentPool,"Note/")
 index(NewspaperContentPool,"Newspaper/")
 for category,pool in pairs(LetterContentPools) do index(pool,"Letters/"..category.."/") end
 local row,lines,count=nil,{},0
 local function flush()
  if row and #lines>0 then row.text=table.concat(lines,"\n"); count=count+1 end
 end
 while true do
  local line=reader:readLine()
  if not line then break end
  if line:sub(1,6)=="@@TW@@" then
   flush()
   row=entries[line:sub(7)]
   lines={}
  elseif row then table.insert(lines,line) end
 end
 reader:close()
 flush()
 print("[TWzzz3D] CH stories "..tostring(count))
end
Events.OnGameBoot.Add(applyTWnotes)
Events.OnGameStart.Add(applyTWnotes)
