local l_Debris_0 = game:GetService("Debris");
local l_Sword_0 = script:WaitForChild("Contents"):WaitForChild("Sword");
return {
    Functions = {
        Lunge = function(v2, v3) --[[ Line: 8 ]] --[[ Name: Lunge ]]
            -- upvalues: l_Debris_0 (copy)
            if not v2 then
                return;
            else
                local l_Character_0 = v2.Character;
                if not l_Character_0 then
                    return;
                elseif not l_Character_0:FindFirstChildOfClass("Humanoid") then
                    return;
                else
                    local l_StringValue_0 = Instance.new("StringValue");
                    l_StringValue_0.Name = "toolanim";
                    l_StringValue_0.Value = "Lunge";
                    l_StringValue_0.Parent = v3;
                    l_Debris_0:AddItem(l_StringValue_0, 2);
                    return;
                end;
            end;
        end, 
        Slash = function(v6, v7) --[[ Line: 21 ]] --[[ Name: Slash ]]
            -- upvalues: l_Debris_0 (copy)
            if not v6 then
                return;
            else
                local l_Character_1 = v6.Character;
                if not l_Character_1 then
                    return;
                elseif not l_Character_1:FindFirstChildOfClass("Humanoid") then
                    return;
                else
                    local l_StringValue_1 = Instance.new("StringValue");
                    l_StringValue_1.Name = "toolanim";
                    l_StringValue_1.Value = "Slash";
                    l_StringValue_1.Parent = v7;
                    l_Debris_0:AddItem(l_StringValue_1, 2);
                    return;
                end;
            end;
        end, 
        LoadSounds = function(v10) --[[ Line: 35 ]] --[[ Name: LoadSounds ]]
            -- upvalues: l_Sword_0 (copy)
            local v11 = l_Sword_0.Unsheath:Clone();
            local v12 = l_Sword_0.Lunge:Clone();
            local v13 = l_Sword_0.Slash:Clone();
            v11.Parent = v10;
            v12.Parent = v10;
            v13.Parent = v10;
        end
    }, 
    Sword = l_Sword_0:Clone()
};