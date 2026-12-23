local sw,sh=guiGetScreenSize()
local ui={open=false,mode="catalog",catalog={},owned={},selected=nil,offset=0,msg="",msgUntil=0}
local p={}
local function layout()
 sw,sh=guiGetScreenSize()
 local s=math.max(0.72,math.min(1.12,math.min(sw/1280,sh/720)))
 local w,h=math.min(900*s,sw-24),math.min(590*s,sh-24)
 p={x=(sw-w)/2,y=(sh-h)/2,w=w,h=h,s=s,header=76*s,footer=78*s}
 p.listY=p.y+p.header+18*s;p.listH=p.h-p.header-p.footer-36*s;p.rowH=52*s
end
local function closeUI() ui.open=false;showCursor(false) end
local function openUI(mode)
 ui.open=true;ui.mode=mode or "catalog";ui.selected=nil;ui.offset=0;ui.msg=""
 layout();showCursor(true)
 if ui.mode=="owned" then triggerServerEvent("mekaGarage:requestOwned",resourceRoot) end
end
local function notify(m) ui.msg=tostring(m or "");ui.msgUntil=getTickCount()+4500 end
local function inside(x,y,w,h)
 if not isCursorShowing() then return false end
 local cx,cy=getCursorPosition();if not cx then return false end
 cx,cy=cx*sw,cy*sh
 return cx>=x and cx<=x+w and cy>=y and cy<=y+h
end
local function box(x,y,w,h,c) dxDrawRectangle(x,y,w,h,c,false) end
local function txt(t,x,y,w,h,z,c,a,f)
 dxDrawText(tostring(t or ""),x,y,x+w,y+h,c,z,f or "default",a or "left","center",true,false,false,true)
end
local function button(id,t,x,y,w,h,red)
 local hov=inside(x,y,w,h)
 box(x,y,w,h,red and (hov and tocolor(245,55,62,255) or tocolor(205,25,35,255)) or (hov and tocolor(65,69,78,255) or tocolor(42,45,52,255)))
 box(x,y,w,2*p.s,red and tocolor(255,90,95,255) or tocolor(95,99,108,255))
 txt(t,x,y,w,h,.9*p.s,tocolor(255,255,255,255),"center","default-bold")
 p["b"..id]={x=x,y=y,w=w,h=h}
end
local function rows() return ui.mode=="catalog" and ui.catalog or ui.owned end

-- Ilustracao vetorial DX do veiculo selecionado. Nao depende de imagens externas.
local function drawVehicleArt(x,y,w,h)
 local s=p.s
 local cx=x+w/2
 local cy=y+h*.60
 local body=tocolor(205,35,43,255)
 local glass=tocolor(105,135,155,235)
 local dark=tocolor(12,14,18,255)
 local tire=tocolor(5,6,8,255)
 local rim=tocolor(155,160,170,255)
 -- sombra
 dxDrawCircle(cx,cy+26*s,112*s,0,360,tocolor(0,0,0,95),tocolor(0,0,0,95),48)
 -- carroceria lateral em segmentos
 local pts={{cx-128*s,cy+8*s},{cx-110*s,cy-10*s},{cx-70*s,cy-18*s},{cx-42*s,cy-48*s},{cx+32*s,cy-48*s},{cx+70*s,cy-18*s},{cx+112*s,cy-12*s},{cx+130*s,cy+8*s},{cx+122*s,cy+25*s},{cx-120*s,cy+25*s},{cx-128*s,cy+8*s}}
 for i=1,#pts-1 do dxDrawLine(pts[i][1],pts[i][2],pts[i+1][1],pts[i+1][2],body,8*s,false) end
 -- teto e vidros
 dxDrawLine(cx-72*s,cy-17*s,cx-42*s,cy-51*s,body,7*s,false)
 dxDrawLine(cx-42*s,cy-51*s,cx+34*s,cy-51*s,body,7*s,false)
 dxDrawLine(cx+34*s,cy-51*s,cx+70*s,cy-17*s,body,7*s,false)
 dxDrawLine(cx-60*s,cy-22*s,cx-38*s,cy-43*s,glass,18*s,false)
 dxDrawLine(cx-35*s,cy-43*s,cx+27*s,cy-43*s,glass,18*s,false)
 dxDrawLine(cx+31*s,cy-43*s,cx+55*s,cy-22*s,glass,18*s,false)
 -- rodas e aros
 for _,wx in ipairs({cx-78*s,cx+78*s}) do
  dxDrawCircle(wx,cy+21*s,22*s,0,360,tire,tire,32)
  dxDrawCircle(wx,cy+21*s,10*s,0,360,rim,rim,24)
  dxDrawCircle(wx,cy+21*s,4*s,0,360,dark,dark,16)
 end
 -- farol e lanternas
 dxDrawLine(cx+112*s,cy+1*s,cx+124*s,cy+4*s,tocolor(255,235,190,255),4*s,false)
 dxDrawLine(cx-120*s,cy+1*s,cx-126*s,cy+4*s,tocolor(235,45,45,255),4*s,false)
 -- acabamento
 dxDrawLine(cx-35*s,cy-15*s,cx+35*s,cy-15*s,tocolor(95,20,25,255),2*s,false)
