if Config.dispatchScript == "op-policejob" then
    function sendDispatchAlert(title, message, blipData)
        if GetResourceState("op-policejob") ~= "started" then
            print("^3[op-drugselling] op-policejob not started, skipping dispatch^0")
            return
        end

        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        local streetHash, crossingHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
        local streetName = GetStreetNameFromHashKey(streetHash)
        local crossingName = crossingHash and crossingHash ~= 0 and GetStreetNameFromHashKey(crossingHash) or nil

        local street = streetName or "Unknown location"
        if crossingName and crossingName ~= "" then
            street = ("%s / %s"):format(street, crossingName)
        end

        local ok, err = pcall(function()
            exports['op-policejob']:SendDispatchAlert({
                header = title or "Drug Dealing In Progress",
                desc = message or "Someone is selling drugs in the reported area.",
                code = "10-66",
                priority = 2,
                job = "police",
                coords = coords,
                street = street,
            })
        end)

        if not ok then
            print(("[op-drugselling] op-policejob SendDispatchAlert error: %s"):format(tostring(err)))
        end
    end
end