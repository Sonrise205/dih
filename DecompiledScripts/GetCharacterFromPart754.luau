local l_Players_0 = game:GetService("Players");
return function(v1) --[[ Line: 7 ]]
    -- upvalues: l_Players_0 (copy)
    local l_v1_0 = v1;
    local v3 = nil;
    local v4 = nil;
    local v5 = nil;
    while true do
        for _, v7 in next, l_v1_0:GetChildren() do
            if v7:IsA("Humanoid") then
                v3 = l_v1_0;
                v4 = v7;
                break;
            end;
        end;
        if l_v1_0:IsA("Player") then
            local v8 = require(script.Parent);
            v3 = l_v1_0.Character;
            v4 = v3 and v8.GetHumanoid(v3);
            v5 = l_v1_0;
            break;
        elseif not v3 then
            l_v1_0 = l_v1_0.Parent;
            if not l_v1_0 or l_v1_0 == game then
                break;
            end;
        else
            break;
        end;
    end;
    return v3, v5 or v3 and l_Players_0:GetPlayerFromCharacter(v3), v4;
end;