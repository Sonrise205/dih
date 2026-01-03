--[[
    PATCH EXAMPLES - Specific fixes for identified vulnerabilities
    
    This file contains before/after examples for patching the vulnerable
    remote handlers found in the analyzed scripts.
    
    IMPORTANT: These patches should be applied to the SERVER-SIDE handlers,
    not the client scripts. The client scripts analyzed show what data is
    being sent; the server must validate what it receives.
]]

--============================================================================
-- VULNERABILITY #1: dropsModule931.luau - Personal Best Submission
--============================================================================

--[[
    VULNERABLE CLIENT CODE (dropsModule931.luau lines 51-54):
    
    replicatedStorage.questStuff.QuestList.xmas2025.stuff.multifunction:FireServer("submitPersonalBest", {
        id = v13, 
        pb = v16
    })
    
    EXPLOIT: An attacker can send:
    - { id = workspace, pb = 0 }          -- Instance injection
    - { id = 1, pb = 0/0 }                -- NaN injection  
    - { id = "\255", pb = 0 }             -- Malformed UTF-8
    - { id = 1, pb = nil }                -- Nil injection
]]

-- BEFORE (Vulnerable server handler):
local function VULNERABLE_HandleMultifunction(player, action, data)
    if action == "submitPersonalBest" then
        -- Directly saves without validation!
        playerData[player.UserId].personalBests[data.id] = data.pb
        DataStore:SetAsync(player.UserId, playerData[player.UserId])
    end
end

-- AFTER (Patched server handler):
local SecurityPatch = require(script.Parent.SECURITY_PATCH)

local function PATCHED_HandleMultifunction(player, action, data)
    -- Validate action type
    if type(action) ~= "string" then
        return
    end
    
    if action == "submitPersonalBest" then
        -- Validate data is a table
        if type(data) ~= "table" then
            warn("[Security] Invalid data type from", player.Name)
            return
        end
        
        -- Validate 'id' field (should be string or integer)
        local id = data.id
        if type(id) == "string" then
            -- Check UTF-8 validity and length
            if not SecurityPatch.ValidateString(id, 100) then
                warn("[Security] Invalid id string from", player.Name)
                return
            end
        elseif type(id) == "number" then
            -- Check for NaN and valid range
            if not SecurityPatch.ValidateInteger(id, 1, 999999) then
                warn("[Security] Invalid id number from", player.Name)
                return
            end
        else
            warn("[Security] Invalid id type from", player.Name)
            return
        end
        
        -- Validate 'pb' (personal best) field
        local pb = data.pb
        if not SecurityPatch.ValidateNumber(pb, 0, 999999) then
            warn("[Security] Invalid pb value from", player.Name)
            return
        end
        
        -- Safe to save
        playerData[player.UserId].personalBests[id] = pb
        DataStore:SetAsync(player.UserId, playerData[player.UserId])
    end
end

--============================================================================
-- VULNERABILITY #2: Boombox651.luau - PlaySong Handler
--============================================================================

--[[
    VULNERABLE CODE (Boombox651.luau lines 76-97):
    
    ServerConnection.OnServerInvoke = function(v19, v20, v21)
        if v19 ~= l_Player_0 or not v20 or not v21 then
            return;
        else
            if v20 == "PlaySong" and v21 then
                local v22 = tonumber(v21.Input) or "";
                -- Uses v22 directly...
    
    ISSUES:
    - Only checks v21 is truthy, not that it's a table
    - Doesn't validate v21.Input type before accessing
    - No length limits on input
]]

-- BEFORE (Vulnerable):
local function VULNERABLE_BoomboxHandler(player, action, data)
    if player ~= expectedPlayer or not action or not data then
        return
    end
    
    if action == "PlaySong" and data then
        local audioId = tonumber(data.Input) or ""
        -- Process audioId...
    end
end

