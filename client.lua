local CurrentWeather = "EXTRASUNNY"
local LastWeather = "EXTRASUNNY"
local TimeHour = 12
local TimeMinute = 0
local IsBlackout = false

-- Beim Joinen Daten anfragen
Citizen.CreateThread(function()
    TriggerServerEvent('aurora_weather:requestSync')
end)

-- Empfange ALLE Daten vom Server
RegisterNetEvent('aurora_weather:syncAll')
AddEventHandler('aurora_weather:syncAll', function(weather, hour, minute, blackout)
    CurrentWeather = weather
    TimeHour = hour
    TimeMinute = minute
    IsBlackout = blackout
end)

-- Tsunami Warnung Event (Sound & fette Bildschirmanzeige)
RegisterNetEvent('aurora_weather:tsunamiWarning')
AddEventHandler('aurora_weather:tsunamiWarning', function(minuten)
    PlaySoundFrontend(-1, "Bed", "WastedSounds", 1)
    
    Citizen.CreateThread(function()
        local scaleform = RequestScaleformMovie("mp_big_message_freemode")
        while not HasScaleformMovieLoaded(scaleform) do
            Citizen.Wait(0)
        end
        
        BeginScaleformMovieMethod(scaleform, "SHOW_SHARD_WASTED_MP_MESSAGE")
        PushScaleformMovieMethodParameterString("~r~TSUNAMI WARNUNG")
        PushScaleformMovieMethodParameterString("Bitte suche Schutz. Die Stadt wird in " .. minuten .. " Minuten überflutet (Server Restart).")
        EndScaleformMovieMethod()

        local showDuration = GetGameTimer() + 10000 
        while GetGameTimer() < showDuration do
            Citizen.Wait(0)
            DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255, 0)
        end
        
        SetScaleformMovieAsNoLongerNeeded(scaleform)
    end)
end)

-- Der Haupt-Loop für den Client
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(100) 
        
        -- Zeit überschreiben
        NetworkOverrideClockTime(TimeHour, TimeMinute, 0)
        
        -- Blackout überschreiben
        SetArtificialLightsState(IsBlackout)
        SetArtificialLightsStateAffectsVehicles(false)
        
        -- Fließender Wetter-Übergang
        if LastWeather ~= CurrentWeather then
            SetWeatherTypeOverTime(CurrentWeather, 15.0)
            Citizen.Wait(15000) 
            LastWeather = CurrentWeather
        end
        
        -- Wetter persistent halten
        ClearOverrideWeather()
        ClearWeatherTypePersist()
        SetWeatherTypePersist(LastWeather)
        SetWeatherTypeNow(LastWeather)
        SetWeatherTypeNowPersist(LastWeather)
    end
end)