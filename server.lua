local ESX = exports["es_extended"]:getSharedObject()

-- --- STANDARDEINSTELLUNGEN ---
local CurrentWeather = "EXTRASUNNY"
local TimeHour = 12
local TimeMinute = 0
local IsBlackout = false

local RealTimeSync = true 
local DynamicWeatherEnabled = true 
local WeatherChangeTimer = 20 

local AvailableWeathers = {
    "EXTRASUNNY", "CLEAR", "CLOUDS", "SMOG", "FOGGY", 
    "OVERCAST", "RAIN", "THUNDER", "CLEARING"
}

-- --- LOOPS ---

-- Echtzeit-Loop
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10000) 
        
        if RealTimeSync then
            local timeTable = os.date("*t") 
            
            if TimeMinute ~= timeTable.min or TimeHour ~= timeTable.hour then
                TimeHour = timeTable.hour
                TimeMinute = timeTable.min
                TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
            end
        end
    end
end)

-- Dynamischer Wetter-Loop
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(WeatherChangeTimer * 60 * 1000)
        if DynamicWeatherEnabled then
            local randomWeather = AvailableWeathers[math.random(1, #AvailableWeathers)]
            CurrentWeather = randomWeather
            TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
            print("Aurora Wetterautomatik: " .. CurrentWeather)
        end
    end
end)

-- Sicherheitssync (schickt alle 10 Sek die Daten an alle)
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10000) 
        TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
    end
end)

-- Event für neu joinende Spieler
RegisterNetEvent('aurora_weather:requestSync')
AddEventHandler('aurora_weather:requestSync', function()
    TriggerClientEvent('aurora_weather:syncAll', source, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
end)

-- --- ESX ADMIN COMMANDS ---

ESX.RegisterCommand('weather', 'admin', function(xPlayer, args, showError)
    if args.wettertyp then
        CurrentWeather = string.upper(args.wettertyp)
        TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
        xPlayer.showNotification('Wetter geändert zu ~y~' .. CurrentWeather)
    end
end, true, {
    help = 'Ändert das Server-Wetter', 
    arguments = {{name = 'wettertyp', help = 'EXTRASUNNY, CLEAR, CLOUDS, RAIN, THUNDER, etc.', type = 'string'}}
})

ESX.RegisterCommand('time', 'admin', function(xPlayer, args, showError)
    local h = args.stunde
    local m = args.minute or 0
    if h >= 0 and h <= 23 and m >= 0 and m <= 59 then
        RealTimeSync = false 
        TimeHour = h
        TimeMinute = m
        TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
        xPlayer.showNotification(('Zeit auf ~y~%02d:%02d~s~ Uhr geändert (Echtzeit pausiert).'):format(TimeHour, TimeMinute))
    else
        showError('Ungültige Zeit!')
    end
end, true, {
    help = 'Ändert die Server-Zeit (pausiert Echtzeit)', 
    arguments = {
        {name = 'stunde', help = 'Stunde (0-23)', type = 'number'},
        {name = 'minute', help = 'Minute (0-59)', type = 'number', optional = true}
    }
})

ESX.RegisterCommand('realtime', 'admin', function(xPlayer, args, showError)
    RealTimeSync = not RealTimeSync
    if RealTimeSync then
        local timeTable = os.date("*t")
        TimeHour = timeTable.hour
        TimeMinute = timeTable.min
        TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
        xPlayer.showNotification('Echtzeit-Synchronisation ~g~AKTIVIERT')
    else
        xPlayer.showNotification('Echtzeit-Synchronisation ~r~DEAKTIVIERT')
    end
end, true, {help = 'Schaltet die echte Uhrzeit an oder aus'})

ESX.RegisterCommand('blackout', 'admin', function(xPlayer, args, showError)
    IsBlackout = not IsBlackout
    TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
    if IsBlackout then
        xPlayer.showNotification('Blackout ~r~AKTIVIERT~s~. Die Stadt ist dunkel!')
    else
        xPlayer.showNotification('Blackout ~g~DEAKTIVIERT~s~. Das Licht brennt wieder.')
    end
end, true, {help = 'Schaltet den stadtweiten Stromausfall ein/aus'})

ESX.RegisterCommand('autoweather', 'admin', function(xPlayer, args, showError)
    DynamicWeatherEnabled = not DynamicWeatherEnabled
    if DynamicWeatherEnabled then
        xPlayer.showNotification('Automatischer Wetterwechsel ~g~AKTIVIERT')
    else
        xPlayer.showNotification('Automatischer Wetterwechsel ~r~PAUSIERT')
    end
end, true, {help = 'Pausiert/Startet den automatischen Wetterwechsel'})

ESX.RegisterCommand('tsunami', 'admin', function(xPlayer, args, showError)
    local minuten = args.minuten or 5

    RealTimeSync = false
    CurrentWeather = "THUNDER"
    TimeHour = 23
    TimeMinute = 0
    IsBlackout = true 

    TriggerClientEvent('aurora_weather:syncAll', -1, CurrentWeather, TimeHour, TimeMinute, IsBlackout)
    TriggerClientEvent('aurora_weather:tsunamiWarning', -1, minuten)
    
    xPlayer.showNotification('Tsunami-Warnung für ~y~' .. minuten .. ' Minuten~s~ ausgelöst!')
end, true, {
    help = 'Löst die Tsunami-Warnung (Server Restart) aus', 
    arguments = {
        {name = 'minuten', help = 'Minuten bis zum Restart (Standard: 5)', type = 'number', optional = true}
    }
})