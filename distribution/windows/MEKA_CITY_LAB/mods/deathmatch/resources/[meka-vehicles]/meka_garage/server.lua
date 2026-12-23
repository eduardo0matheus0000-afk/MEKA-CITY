local connection
local activeVehicles = {}
local testVehicles = {}
local dealerMarker
local dealerInside = {}

local function notify(player, message, r, g, b)
    outputChatBox("#D71920[MEKA] #FFFFFF" .. tostring(message), player, r or 255, g or 255, b or 255, true)
end

local function getAccountKey(player)
    local account = getPlayerAccount(player)
    if not account or isGuestAccount(account) then return false end
    return getAccountName(account)
end

local function getCatalogItem(id)
    for _, item in ipairs(MEKA_GARAGE.catalog) do
        if item.id == id then return item end
    end
    return false
end

local function getOwnedRows(accountName)
    local result = dbPoll(dbQuery(connection,
        "SELECT id, model, label, price FROM owned_vehicles WHERE account = ? ORDER BY id ASC",
        accountName), -1)
    return result or {}
end

local function isPlayerReady(player)
    if not isElement(player) then return false end
    if not connection then
        notify(player, "A garagem esta indisponivel no momento.")
        return false
    end
    if not getAccountKey(player) then
        notify(player, "Faca login em uma conta antes de usar a garagem.")
        return false
    end
    if isPedInVehicle(player) then
        notify(player, "Saia do veiculo primeiro.")
        return false
    end
    return true
end

addEventHandler("onResourceStart", resourceRoot, function()
    connection = dbConnect("sqlite", "meka_garage.db")
    if not connection then
        outputDebugString("[MEKA Garage] Falha ao abrir banco SQLite.", 1)
        return
    end
    dbExec(connection, [[
        CREATE TABLE IF NOT EXISTS garage_settings (
            setting TEXT PRIMARY KEY,
            value TEXT NOT NULL
        )
    ]])
    dbExec(connection, [[
        CREATE TABLE IF NOT EXISTS owned_vehicles (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            account TEXT NOT NULL,
            model INTEGER NOT NULL,
            label TEXT NOT NULL,
            price INTEGER NOT NULL,
            created_at TEXT DEFAULT CURRENT_TIMESTAMP
        )
    ]])
    local settings = dbPoll(dbQuery(connection, "SELECT value FROM garage_settings WHERE setting = ?", "dealer_position"), -1)
    if settings and settings[1] and settings[1].value then
        local x, y, z, interior, dimension = settings[1].value:match("^([^,]+),([^,]+),([^,]+),([^,]+),([^,]+)$")
        x, y, z, interior, dimension = tonumber(x), tonumber(y), tonumber(z), tonumber(interior), tonumber(dimension)
        if x and y and z and interior and dimension then
            dealerMarker = createMarker(x, y, z - 1, "cylinder", 2.0, 215, 25, 32, 150)
            setElementInterior(dealerMarker, interior)
            setElementDimension(dealerMarker, dimension)
            addEventHandler("onMarkerHit", dealerMarker, function(hitElement, matchingDimension)
                if matchingDimension and getElementType(hitElement) == "player" then
                    dealerInside[hitElement] = true
                    triggerClientEvent(hitElement, "mekaGarage:open", resourceRoot, MEKA_GARAGE.catalog)
                end
            end)
            addEventHandler("onMarkerLeave", dealerMarker, function(leaveElement)
                if getElementType(leaveElement) == "player" then dealerInside[leaveElement] = nil end
            end)
            outputDebugString("[MEKA Garage] Concessionaria carregada.")
        end
    else
        outputDebugString("[MEKA Garage] Local da concessionaria ainda nao definido. Admin: /meka_setloja")
    end
    outputDebugString("[MEKA Garage] Banco SQLite pronto.")
end)

local function isAdmin(player)
    local accountName = getAccountKey(player)
    local group = aclGetGroup("Admin")
    return accountName and group and isObjectInACLGroup("user." .. accountName, group)
end

local function isAtDealer(player)
    if dealerInside[player] then return true end
    notify(player, "Voce precisa estar dentro da concessionaria MEKA.")
    return false
end

