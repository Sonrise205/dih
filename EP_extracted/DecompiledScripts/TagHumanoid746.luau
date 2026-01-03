local l_Debris_0 = game:GetService("Debris");
return function(v1, v2, v3) --[[ Line: 6 ]]
    -- upvalues: l_Debris_0 (copy)
    if v2 == nil then
        return;
    elseif v1 == nil then
        return;
    else
        if v2:IsA("Player") then
            local l_v2_0 = v2;
            v2 = v1;
            v1 = l_v2_0;
        end;
        if v2:FindFirstChild("creator") then
            v2.creator:Destroy();
        end;
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Name = "creator";
        l_ObjectValue_0.Value = v1;
        l_ObjectValue_0.Parent = v2;
        l_Debris_0:AddItem(l_ObjectValue_0, v3 or 1);
        return;
    end;
end;