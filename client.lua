RegisterNetEvent("wezwanie:showNotification")
AddEventHandler("wezwanie:showNotification", function(adminName, reason)
    local scaleform = RequestScaleformMovie("mp_big_message_freemode")
    while not HasScaleformMovieLoaded(scaleform) do
        Wait(0)
    end

    BeginScaleformMovieMethod(scaleform, "SHOW_SHARD_WASTED_MP_MESSAGE")
    PushScaleformMovieMethodParameterString("~r~WEZWANIE")
    PushScaleformMovieMethodParameterString("Administrator: ~g~" .. adminName .. "~s~ zaprasza Cię na kanał pomocy!\nPowód: " .. reason .. "\nMasz 5 minut!")
    PopScaleformMovieFunctionVoid()

    local displayTime = GetGameTimer() + 30000  

    while GetGameTimer() < displayTime do
        Wait(0)
        DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255)
    end

    SetScaleformMovieAsNoLongerNeeded(scaleform)
end)