addCommandHandler("meka_setloja", function(player)
    if not isAdmin(player) then
        notify(player, "Comando exclusivo da administracao.")
        return
    end
    if not connection then
        notify(player, "Banco da garagem indisponivel.")
        return
    end
    local x, y, z = getElementPosition(player)
    local interior, dimension = getElementInterior(player), getElementDimension(player)
    local value = table.concat({x, y, z, interior, dimension}, ",")
    dbExec(connection, "INSERT OR REPLACE INTO garage_settings (setting, value) VALUES (?, ?)", "dealer_position", value)
    if isElement(dealerMarker) then destroyElement(dealerMarker) end
    dealerMarker = createMarker(x, y, z - 1, "cylinder", 2.0, 215, 25, 32, 150)
    setElementInterior(dealerMarker, interior)
    setElementDimension(dealerMarker, dimension)
    dealerInside[player] = true
    addEventHandler("onMarkerHit", dealerMarker, function(hitElement, matchingDimension)
        if matchingDimension and getElementType(hitElement) == "player" then
            dealerInside[hitElement] = true
            triggerClientEvent(hitElement, "mekaGarage:open", resourceRoot, MEKA_GARAGE.catalog)
        end
    end)
    addEventHandler("onMarkerLeave", dealerMarker, function(leaveElement)
        if getElementType(leaveElement) == "player" then dealerInside[leaveElement] = nil end
    end)
    notify(player, "Ponto da concessionaria salvo nesta posicao.")
end)


addEvent("mekaGarage:requestBuy", true)
addEventHandler("mekaGarage:requestBuy", resourceRoot, function(id)
    local player = client
    if not isElement(player) or not dealerInside[player] or not isPlayerReady(player) then return end
    id = tonumber(id)
    if not id or id % 1 ~= 0 then return end
    local item = getCatalogItem(id)
    if not item then notify(player, "Veiculo invalido.") return end
    if getPlayerMoney(player) < item.price then notify(player, "Dinheiro insuficiente.") return end
    local accountName = getAccountKey(player)
    local ok = dbExec(connection,
        "INSERT INTO owned_vehicles (account, model, label, price) VALUES (?, ?, ?, ?)",
        accountName, item.model, item.name, item.price)
    if not ok then notify(player, "Falha ao registrar a compra.") return end
    takePlayerMoney(player, item.price)
    local rows = dbPoll(dbQuery(connection, "SELECT last_insert_rowid() AS id"), -1)
    local vehicleId = rows and rows[1] and tonumber(rows[1].id) or 0
    notify(player, "Compra realizada: " .. item.name .. " | ID " .. vehicleId)
    triggerClientEvent(player, "mekaGarage:purchaseResult", resourceRoot, true, "Compra realizada com sucesso!")
end)

addEvent("mekaGarage:requestTestDrive", true)
addEventHandler("mekaGarage:requestTestDrive", resourceRoot, function(id)
    local player = client
    if not isElement(player) or not dealerInside[player] or not isPlayerReady(player) then return end
    id = tonumber(id)
    local item = id and getCatalogItem(id)
    if not item then notify(player, "Veiculo invalido.") return end
    if isElement(testVehicles[player]) then notify(player, "Voce ja esta em um test-drive.") return end
    local x, y, z = getElementPosition(player)
    local _, _, rz = getElementRotation(player)
    local vehicle = createVehicle(item.model, x + 4, y + 4, z + 0.5, 0, 0, rz)
    if not vehicle then notify(player, "Nao foi possivel iniciar o test-drive.") return end
    setElementInterior(vehicle, getElementInterior(player))
    setElementDimension(vehicle, getElementDimension(player))
    setVehiclePlateText(vehicle, "TESTE")
    setElementData(vehicle, "mekaGarage:testDrive", true, false)
    testVehicles[player] = vehicle
    warpPedIntoVehicle(player, vehicle)
    notify(player, "Test-drive de " .. item.name .. " iniciado por 60 segundos.")
    setTimer(function(target, testVehicle)
        if isElement(testVehicle) then destroyElement(testVehicle) end
        if testVehicles[target] == testVehicle then testVehicles[target] = nil end
        if isElement(target) then notify(target, "Seu test-drive terminou.") end
    end, 60000, 1, player, vehicle)
end)


