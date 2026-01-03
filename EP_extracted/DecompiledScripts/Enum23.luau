local l_Enum_0 = Enum;
local v1 = {
    AvatarTypes = {
        R6 = 0, 
        R15 = 1, 
        Unknown = 2
    }
};
local v2 = {};
GetProxyForEnum = function(v3) --[[ Line: 17 ]] --[[ Name: GetProxyForEnum ]]
    -- upvalues: v2 (copy), v1 (copy)
    if not v2[v3] then
        v2[v3] = setmetatable({
            EnumName = v3
        }, {
            __index = function(v4, v5) --[[ Line: 24 ]] --[[ Name: __index ]]
                -- upvalues: v1 (ref)
                if v1[v4.EnumName][v5] == nil then
                    error(string.format("EnumItem %s does not exist!", v5));
                end;
                return v1[v4.EnumName][v5];
            end, 
            __newindex = function(_, _, _) --[[ Line: 31 ]] --[[ Name: __newindex ]]
                error("You can not add EnumItems at run time!");
            end
        });
    end;
    return v2[v3];
end;
return (setmetatable({}, {
    __index = function(_, v10) --[[ Line: 42 ]] --[[ Name: __index ]]
        -- upvalues: v1 (copy), l_Enum_0 (copy)
        if v1[v10] ~= nil then
            return GetProxyForEnum(v10);
        else
            return l_Enum_0[v10];
        end;
    end, 
    __newindex = function(_, _, _) --[[ Line: 50 ]] --[[ Name: __newindex ]]
        error("You can not add Enums at run time!");
    end
}));