local l_Players_0 = game:GetService("Players");
return function(v1) --[[ Line: 7 ]]
    -- upvalues: l_Players_0 (copy)
    if not v1 then
        return nil;
    else
        local v2 = nil;
        local l_v1_0 = v1;
        while true do
            v2 = l_Players_0:GetPlayerFromCharacter(l_v1_0);
            if not v2 then
                l_v1_0 = l_v1_0.Parent;
                if not l_v1_0 or l_v1_0 == game then
                    break;
                end;
            else
                break;
            end;
        end;
        return v2, v2 and v2.Character;
    end;
end;