-- Lista privada dos veiculos da conta autenticada.
addEvent("mekaGarage:requestCatalog", true)
addEventHandler("mekaGarage:requestCatalog", resourceRoot, function()
    local player = client
    if not isElement(player) then return end
    if not dealerInside[player] then
        notify(player, "Va ate a concessionaria para abrir o catalogo.")
        return
    end
    triggerClientEvent(player, "mekaGarage:open", resourceRoot, MEKA_GARAGE.catalog)
end)

addEvent("mekaGarage:requestOwned", true)
addEventHandler("mekaGarage:requestOwned", resourceRoot, function()
    local player = client
    if not isElement(player) or not connection then return end
    local accountName = getAccountKey(player)
    if not accountName then
        notify(player, "Faca login para acessar sua garagem.")
        return
    end
    local rows = getOwnedRows(accountName)
    local owned = {}
    for _, row in ipairs(rows) do
        owned[#owned + 1] = {
            id = tonumber(row.id),
            model = tonumber(row.model),
            label = tostring(row.label),
            state = isElement(activeVehicles[tonumber(row.id)]) and "FORA" or "GUARDADO"
        }
    end
    triggerClientEvent(player, "mekaGarage:ownedList", resourceRoot, owned)
end)

addEvent("mekaGarage:requestRetrieve", true)
addEventHandler("mekaGarage:requestRetrieve", resourceRoot, function(rawId)
    local player = client
    if not isElement(player) or not isPlayerReady(player) then return end
    local id = tonumber(rawId)
    if not id or id % 1 ~= 0 then return end
    local accountName = getAccountKey(player)
    local rows = dbPoll(dbQuery(connection,
        "SELECT id, model, label FROM owned_vehicles WHERE id = ? AND account = ?",
        id, accountName), -1)
    if not rows or not rows[1] then
        notify(player, "Veiculo nao encontrado na sua garagem.")
        return
    end
    if isElement(activeVehicles[id]) then
        notify(player, "Esse veiculo ja esta fora da garagem.")
        return
    end
    local x, y, z = getElementPosition(player)
    local _, _, rz = getElementRotation(player)
    local distance = MEKA_GARAGE.spawnDistance
    local vehicle = createVehicle(tonumber(rows[1].model),
        x + math.cos(math.rad(rz)) * distance,
        y + math.sin(math.rad(rz)) * distance, z + 0.5, 0, 0, rz)
    if not vehicle then
        notify(player, "Falha ao criar o veiculo. Avise a administracao.")
        return
    end
    setElementDimension(vehicle, getElementDimension(player))
    setElementInterior(vehicle, getElementInterior(player))
    setElementData(vehicle, "mekaGarage:owner", accountName, false)
    setElementData(vehicle, "mekaGarage:id", id, false)
    activeVehicles[id] = vehicle
    addEventHandler("onElementDestroy", vehicle, function()
        if activeVehicles[id] == source then activeVehicles[id] = nil end
    end)
    setVehiclePlateText(vehicle, "MEKA " .. tostring(id))
    warpPedIntoVehicle(player, vehicle)
    notify(player, rows[1].label .. " retirado da garagem.")
    triggerClientEvent(player, "mekaGarage:garageActionResult", resourceRoot, "Veiculo retirado com sucesso.")
end)

addEvent("mekaGarage:requestStore", true)
addEventHandler("mekaGarage:requestStore", resourceRoot, function(rawId)
    local player = client
    if not isElement(player) or not getAccountKey(player) or not isPedInVehicle(player) then
        if isElement(player) then notify(player, "Entre no seu veiculo como motorista para guarda-lo.") end
        return
    end
    local id = tonumber(rawId)
    local vehicle = getPedOccupiedVehicle(player)
    if not id or id % 1 ~= 0 or not isElement(vehicle) then return end
    if getVehicleOccupant(vehicle, 0) ~= player then
        notify(player, "Somente o motorista pode guardar o veiculo.")
        return
    end
    if getElementData(vehicle, "mekaGarage:testDrive") then
        notify(player, "Veiculo de test-drive nao pode ser guardado.")
        return
    end
    local owner = getElementData(vehicle, "mekaGarage:owner")
    local vehicleId = tonumber(getElementData(vehicle, "mekaGarage:id"))
    if owner ~= getAccountKey(player) or vehicleId ~= id or activeVehicles[id] ~= vehicle then
        notify(player, "O veiculo selecionado nao e o seu veiculo atual.")
        return
    end
    removePedFromVehicle(player)
    destroyElement(vehicle)
    notify(player, "Veiculo ID " .. id .. " guardado.")
    triggerClientEvent(player, "mekaGarage:garageActionResult", resourceRoot, "Veiculo guardado com sucesso.")
end)

