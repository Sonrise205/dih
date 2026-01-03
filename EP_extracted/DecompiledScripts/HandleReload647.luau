local v0 = {};
local l_TweenService_0 = game:GetService("TweenService");
local l_ReloadGui_0 = script:WaitForChild("ReloadGui");
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
v0.new = function(v5, v6) --[[ Line: 9 ]] --[[ Name: new ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_ReloadGui_0 (copy), l_PlayerGui_0 (copy), l_TweenService_0 (copy)
    local l_Character_0 = l_LocalPlayer_0.Character;
    local v8 = l_ReloadGui_0:Clone();
    local v11 = v5.AncestryChanged:Connect(function(_, v10) --[[ Line: 12 ]]
        -- upvalues: v8 (copy), l_Character_0 (copy)
        v8.Enabled = v10 == l_Character_0;
    end);
    v8.Parent = l_PlayerGui_0;
    local v12 = TweenInfo.new(v6, Enum.EasingStyle.Linear);
    local v13 = l_TweenService_0:Create(v8:FindFirstChild("ProgressFrame", true), v12, {
        Size = UDim2.new(1, 0, 1, 0)
    });
    v13:Play();
    v13.Completed:connect(function() --[[ Line: 19 ]]
        -- upvalues: v8 (copy), v11 (copy)
        v8:Destroy();
        v11:Disconnect();
    end);
end;
return v0;