-- AFTER (Patched):
local function PATCHED_BoomboxHandler(player, action, data)
    -- Validate player
    if player ~= expectedPlayer then
        return
    end
    
    -- Validate action is a string
    if type(action) ~= "string" then
        return
    end
    
    -- Validate data is a table
    if type(data) ~= "table" then
        return
    end
    
    if action == "PlaySong" then
        local input = data.Input
        
        -- Validate input exists and is correct type
        if input == nil then
            return -- Allow stopping music
        end
        
        -- Input should be a string or number
        if type(input) ~= "string" and type(input) ~= "number" then
            warn("[Security] Invalid input type from", player.Name)
            return
        end
        
        -- If string, validate it
        if type(input) == "string" then
            -- Check length (audio IDs are numeric, shouldn't be huge)
            if #input > 20 then
                warn("[Security] Input too long from", player.Name)
                return
            end
            
            -- Check UTF-8 validity
            if utf8.len(input) == nil then
                warn("[Security] Invalid UTF-8 from", player.Name)
                return
            end
        end
        
        -- Convert to number safely
        local audioId = tonumber(input)
        if audioId and audioId ~= audioId then -- NaN check
            warn("[Security] NaN audio ID from", player.Name)
            return
        end
        
        -- Process audioId safely...
    end
end

--============================================================================
-- VULNERABILITY #3: partyClient580.luau - Various RemoteEvent calls
--============================================================================

--[[
    VULNERABLE CALLS (partyClient580.luau):
    
    coms:FireServer("Pot", l_Name_3)         -- Line 7915, 7940
    coms:FireServer("Choose", l_Text_1)       -- Line 9762
    coms:FireServer("TurnAction_EquipPotion", v1208.id)  -- Line 5537
    
    The server needs to validate all these inputs.
]]

-- PATCHED Server Handler for party communications:
local function PATCHED_PartyComsHandler(player, action, data)
    -- Validate action is a string
    if type(action) ~= "string" then
        return
    end
    
    -- Whitelist of valid actions
    local validActions = {
        "Pot", "Choose", "TurnAction_EquipPotion", "TurnAction_UnequipPotion",
        "TurnAction_Rolling", "TurnAction_Rolled", "SkippedDialogue", 
        "Yes", "No", "VoteStart", "Start_Rolled", "DoneShopping",
        "ReturnReady", "ReturnPartyReady", "ReturnPartyVote", "Quit",
        "Voted", "ready", "Teleporter"
    }
    
    if not table.find(validActions, action) then
        warn("[Security] Invalid action from", player.Name, ":", action)
        return
    end
    
    -- Validate data based on action type
    if action == "Pot" then
        -- data should be a potion name (string)
        if type(data) ~= "string" then
            return
        end
        if #data > 50 or utf8.len(data) == nil then
            return
        end
        -- Process potion...
        
    elseif action == "Choose" then
        -- data should be a choice string
        if type(data) ~= "string" then
            return
        end
        if #data > 100 or utf8.len(data) == nil then
            return
        end
        -- Process choice...
        
    elseif action == "TurnAction_EquipPotion" or action == "TurnAction_UnequipPotion" then
        -- data should be an item ID (number)
        if type(data) ~= "number" then
            return
        end
        if data ~= data then -- NaN check
            return
        end
        if data < 0 or data > 999999 then
            return
        end
        -- Process equip/unequip...
        
    elseif action == "Teleporter" then
        -- data should be location identifier
        if type(data) ~= "string" and type(data) ~= "number" then
            return
        end
        if type(data) == "string" and (#data > 50 or utf8.len(data) == nil) then
            return
        end
        -- Process teleport...
        
    elseif action == "Voted" then
        -- data can be nil or a vote option
        if data ~= nil then
            if type(data) ~= "string" and type(data) ~= "number" then
                return
            end
        end
        -- Process vote...
        
    else
        -- Actions without additional data
        -- Proceed with action...
    end
end

--============================================================================
-- VULNERABILITY #4: pIrSetup488.luau - Private Server Handling
--============================================================================

--[[
    VULNERABLE CALL (pIrSetup488.luau line 811):
    
    workspace.REs.privateServer:FireServer("owner", nil, l_LocalPlayerTeleportData_0[2], l_LocalPlayerTeleportData_0[3])
    
    ISSUE: Teleport data from client is passed directly without validation
]]

-- PATCHED Server Handler:
local function PATCHED_PrivateServerHandler(player, action, arg1, arg2, arg3)
    -- Validate action
    if type(action) ~= "string" then
        return
    end
    
    if action == "owner" then
        -- arg1 can be nil (valid in this case)
        -- arg2 and arg3 should be validated
        
        if arg2 ~= nil then
            if type(arg2) ~= "string" and type(arg2) ~= "number" then
                return
            end
            if type(arg2) == "string" then
                if #arg2 > 100 or utf8.len(arg2) == nil then
                    return
                end
            end
            if type(arg2) == "number" and arg2 ~= arg2 then
                return
            end
        end
        
        if arg3 ~= nil then
            if type(arg3) ~= "string" and type(arg3) ~= "number" then
                return
            end
            if type(arg3) == "string" then
                if #arg3 > 100 or utf8.len(arg3) == nil then
                    return
                end
            end
            if type(arg3) == "number" and arg3 ~= arg3 then
                return
            end
        end
        
        -- Validate that player is actually authorized for this action
        -- (Additional game-specific authorization checks)
        
        -- Process ownership claim...
    end
end

--============================================================================
-- QUICK VALIDATION PATTERNS (Copy-paste ready)
--============================================================================

-- Pattern 1: Validate string input
local function validateStringInput(input, maxLen)
    maxLen = maxLen or 100
    return type(input) == "string" 
        and #input <= maxLen 
        and utf8.len(input) ~= nil
end

-- Pattern 2: Validate number input
local function validateNumberInput(input, min, max)
    min = min or -math.huge
    max = max or math.huge
    return type(input) == "number"
        and input == input  -- NaN check
        and input ~= math.huge
        and input ~= -math.huge
        and input >= min
        and input <= max
end

-- Pattern 3: Validate integer input
local function validateIntegerInput(input, min, max)
    return validateNumberInput(input, min, max)
        and input == math.floor(input)
end

-- Pattern 4: Validate table doesn't contain Instances
local function validateNoInstances(tbl, depth)
    depth = depth or 0
    if depth > 10 then return false end
    if type(tbl) ~= "table" then return true end
    
    for k, v in pairs(tbl) do
        if typeof(k) == "Instance" or typeof(v) == "Instance" then
            return false
        end
        if type(v) == "table" and not validateNoInstances(v, depth + 1) then
            return false
        end
    end
    return true
end

-- Pattern 5: General remote handler wrapper
local function createSafeHandler(handler)
    return function(player, ...)
        local args = {...}
        
        -- Basic validation on all arguments
        for i, arg in ipairs(args) do
            if typeof(arg) == "Instance" then
                warn("[Security] Instance in args from", player.Name)
                return
            end
            if type(arg) == "table" and not validateNoInstances(arg) then
                warn("[Security] Instance in table from", player.Name)
                return
            end
            if type(arg) == "number" and arg ~= arg then
                warn("[Security] NaN in args from", player.Name)
                return
            end
            if type(arg) == "string" and utf8.len(arg) == nil then
                warn("[Security] Invalid UTF-8 from", player.Name)
                return
            end
        end
        
        return handler(player, ...)
    end
end

-- Usage:
-- RemoteEvent.OnServerEvent:Connect(createSafeHandler(function(player, action, data)
--     -- Your handler code here
-- end))

print("PATCH_EXAMPLES loaded - Apply these patterns to your server-side remote handlers")