addCommandHandler("catalogo", function(player)
    if not isAtDealer(player) then return end
    if not getAccountKey(player) then
        notify(player, "Entre na sua conta para consultar a concessionaria.")
        return
    end
    notify(player, "CATALOGO — use /comprarcarro ID")
    for _, item in ipairs(MEKA_GARAGE.catalog) do
        outputChatBox("#F5C542[" .. item.id .. "] #FFFFFF" .. item.name ..
            " — " .. MEKA_GARAGE.currency .. " " .. item.price, player, 255, 255, 255, true)
    end
end)

addCommandHandler("comprarcarro", function(player, _, rawId)
    if not isAtDealer(player) or not isPlayerReady(player) then return end
    local id = tonumber(rawId)
    if not id or id % 1 ~= 0 then
        notify(player, "Use: /comprarcarro ID")
        return
    end
    local item = getCatalogItem(id)
    if not item then
        notify(player, "Esse modelo nao existe no catalogo.")
        return
    end
    if getPlayerMoney(player) < item.price then
        notify(player, "Dinheiro insuficiente.")
        return
    end
    local accountName = getAccountKey(player)
    if not dbExec(connection,
        "INSERT INTO owned_vehicles (account, model, label, price) VALUES (?, ?, ?, ?)",
        accountName, item.model, item.name, item.price) then
        notify(player, "Nao foi possivel registrar a compra. Tente novamente.")
        return
    end
    takePlayerMoney(player, item.price)
    local rows = dbPoll(dbQuery(connection, "SELECT last_insert_rowid() AS id"), -1)
    local vehicleId = rows and rows[1] and tonumber(rows[1].id) or 0
    notify(player, "Compra registrada: " .. item.name .. " (ID da garagem: " .. vehicleId .. ").")
    notify(player, "Use /garagem para retirar seu veiculo.")
end)


addCommandHandler("testdrive", function(player, _, rawId)
    if not isAtDealer(player) or not isPlayerReady(player) then return end
    if isElement(testVehicles[player]) then
        notify(player, "Voce ja esta em um test-drive.")
        return
    end
    local id = tonumber(rawId)
    local item = id and getCatalogItem(id)
    if not item then
        notify(player, "Use: /testdrive ID do catalogo.")
        return
    end
    local x, y, z = getElementPosition(player)
    local _, _, rz = getElementRotation(player)
    local vehicle = createVehicle(item.model, x + 4, y + 4, z + 0.5, 0, 0, rz)
    if not vehicle then
        notify(player, "Nao foi possivel iniciar o test-drive.")
        return
    end
    setElementInterior(vehicle, getElementInterior(player))
    setElementDimension(vehicle, getElementDimension(player))
    setVehiclePlateText(vehicle, "TESTE")
    setElementData(vehicle, "mekaGarage:testDrive", true, false)
    testVehicles[player] = vehicle
    warpPedIntoVehicle(player, vehicle)
    notify(player, "Test-drive de " .. item.name .. " iniciado. Duracao: 60 segundos.")
    setTimer(function(target, testVehicle)
        if isElement(testVehicle) then destroyElement(testVehicle) end
        if testVehicles[target] == testVehicle then testVehicles[target] = nil end
        if isElement(target) then
            if isPedInVehicle(target) == false then
                notify(target, "Seu test-drive terminou.")
            else
                notify(target, "Seu test-drive terminou. O veiculo foi recolhido.")
            end
        end
    end, 60000, 1, player, vehicle)
end)

addEventHandler("onPlayerQuit", root, function()
    dealerInside[source] = nil
    if isElement(testVehicles[source]) then destroyElement(testVehicles[source]) end
    testVehicles[source] = nil
end)

addCommandHandler("garagem", function(player)
    if not isPlayerReady(player) then return end
    local rows = getOwnedRows(getAccountKey(player))
    if #rows == 0 then
        notify(player, "Sua garagem esta vazia. Use /catalogo para ver os veiculos.")
        return
    end
    notify(player, "SEUS VEICULOS — use /retirarcarro ID")
    for _, row in ipairs(rows) do
        outputChatBox("#F5C542[ID " .. row.id .. "] #FFFFFF" .. row.label ..
            " | modelo " .. row.model, player, 255, 255, 255, true)
    end
end)

