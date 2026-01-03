local l_trigsfx_0 = game.Players.LocalPlayer:WaitForChild("trigsfx");
l_trigsfx_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 3 ]]
    -- upvalues: l_trigsfx_0 (copy)
    if l_trigsfx_0.Value ~= "" then
        script.Parent[l_trigsfx_0.Value]:Play();
    end;
end);