end

local function drawCatalogPreview(x,y,w,h,item)
 box(x,y,w,h,tocolor(25,28,34,255))
 box(x,y,4*p.s,h,tocolor(215,30,38,255))
 txt("PREVIA ILUSTRADA",x+18*p.s,y+12*p.s,w-36*p.s,20*p.s,.72*p.s,tocolor(165,172,184,255),"left","default-bold")
 drawVehicleArt(x+12*p.s,y+30*p.s,w-24*p.s,h*.52)
 if item then
  txt(item.name,x+18*p.s,y+h*.69,w-36*p.s,28*p.s,1.12*p.s,tocolor(250,250,250,255),"left","default-bold")
  txt("MODELO GTA:SA  "..tostring(item.model),x+18*p.s,y+h*.69+29*p.s,w-36*p.s,18*p.s,.72*p.s,tocolor(160,168,180,255),"left")
  txt("R$ "..tostring(item.price),x+18*p.s,y+h*.69+51*p.s,w-36*p.s,25*p.s,.98*p.s,tocolor(245,195,70,255),"left","default-bold")
 else
  txt("Selecione um veiculo",x+18*p.s,y+h*.72,w-36*p.s,25*p.s,.9*p.s,tocolor(175,180,190,255),"center")
 end
end

local function draw()
 if not ui.open then return end
 local nw,nh=guiGetScreenSize();if nw~=sw or nh~=sh then layout() end
 local x,y,w,h,s=p.x,p.y,p.w,p.h,p.s
 local data=rows()
 box(x+7*s,y+9*s,w,h,tocolor(0,0,0,155))
 box(x,y,w,h,tocolor(17,19,23,250))
 box(x,y,w,5*s,tocolor(215,25,32,255))
 box(x,y+5*s,w,p.header-5*s,tocolor(25,28,34,255))
 txt("MEKA",x+24*s,y+10*s,180*s,34*s,1.55*s,tocolor(250,250,250,255),"left","default-bold")
 txt("CITY  /  AUTO CENTER",x+25*s,y+42*s,260*s,18*s,.76*s,tocolor(225,40,48,255),"left","default-bold")
 txt(ui.mode=="catalog" and "CONCESSIONARIA" or "MINHA GARAGEM",x+300*s,y+15*s,w-325*s,28*s,1.05*s,tocolor(245,245,245,255),"right","default-bold")
 txt(ui.mode=="catalog" and "Escolha seu proximo veiculo" or "Veiculos vinculados a sua conta",x+300*s,y+43*s,w-325*s,18*s,.75*s,tocolor(165,170,180,255),"right")
 local ly=p.listY
 box(x+18*s,ly,w-36*s,32*s,tocolor(35,39,47,255))
 if ui.mode=="catalog" then
  txt("VEICULO DISPONIVEL",x+30*s,ly,w*.48,32*s,.72*s,tocolor(185,190,200,255),"left","default-bold")
  txt("VALOR",x+w*.40,ly,w*.12,32*s,.72*s,tocolor(185,190,200,255),"right","default-bold")
 else
  txt("ID",x+30*s,ly,70*s,32*s,.72*s,tocolor(185,190,200,255),"left","default-bold")
  txt("VEICULO",x+120*s,ly,350*s,32*s,.72*s,tocolor(185,190,200,255),"left","default-bold")
  txt("STATUS",x+520*s,ly,w-550*s,32*s,.72*s,tocolor(185,190,200,255),"right","default-bold")
 end
 p.rowHit={}
 local startY=ly+38*s
 local listW=ui.mode=="catalog" and (w*.53) or (w-36*s)
 local maxRows=math.max(1,math.floor((p.listH-42*s)/(p.rowH+5*s)))
 local first=math.max(1,math.min(ui.offset+1,math.max(1,#data-maxRows+1)))
 for i=first,math.min(#data,first+maxRows-1) do
  local item=data[i];local ry=startY+(i-first)*(p.rowH+5*s)
  local selected=ui.selected==i
  local rowWidth=ui.mode=="catalog" and (listW-18*s) or (w-36*s)
  local hov=inside(x+18*s,ry,rowWidth,p.rowH)
  box(x+18*s,ry,rowWidth,p.rowH,selected and tocolor(75,31,37,255) or (hov and tocolor(43,47,55,255) or tocolor(29,32,38,255)))
  if selected then box(x+18*s,ry,4*s,p.rowH,tocolor(230,35,43,255)) end
  if ui.mode=="catalog" then
   txt(item.name,x+32*s,ry,w*.30,p.rowH,.88*s,tocolor(245,245,245,255),"left","default-bold")
   txt("R$ "..tostring(item.price),x+w*.40,ry,w*.12,p.rowH,.78*s,tocolor(245,195,70,255),"right","default-bold")
  else
   txt(item.id,x+32*s,ry,70*s,p.rowH,.9*s,tocolor(245,195,70,255),"left","default-bold")
   txt(tostring(item.label).." / "..tostring(item.model),x+120*s,ry,350*s,p.rowH,.9*s,tocolor(245,245,245,255),"left","default-bold")
   txt(item.state,x+520*s,ry,w-550*s,p.rowH,.82*s,item.state=="FORA" and tocolor(245,190,70,255) or tocolor(100,220,150,255),"right","default-bold")
  end
  p.rowHit[i]={x=x+18*s,y=ry,w=(ui.mode=="catalog" and listW-18*s or w-36*s),h=p.rowH}
 end
 if ui.mode=="catalog" then
  local previewX=x+w*.57
  local previewY=ly
  local previewW=w*.40
  local previewH=p.listH
  local selectedItem=ui.selected and ui.catalog[ui.selected] or nil
  drawCatalogPreview(previewX,previewY,previewW,previewH,selectedItem)
 end
 if #data==0 then txt(ui.mode=="catalog" and "Catalogo indisponivel." or "Sua garagem esta vazia. Compre seu primeiro veiculo!",x+35*s,startY+20*s,w-70*s,65*s,.9*s,tocolor(165,170,180,255),"center") end
 box(x,y+h-p.footer,w,p.footer,tocolor(24,27,33,255))
 txt(ui.msg~="" and getTickCount()<ui.msgUntil and ui.msg or (ui.mode=="catalog" and "TEST-DRIVE GRATUITO  |  60 SEGUNDOS" or "Selecione um veiculo para retirar ou guardar"),x+22*s,y+h-p.footer+6*s,w-44*s,20*s,.72*s,tocolor(225,195,135,255),"left")
 local by=y+h-43*s
 if ui.mode=="catalog" then
  button("buy","COMPRAR",x+20*s,by,145*s,31*s,true)
  button("test","TEST-DRIVE",x+174*s,by,145*s,31*s,false)
  button("garage","MINHA GARAGEM",x+328*s,by,175*s,31*s,false)
 else
  button("retrieve","RETIRAR",x+20*s,by,130*s,31*s,true)
  button("store","GUARDAR",x+159*s,by,130*s,31*s,false)
  button("refresh","ATUALIZAR",x+298*s,by,130*s,31*s,false)
  button("back","VOLTAR",x+437*s,by,115*s,31*s,false)
 end
 button("close","FECHAR",x+w-145*s,by,125*s,31*s,false)
end
local function hit(id) local b=p["b"..id];return b and inside(b.x,b.y,b.w,b.h) end
local function selectedAction(action)
 local item=ui.selected and rows()[ui.selected]
 if not item then notify("Selecione um veiculo primeiro.");return end
 local id=tonumber(item.id)
 if action=="buy" then triggerServerEvent("mekaGarage:requestBuy",resourceRoot,id)
 elseif action=="test" then triggerServerEvent("mekaGarage:requestTestDrive",resourceRoot,id)
 elseif action=="retrieve" then triggerServerEvent("mekaGarage:requestRetrieve",resourceRoot,id)
 elseif action=="store" then triggerServerEvent("mekaGarage:requestStore",resourceRoot,id) end
end
addEventHandler("onClientRender",root,draw)
addEventHandler("onClientClick",root,function(btn,state)
 if not ui.open or btn~="left" or state~="down" then return end
 if hit("close") then closeUI();return end
 if ui.mode=="catalog" then
  if hit("buy") then selectedAction("buy")
  elseif hit("test") then selectedAction("test")
  elseif hit("garage") then openUI("owned") end
 else
  if hit("retrieve") then selectedAction("retrieve")
  elseif hit("store") then selectedAction("store")
  elseif hit("refresh") then triggerServerEvent("mekaGarage:requestOwned",resourceRoot)
  elseif hit("back") then triggerServerEvent("mekaGarage:requestCatalog",resourceRoot) end
 end
 for i,r in pairs(p.rowHit or {}) do if inside(r.x,r.y,r.w,r.h) then ui.selected=i;break end end
end)
addEventHandler("onClientKey",root,function(key,press)
 if not ui.open or not press then return end
 if key=="escape" then cancelEvent();closeUI();return end
 if key=="mouse_wheel_down" then ui.offset=math.min(math.max(0,#rows()-1),ui.offset+1)
 elseif key=="mouse_wheel_up" then ui.offset=math.max(0,ui.offset-1) end
end)
addEvent("mekaGarage:open",true)
addEventHandler("mekaGarage:open",resourceRoot,function(catalog) ui.catalog=catalog or {};openUI("catalog") end)
addEvent("mekaGarage:ownedList",true)
addEventHandler("mekaGarage:ownedList",resourceRoot,function(list) if ui.open and ui.mode=="owned" then ui.owned=list or {};ui.selected=nil end end)
addEvent("mekaGarage:purchaseResult",true)
addEventHandler("mekaGarage:purchaseResult",resourceRoot,function(ok,msg) notify(msg);if ok and ui.mode=="owned" then triggerServerEvent("mekaGarage:requestOwned",resourceRoot) end end)
addEvent("mekaGarage:garageActionResult",true)
addEventHandler("mekaGarage:garageActionResult",resourceRoot,function(msg) notify(msg);if ui.mode=="owned" then triggerServerEvent("mekaGarage:requestOwned",resourceRoot) end end)
addCommandHandler("minhagaragem",function() openUI("owned") end)
addEventHandler("onClientResourceStop",resourceRoot,closeUI)
