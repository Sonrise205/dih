local l_LocalPlayer_0 = game.Players.LocalPlayer;
if l_LocalPlayer_0.Character then
    local l_Humanoid_0 = l_LocalPlayer_0.Character:FindFirstChild("Humanoid");
    if l_Humanoid_0 then
        l_Humanoid_0.Changed:connect(function() --[[ Line: 5 ]]
            -- upvalues: l_Humanoid_0 (copy)
            l_Humanoid_0.Jump = false;
        end);
    end;
end;