return function(v0) --[[ Line: 6 ]]
    if v0 then
        for _, v2 in next, v0:GetChildren() do
            if v2:IsA("Humanoid") then
                return v2;
            end;
        end;
        return;
    else
        return nil;
    end;
end;