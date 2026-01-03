return function(v0) --[[ Line: 5 ]]
    local v1 = false;
    local l_v0_0 = v0;
    while true do
        local v3 = false;
        for _, v5 in next, l_v0_0:GetChildren() do
            if v5:IsA("ForceField") then
                v3 = true;
                break;
            end;
        end;
        if v3 then
            return true;
        else
            l_v0_0 = l_v0_0.Parent;
            if l_v0_0 == nil or l_v0_0 == game or l_v0_0.Parent == game then
                return v1;
            end;
        end;
    end;
end;