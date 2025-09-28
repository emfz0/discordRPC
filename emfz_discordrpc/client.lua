addEventHandler("onClientResourceStart", resourceRoot, function()
    local app_id = "appid"
    if setDiscordApplicationID(app_id) then
        setDiscordRichPresenceAsset("logoname", "servername")
        setDiscordRichPresenceButton(1, "Connect Server", "mtasa://ip:port")
        setDiscordRichPresenceButton(2, "Discord", "https://discord.gg/discord") 
        updateRPC()
    end 
end)
  
function updateRPC()
    local name = getPlayerName(localPlayer)
    local id = getElementData(localPlayer, "playerid") or "0"
    setDiscordRichPresenceState("in the game " .. #getElementsByType("player") .. "/1000") 
    setDiscordRichPresenceDetails("character: "..name.." ("..id..")")
end
setTimer(updateRPC, 5000, 0)
