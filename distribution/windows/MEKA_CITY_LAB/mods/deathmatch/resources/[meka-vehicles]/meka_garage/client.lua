local window, grid, buyButton, testButton, closeButton, infoLabel
local selectedVehicleId

local function closeDealer()
    if isElement(window) then destroyElement(window) end
    window, grid, buyButton, testButton, closeButton, infoLabel = nil, nil, nil, nil, nil, nil
    showCursor(false)
end

local function selectedId()
    if not isElement(grid) then return false end
    local row = guiGridListGetSelectedItem(grid)
    if not row or row < 0 then return false end
    return tonumber(guiGridListGetItemData(grid, row, 1))
end

addEvent("mekaGarage:open", true)
addEventHandler("mekaGarage:open", resourceRoot, function(catalog)
    closeDealer()
    local sw, sh = guiGetScreenSize()
    local w, h = math.min(760, sw - 30), math.min(470, sh - 40)
    local x, y = (sw - w) / 2, (sh - h) / 2
    window = guiCreateWindow(x, y, w, h, "MEKA CITY  |  CONCESSIONARIA", false)
    guiWindowSetSizable(window, false)
    guiSetProperty(window, "CaptionColour", "FFE6E6E6")
    infoLabel = guiCreateLabel(18, 30, w - 36, 28, "Escolha seu proximo veiculo. Test-drive gratuito de 60 segundos.", false, window)
    guiLabelSetColor(infoLabel, 225, 225, 225)
    grid = guiCreateGridList(18, 65, w - 36, h - 145, false, window)
    guiGridListAddColumn(grid, "Veiculo", 0.42)
    guiGridListAddColumn(grid, "Modelo", 0.20)
    guiGridListAddColumn(grid, "Preco", 0.28)
    for _, item in ipairs(catalog or {}) do
        local row = guiGridListAddRow(grid)
        guiGridListSetItemText(grid, row, 1, tostring(item.name), false, false)
        guiGridListSetItemText(grid, row, 2, tostring(item.model), false, true)
        guiGridListSetItemText(grid, row, 3, "R$ " .. tostring(item.price), false, true)
        guiGridListSetItemData(grid, row, 1, tonumber(item.id))
    end
    buyButton = guiCreateButton(18, h - 65, 165, 38, "COMPRAR", false, window)
    guiSetProperty(buyButton, "NormalTextColour", "FFFFFFFF")
    guiSetProperty(buyButton, "HoverTextColour", "FFFFD65A")
    testButton = guiCreateButton(194, h - 65, 165, 38, "TEST-DRIVE", false, window)
    closeButton = guiCreateButton(w - 153, h - 65, 135, 38, "FECHAR", false, window)
    addEventHandler("onClientGUIClick", buyButton, function()
        local id = selectedId()
        if not id then outputChatBox("#D71920[MEKA] #FFFFFFSelecione um veiculo.", 255,255,255,true) return end
        triggerServerEvent("mekaGarage:requestBuy", resourceRoot, id)
    end, false)
    addEventHandler("onClientGUIClick", testButton, function()
        local id = selectedId()
        if not id then outputChatBox("#D71920[MEKA] #FFFFFFSelecione um veiculo.", 255,255,255,true) return end
        triggerServerEvent("mekaGarage:requestTestDrive", resourceRoot, id)
    end, false)
    addEventHandler("onClientGUIClick", closeButton, closeDealer, false)
    showCursor(true)
end)

addEvent("mekaGarage:purchaseResult", true)
addEventHandler("mekaGarage:purchaseResult", resourceRoot, function(success, message)
    if isElement(infoLabel) then
        guiSetText(infoLabel, tostring(message))
        guiLabelSetColor(infoLabel, success and 120 or 255, success and 220 or 100, success and 140 or 100)
    end
end)

addEventHandler("onClientResourceStop", resourceRoot, closeDealer)