addCommandHandler("retirarcarro", function(player, _, rawId)
    if not isPlayerReady(player) then return end
    local id = tonumber(rawId)
    if not id or id % 1 ~= 0 then
        notify(player, "Use: /retirarcarro ID")
        return
    end
    local rows = dbPoll(dbQuery(connection,
        "SELECT id, model, label FROM owned_vehicles WHERE id = ? AND account = ?",
        id, getAccountKey(player)), -1)
    if not rows or not rows[1] then
        notify(player, "Veiculo nao encontrado na sua garagem.")
        return
    end
    if isElement(activeVehicles[id]) then
        notify(player, "Esse veiculo ja esta fora da garagem.")
        return
    end
    local x, y, z = getElementPosition(player)
    local _, _, rz = getElementRotation(player)
    local distance = MEKA_GARAGE.spawnDistance
    local vehicle = createVehicle(tonumber(rows[1].model), x + math.cos(math.rad(rz)) * distance,
        y + math.sin(math.rad(rz)) * distance, z + 0.5, 0, 0, rz)
    if not vehicle then
        notify(player, "Falha ao criar o veiculo. Avise a administracao.")
        return
    end
    setElementDimension(vehicle, getElementDimension(player))
    setElementInterior(vehicle, getElementInterior(player))
    setElementData(vehicle, "mekaGarage:owner", getAccountKey(player), false)
    setElementData(vehicle, "mekaGarage:id", id, false)
    activeVehicles[id] = vehicle
    addEventHandler("onElementDestroy", vehicle, function()
        if activeVehicles[id] == source then activeVehicles[id] = nil end
    end)
    setVehiclePlateText(vehicle, "MEKA " .. tostring(id))
    warpPedIntoVehicle(player, vehicle)
    notify(player, rows[1].label .. " retirado da garagem.")
end)

addCommandHandler("guardarcarro", function(player)
    if not isPedInVehicle(player) then
        notify(player, "Entre no seu veiculo como motorista para guarda-lo.")
        return
    end
    local vehicle = getPedOccupiedVehicle(player)
    if getElementData(vehicle, "mekaGarage:testDrive") then
        notify(player, "Veiculo de test-drive nao pode ser guardado.")
        return
    end
    if getVehicleOccupant(vehicle, 0) ~= player then
        notify(player, "Somente o motorista pode guardar o veiculo.")
        return
    end
    local owner = getElementData(vehicle, "mekaGarage:owner")
    local vehicleId = tonumber(getElementData(vehicle, "mekaGarage:id"))
    if not getAccountKey(player) or owner ~= getAccountKey(player) or not vehicleId then
        notify(player, "Esse veiculo nao pertence a sua garagem.")
        return
    end
    removePedFromVehicle(player)
    destroyElement(vehicle)
    notify(player, "Veiculo ID " .. vehicleId .. " guardado.")
end)

addCommandHandler("vendercarro", function(player, _, rawId)
    if not isPlayerReady(player) then return end
    local id = tonumber(rawId)
    if not id or id % 1 ~= 0 then
        notify(player, "Use: /vendercarro ID")
        return
    end
    local rows = dbPoll(dbQuery(connection,
        "SELECT id, label, price FROM owned_vehicles WHERE id = ? AND account = ?",
        id, getAccountKey(player)), -1)
    if not rows or not rows[1] then
        notify(player, "Veiculo nao encontrado na sua garagem.")
        return
    end
    if isElement(activeVehicles[id]) then
        notify(player, "Guarde o veiculo antes de vende-lo.")
        return
    end
    local refund = math.floor(tonumber(rows[1].price) * 0.5)
    dbExec(connection, "DELETE FROM owned_vehicles WHERE id = ? AND account = ?", id, getAccountKey(player))
    givePlayerMoney(player, refund)
    notify(player, rows[1].label .. " vendido por " .. MEKA_GARAGE.currency .. " " .. refund .. ".")
end)

addEventHandler("onResourceStop", resourceRoot, function()
    for player, vehicle in pairs(testVehicles) do
        if isElement(vehicle) then destroyElement(vehicle) end
        testVehicles[player] = nil
    end
    if connection then
        destroyElement(connection)
        connection = nil
    end
end)
