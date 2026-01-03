--[[
    SECURITY PATCH - DataStore Exploit Prevention
    
    This module provides validation functions to protect against
    DataStore corruption exploits caused by malicious remote inputs.
    
    Based on research into DataStoreService vulnerabilities including:
    - Instance/Userdata injection
    - Malformed UTF-8 string injection
    - NaN (0/0) value injection
    - Nil value injection
    - Large string (4MB+) injection
    
    Usage:
        local SecurityPatch = require(path.to.SECURITY_PATCH)
        
        -- In your remote handler:
        RemoteEvent.OnServerEvent:Connect(function(player, data)
            if not SecurityPatch.ValidateData(data) then
                return -- Reject invalid data
            end
            -- Process valid data
        end)
]]

local SecurityPatch = {}

--============================================================================
-- CONFIGURATION
--============================================================================

-- Maximum string length (adjust based on your game's needs)
local MAX_STRING_LENGTH = 10000

-- Maximum table depth to prevent stack overflow
local MAX_TABLE_DEPTH = 10

-- Maximum number of keys in a table
local MAX_TABLE_KEYS = 1000

--============================================================================
-- CORE VALIDATION FUNCTIONS
--============================================================================

--[[
    Checks if a value is NaN (Not a Number)
    NaN is the only value that is not equal to itself
    
    @param value: any - The value to check
    @return boolean - true if the value is NaN
]]
function SecurityPatch.IsNaN(value: any): boolean
    return value ~= value
end

--[[
    Checks if a string is valid UTF-8
    Uses Roblox's utf8.len which returns nil for invalid UTF-8
    
    @param str: string - The string to validate
    @return boolean - true if the string is valid UTF-8
]]
function SecurityPatch.IsValidUTF8(str: string): boolean
    if type(str) ~= "string" then
        return false
    end
    return utf8.len(str) ~= nil
end

--[[
    Checks if a string is within acceptable length limits
    
    @param str: string - The string to check
    @param maxLength: number? - Optional custom max length
    @return boolean - true if the string is within limits
]]
function SecurityPatch.IsValidStringLength(str: string, maxLength: number?): boolean
    if type(str) ~= "string" then
        return false
    end
    local limit = maxLength or MAX_STRING_LENGTH
    return #str <= limit
end

--[[
    Checks if a value is a valid type for DataStore storage
    Rejects Instances, functions, threads, and userdata
    
    @param value: any - The value to check
    @return boolean - true if the value can be stored
]]
function SecurityPatch.IsStorableType(value: any): boolean
    local valueType = type(value)
    
    -- Reject non-storable types
    if valueType == "userdata" then
        return false
    end
    if valueType == "function" then
        return false
    end
    if valueType == "thread" then
        return false
    end
    
    -- Check for Instances (which are also userdata but have typeof)
    if typeof(value) == "Instance" then
        return false
    end
    
    -- Check for other Roblox-specific types that can't be stored
    local robloxType = typeof(value)
    local nonStorableTypes = {
        "Instance",
        "RBXScriptConnection",
        "RBXScriptSignal",
        "TweenBase",
        "Axes",
        "BrickColor",
        "CatalogSearchParams",
        "CFrame",
        "Color3",
        "ColorSequence",
        "ColorSequenceKeypoint",
        "DateTime",
        "DockWidgetPluginGuiInfo",
        "Enum",
        "EnumItem",
        "Enums",
        "Faces",
        "FloatCurveKey",
        "Font",
        "NumberRange",
        "NumberSequence",
        "NumberSequenceKeypoint",
        "OverlapParams",
        "PathWaypoint",
        "PhysicalProperties",
        "Random",
        "Ray",
        "RaycastParams",
        "RaycastResult",
        "Rect",
        "Region3",
        "Region3int16",
        "RotationCurveKey",
        "TweenInfo",
        "UDim",
        "UDim2",
        "Vector2",
        "Vector2int16",
        "Vector3",
        "Vector3int16",
    }
    
    for _, nonStorable in ipairs(nonStorableTypes) do
        if robloxType == nonStorable then
            return false
        end
    end
    
    return true
end

--[[
    Validates a single value for DataStore safety
    
    @param value: any - The value to validate
    @return boolean - true if the value is safe
]]
function SecurityPatch.ValidateValue(value: any): boolean
    local valueType = type(value)
    
    -- Check for nil
    if value == nil then
        return false
    end
    
    -- Check for non-storable types
    if not SecurityPatch.IsStorableType(value) then
        return false
    end
    
    -- Check for NaN
    if valueType == "number" and SecurityPatch.IsNaN(value) then
        return false
    end
    
    -- Check for infinity
    if valueType == "number" and (value == math.huge or value == -math.huge) then
        return false
    end
    
    -- Check strings
    if valueType == "string" then
        -- Check for valid UTF-8
        if not SecurityPatch.IsValidUTF8(value) then
            return false
        end
        
        -- Check for length limits
        if not SecurityPatch.IsValidStringLength(value) then
            return false
        end
    end
    
    return true
end

--[[
    Recursively validates a table and all its contents
    
    @param tbl: table - The table to validate
    @param depth: number? - Current recursion depth (internal use)
    @return boolean - true if the table is safe
]]
function SecurityPatch.ValidateTable(tbl: any, depth: number?): boolean
    if type(tbl) ~= "table" then
        return false
    end
    
    local currentDepth = depth or 0
    
    -- Check table depth
    if currentDepth > MAX_TABLE_DEPTH then
        return false
    end
    
    -- Count keys
    local keyCount = 0
    
    for key, value in pairs(tbl) do
        keyCount = keyCount + 1
        
        -- Check key count
        if keyCount > MAX_TABLE_KEYS then
            return false
        end
        
        -- Validate the key
        if not SecurityPatch.ValidateValue(key) and type(key) ~= "table" then
            return false
        end
        
        -- If key is a table, reject (tables as keys cause JSON issues)
        if type(key) == "table" then
            return false
        end
        
        -- Validate the value
        if type(value) == "table" then
            if not SecurityPatch.ValidateTable(value, currentDepth + 1) then
                return false
            end
        elseif not SecurityPatch.ValidateValue(value) then
            return false
        end
    end
    
    return true
end

--[[
    Main validation function - validates any data type
    Use this as the primary entry point for validation
    
    @param data: any - The data to validate
    @return boolean - true if the data is safe for DataStore
]]
function SecurityPatch.ValidateData(data: any): boolean
    if data == nil then
        return false
    end
    
    if type(data) == "table" then
        return SecurityPatch.ValidateTable(data)
    else
        return SecurityPatch.ValidateValue(data)
    end
end

--============================================================================
-- TYPE-SPECIFIC VALIDATION HELPERS
--============================================================================

--[[
    Validates that a value is a number within a range
    
    @param value: any - The value to check
    @param min: number? - Optional minimum value
    @param max: number? - Optional maximum value
    @return boolean - true if valid number in range
]]
function SecurityPatch.ValidateNumber(value: any, min: number?, max: number?): boolean
    if type(value) ~= "number" then
        return false
    end
    
    if SecurityPatch.IsNaN(value) then
        return false
    end
    
    if value == math.huge or value == -math.huge then
        return false
    end
    
    if min and value < min then
        return false
    end
    
    if max and value > max then
        return false
    end
    
    return true
end

--[[
    Validates that a value is a safe string
    
    @param value: any - The value to check
    @param maxLength: number? - Optional custom max length
    @return boolean - true if valid string
]]
function SecurityPatch.ValidateString(value: any, maxLength: number?): boolean
    if type(value) ~= "string" then
        return false
    end
    
    if not SecurityPatch.IsValidUTF8(value) then
        return false
    end
    
    if not SecurityPatch.IsValidStringLength(value, maxLength) then
        return false
    end
    
    return true
end

--[[
    Validates that a value is a boolean
    
    @param value: any - The value to check
    @return boolean - true if valid boolean
]]
function SecurityPatch.ValidateBoolean(value: any): boolean
    return type(value) == "boolean"
end

--[[
    Validates that a value is an integer (whole number)
    
    @param value: any - The value to check
    @param min: number? - Optional minimum value
    @param max: number? - Optional maximum value
    @return boolean - true if valid integer
]]
function SecurityPatch.ValidateInteger(value: any, min: number?, max: number?): boolean
    if not SecurityPatch.ValidateNumber(value, min, max) then
        return false
    end
    
    return value == math.floor(value)
end

--============================================================================
-- EXAMPLE PATCHES FOR SPECIFIC VULNERABILITIES
--============================================================================

--[[
    Example: Patched handler for submitPersonalBest
    From dropsModule931.luau lines 51-54
]]
function SecurityPatch.ExamplePatchedSubmitPersonalBest(player: Player, action: string, data: any): boolean
    -- Validate action is the expected string
    if action ~= "submitPersonalBest" then
        return false
    end
    
    -- Validate data is a table
    if type(data) ~= "table" then
        warn("Invalid data type from player:", player.Name)
        return false
    end
    
    -- Validate id field
    if not SecurityPatch.ValidateString(data.id, 100) and not SecurityPatch.ValidateInteger(data.id, 1, 999999) then
        warn("Invalid id from player:", player.Name)
        return false
    end
    
    -- Validate pb (personal best) field
    if not SecurityPatch.ValidateNumber(data.pb, 0, 999999) then
        warn("Invalid pb from player:", player.Name)
        return false
    end
    
    -- Data is valid, proceed with save
    return true
end

--[[
    Example: Patched handler for Boombox PlaySong
    From Boombox651.luau lines 76-97
]]
function SecurityPatch.ExamplePatchedPlaySong(player: Player, requestingPlayer: Player, action: string, data: any): boolean
    -- Validate the player is the owner
    if requestingPlayer ~= player then
        return false
    end
    
    -- Validate action
    if type(action) ~= "string" or action ~= "PlaySong" then
        return false
    end
    
    -- Validate data is a table with Input field
    if type(data) ~= "table" then
        return false
    end
    
    -- Validate Input is a number (audio ID) or valid string
    local input = data.Input
    if input ~= nil then
        if type(input) == "string" then
            -- Validate string input
            if not SecurityPatch.ValidateString(input, 20) then
                return false
            end
            -- Ensure it's a valid numeric string
            if tonumber(input) == nil then
                return false
            end
        elseif type(input) == "number" then
            if not SecurityPatch.ValidateInteger(input, 1) then
                return false
            end
        else
            return false
        end
    end
    
    return true
end

--============================================================================
-- QUICK VALIDATION WRAPPERS
--============================================================================

--[[
    Creates a wrapper function that validates input before calling the handler
    
    @param validator: function - Validation function that returns boolean
    @param handler: function - The actual handler to call if validation passes
    @return function - Wrapped function
]]
function SecurityPatch.CreateValidatedHandler(validator: (Player, ...any) -> boolean, handler: (Player, ...any) -> any): (Player, ...any) -> any
    return function(player: Player, ...)
        if not validator(player, ...) then
            warn("Validation failed for player:", player.Name)
            return nil
        end
        return handler(player, ...)
    end
end

--============================================================================
-- UTILITY FUNCTIONS
--============================================================================

--[[
    Sanitizes a string by removing invalid UTF-8 sequences
    Use with caution - data loss may occur
    
    @param str: string - The string to sanitize
    @return string - Sanitized string
]]
function SecurityPatch.SanitizeString(str: string): string
    if type(str) ~= "string" then
        return ""
    end
    
    -- Replace invalid UTF-8 with replacement character
    local result = ""
    local i = 1
    while i <= #str do
        local byte = string.byte(str, i)
        if byte < 128 then
            -- ASCII character
            result = result .. string.sub(str, i, i)
            i = i + 1
        elseif byte < 192 then
            -- Invalid start byte, skip
            i = i + 1
        elseif byte < 224 then
            -- 2-byte sequence
            if i + 1 <= #str then
                local seq = string.sub(str, i, i + 1)
                if utf8.len(seq) then
                    result = result .. seq
                end
            end
            i = i + 2
        elseif byte < 240 then
            -- 3-byte sequence
            if i + 2 <= #str then
                local seq = string.sub(str, i, i + 2)
                if utf8.len(seq) then
                    result = result .. seq
                end
            end
            i = i + 3
        elseif byte < 248 then
            -- 4-byte sequence
            if i + 3 <= #str then
                local seq = string.sub(str, i, i + 3)
                if utf8.len(seq) then
                    result = result .. seq
                end
            end
            i = i + 4
        else
            -- Invalid byte, skip
            i = i + 1
        end
    end
    
    return result
end

--[[
    Deep clones a table, filtering out invalid values
    
    @param tbl: table - The table to clone
    @return table - Cloned table with only valid values
]]
function SecurityPatch.SafeClone(tbl: any): any
    if type(tbl) ~= "table" then
        if SecurityPatch.ValidateValue(tbl) then
            return tbl
        else
            return nil
        end
    end
    
    local result = {}
    for key, value in pairs(tbl) do
        -- Only include valid keys
        if SecurityPatch.ValidateValue(key) then
            if type(value) == "table" then
                result[key] = SecurityPatch.SafeClone(value)
            elseif SecurityPatch.ValidateValue(value) then
                result[key] = value
            end
        end
    end
    
    return result
end

--============================================================================
-- MODULE EXPORT
--============================================================================

return SecurityPatch
