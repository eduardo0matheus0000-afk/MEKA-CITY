-- MEKA CITY: teleporte administrativo para a area do mapa noobspawn
-- Comando no jogo: /mspawn
addCommandHandler("mspawn", function(player)
    local account = getPlayerAccount(player)
    if not account or isGuestAccount(account) then
        outputChatBox("[MEKA CITY] Faca login primeiro.", player, 255, 80, 80)
        return
    end

    local accountName = getAccountName(account)
    local adminGroup = aclGetGroup("Admin")
    if not adminGroup or not isObjectInACLGroup("user." .. accountName, adminGroup) then
        outputChatBox("[MEKA CITY] Acesso permitido somente para administradores.", player, 255, 80, 80)
        return
    end

    fadeCamera(player, false, 0.5)
    setTimer(function(p)
        if not isElement(p) then return end
        setElementInterior(p, 0)
        setElementDimension(p, 0)
        setElementPosition(p, 1400, -1500, 20)
        setCameraTarget(p, p)
        fadeCamera(p, true, 0.5)
        outputChatBox("[MEKA CITY] Voce chegou a area de teste do spawn.", p, 80, 220, 120)
    end, 600, 1, player)
end)
