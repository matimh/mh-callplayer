local webhookURL = "https://discord.com/api/webhooks/1412501886266769408/RkmdE-huSDhE3319-jdCRltXYTULtis9we4OAYvFW3FPTC7EL9hn5G8N_8n7l8TeWApW"

function sendDiscordLog(admin, target, reason, discordID)
    local pingMessage = discordID and ("<@" .. discordID .. ">") or "Gracz"

    PerformHttpRequest(webhookURL, function(err, text, headers) end, 'POST', json.encode({
        username = "mh-call",
        embeds = {
            {
                title = "Wezwanie na kanał pomocy",
                description = "**Administrator:** " .. admin .. "\n**Gracz:** " .. pingMessage .. "\n**Powód:** " .. reason,
                color = 15158332, 
                footer = { text = os.date("%Y-%m-%d %X") }
            }
        },
        content = pingMessage  
    }), { ['Content-Type'] = 'application/json' })
end

RegisterCommand("call", function(source, args, rawCommand)
    if #args < 2 then
        TriggerClientEvent('chat:addMessage', source, { args = { "^1SYSTEM", "Użyj: /call [ID] [powód]" } })
        return
    end

    local targetId = tonumber(args[1])
    local reason = table.concat(args, " ", 2)
    local adminName = GetPlayerName(source)
    local targetName = GetPlayerName(targetId)
    
    local discordID = getPlayerDiscordID(targetId) 

    if targetName then
        TriggerClientEvent("wezwanie:showNotification", targetId, adminName, reason)

        sendDiscordLog(adminName, targetName, reason, discordID)

        TriggerClientEvent('chat:addMessage', source, { args = { "^2SYSTEM", "Wezwałeś gracza " .. targetName .. " do kontroli." } })
    else
        TriggerClientEvent('chat:addMessage', source, { args = { "^1SYSTEM", "Nie znaleziono gracza o podanym ID." } })
    end
end, true)

function getPlayerDiscordID(playerId)
    for _, identifier in ipairs(GetPlayerIdentifiers(playerId)) do
        if string.find(identifier, "discord:") then
            return string.gsub(identifier, "discord:", "")
        end
    end
    return nil 
end
