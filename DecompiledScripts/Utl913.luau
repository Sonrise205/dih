utl = {};
utl.asignAttributes = function(v0, v1, v2) --[[ Line: 3 ]] --[[ Name: asignAttributes ]]
    local v3 = {};
    local v4 = {};
    for v5, v6 in next, v2.Steps do
        local l_npc_0 = v6.npc;
        if not v3[l_npc_0] then
            local v8 = v1:FindFirstChild(v6.npc) or game.ReplicatedStorage.questStuff.LocalNPCs[v6.npc];
            v8:SetAttribute("questId", v0);
            v8:SetAttribute("questName", v2.Title);
            v3[l_npc_0] = v8;
        end;
        v4[v6.npc] = v4[v6.npc] and v4[v6.npc] .. "," .. v5 or tostring(v5);
    end;
    for v9, v10 in next, v3 do
        v10:SetAttribute("activeIn", v4[v9]);
    end;
end;
utl.hideNPC = function(v11) --[[ Line: 20 ]] --[[ Name: hideNPC ]]
    for _, v13 in next, v11:GetDescendants() do
        if v13:IsA("BasePart") then
            if not v13:FindFirstChild("tr") then
                local l_NumberValue_0 = Instance.new("NumberValue");
                l_NumberValue_0.Name = "tr";
                l_NumberValue_0.Value = v13.Transparency;
                l_NumberValue_0.Parent = v13;
            end;
            v13.Transparency = 1;
        elseif v13:IsA("ProximityPrompt") then
            v13.Enabled = false;
        elseif v13:IsA("Decal") then
            v13.Transparency = 1;
        end;
    end;
end;
utl.unhideNPC = function(v15) --[[ Line: 38 ]] --[[ Name: unhideNPC ]]
    for _, v17 in next, v15:GetDescendants() do
        if v17:IsA("BasePart") then
            local l_tr_0 = v17:FindFirstChild("tr");
            if l_tr_0 then
                v17.Transparency = l_tr_0.Value;
            else
                v17.Transparency = 0;
            end;
        elseif v17:IsA("ProximityPrompt") then
            v17.Enabled = true;
        elseif v17:IsA("Decal") then
            v17.Transparency = 0;
        end;
    end;
end;
return utl;