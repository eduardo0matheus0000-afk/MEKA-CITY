local window, grid, infoLabel
local buyButton, testButton, garageButton, closeButton
local retrieveButton, storeButton, refreshButton, backButton
local currentMode = "catalog"
local selectedVehicleId
local ownedRows = {}

local function closeDealer()
    if isElement(window) then destroyElement(window) end
    window, grid, infoLabel = nil, nil, nil
    buyButton, testButton, garageButton, closeButton = nil, nil, nil, nil
    retrieveButton, storeButton, refreshButton, backButton = nil, nil, nil, nil
    showCursor(false)
end

local function selectedId()
    if not isElement(grid) then return false end
    local row = guiGridListGetSelectedItem(grid)
    if not row or row < 0 then return false end
    return tonumber(guiGridListGetItemData(grid, row, 1))
end

local function createBase(title, subtitle)
    closeDealer()
    local sw, sh = guiGetScreenSize()
    local w, h = math.min(760, sw - 30), math.min(470, sh - 40)
    local x, y = (sw - w) / 2, (sh - h) / 2
    window = guiCreateWindow(x, y, w, h, title, false)
    guiWindowSetSizable(window, false)
    guiSetProperty(window, "CaptionColour", "FFE6E6E6")
    infoLabel = guiCreateLabel(18, 30, w - 36, 28, subtitle, false, window)
    guiLabelSetColor(infoLabel, 225, 225, 225)
    grid = guiCreateGridList(18, 65, w - 36, h - 145, false, window)
    showCursor(true)
    return w, h
end

local function showCatalog(catalog)
    currentMode = "catalog"
    local w, h = createBase("MEKA CITY  |  CONCESSIONARIA",
        "Escolha seu proximo veiculo. Test-drive gratuito de 60 segundos.")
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
    buyButton = guiCreateButton(18, h - 65, 140, 38, "COMPRAR", false, window)
    testButton = guiCreateButton(168, h - 65, 140, 38, "TEST-DRIVE", false, window)
    garageButton = guiCreateButton(318, h - 65, 165, 38, "MINHA GARAGEM", false, window)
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
    addEventHandler("onClientGUIClick", garageButton, function()
        showOwned()
    end, false)
    addEventHandler("onClientGUIClick", closeButton, closeDealer, false)
end

function showOwned()
    currentMode = "owned"
    local w, h = createBase("MEKA CITY  |  MINHA GARAGEM",
        "Seus veiculos ficam vinculados a sua conta. /minhagaragem abre esta tela.")
    guiGridListAddColumn(grid, "ID", 0.14)
    guiGridListAddColumn(grid, "Veiculo", 0.48)
    guiGridListAddColumn(grid, "Estado", 0.25)
    retrieveButton = guiCreateButton(18, h - 65, 140, 38, "RETIRAR", false, window)
    storeButton = guiCreateButton(168, h - 65, 140, 38, "GUARDAR", false, window)
    refreshButton = guiCreateButton(318, h - 65, 140, 38, "ATUALIZAR", false, window)
    backButton = guiCreateButton(468, h - 65, 120, 38, "VOLTAR", false, window)
    closeButton = guiCreateButton(w - 153, h - 65, 135, 38, "FECHAR", false, window)
    addEventHandler("onClientGUIClick", retrieveButton, function()
        local id = selectedId()
        if not id then outputChatBox("#D71920[MEKA] #FFFFFFSelecione um veiculo.", 255,255,255,true) return end
        triggerServerEvent("mekaGarage:requestRetrieve", resourceRoot, id)
    end, false)
    addEventHandler("onClientGUIClick", storeButton, function()
        local id = selectedId()
        if not id then outputChatBox("#D71920[MEKA] #FFFFFFSelecione o veiculo que deseja guardar.", 255,255,255,true) return end
        triggerServerEvent("mekaGarage:requestStore", resourceRoot, id)
    end, false)
    addEventHandler("onClientGUIClick", refreshButton, function()
        triggerServerEvent("mekaGarage:requestOwned", resourceRoot)
    end, false)
    addEventHandler("onClientGUIClick", backButton, function()
        triggerServerEvent("mekaGarage:requestCatalog", resourceRoot)
    end, false)
    addEventHandler("onClientGUIClick", closeButton, closeDealer, false)
    triggerServerEvent("mekaGarage:requestOwned", resourceRoot)
end

addEvent("mekaGarage:open", true)
addEventHandler("mekaGarage:open", resourceRoot, function(catalog)
    showCatalog(catalog)
end)

addEvent("mekaGarage:ownedList", true)
addEventHandler("mekaGarage:ownedList", resourceRoot, function(rows)
    if currentMode ~= "owned" or not isElement(grid) then return end
    ownedRows = rows or {}
    guiGridListClear(grid)
    for _, item in ipairs(ownedRows) do
        local row = guiGridListAddRow(grid)
        guiGridListSetItemText(grid, row, 1, tostring(item.id), false, true)
        guiGridListSetItemText(grid, row, 2, tostring(item.label) .. " (" .. tostring(item.model) .. ")", false, false)
        guiGridListSetItemText(grid, row, 3, tostring(item.state), false, false)
        guiGridListSetItemData(grid, row, 1, tonumber(item.id))
    end
    if #ownedRows == 0 and isElement(infoLabel) then
        guiSetText(infoLabel, "Sua garagem esta vazia. Compre um veiculo na concessionaria.")
    elseif isElement(infoLabel) then
        guiSetText(infoLabel, "Selecione um veiculo. Para guardar, esteja como motorista dele.")
    end
end)

addEvent("mekaGarage:purchaseResult", true)
addEventHandler("mekaGarage:purchaseResult", resourceRoot, function(success, message)
    if isElement(infoLabel) then
        guiSetText(infoLabel, tostring(message))
        guiLabelSetColor(infoLabel, success and 120 or 255, success and 220 or 100, success and 140 or 100)
    end
end)

addEvent("mekaGarage:garageActionResult", true)
addEventHandler("mekaGarage:garageActionResult", resourceRoot, function(message)
    if isElement(infoLabel) then guiSetText(infoLabel, tostring(message)) end
    if currentMode == "owned" then
        triggerServerEvent("mekaGarage:requestOwned", resourceRoot)
    end
end)

addCommandHandler("minhagaragem", function()
    showOwned()
end)

addEventHandler("onClientResourceStop", resourceRoot, closeDealer)
