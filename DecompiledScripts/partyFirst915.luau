if game.PlaceId == workspace:WaitForChild("WorkspaceVals"):WaitForChild("placeparty").Value or workspace.WorkspaceVals:WaitForChild("isparty").Value then
    teles = game:GetService("TeleportService");
    Players = game:GetService("Players");
    rs = game:GetService("RunService");
    starter = game:GetService("StarterGui");
    startLighting = script.Parent:WaitForChild("partyLighting");
    tweenservice = game:GetService("TweenService");
    starter:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    starter:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
    starter:SetCoreGuiEnabled(Enum.CoreGuiType.Health, true);
    starter:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true);
    starter:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, true);
    player = Players.LocalPlayer;
    originalLighting = Instance.new("Configuration");
    originalLighting.Name = "originalLighting";
    originalLighting.Parent = script.Parent;
    for _, v1 in next, startLighting:GetChildren() do
        local v2 = Instance.new(v1.ClassName);
        v2.Name = v1.Name;
        v2.Value = game.Lighting[v1.Name];
        v2.Parent = originalLighting;
    end;
    camera = workspace.CurrentCamera;
    camera.CameraType = Enum.CameraType.Scriptable;
    camera.CFrame = workspace:WaitForChild("campart").CFrame;
    camera.FieldOfView = 40;
    coroutine.wrap(function() --[[ Line: 37 ]]
        local l_HubMap_0 = workspace:WaitForChild("HubMap");
        game.ReplicatedStorage:WaitForChild("partystuff"):WaitForChild("HubDetails").Parent = l_HubMap_0;
    end)();
    player = Players.LocalPlayer;
    if not player.Character then
        player.CharacterAdded:Wait();
    end;
    coroutine.wrap(function() --[[ Line: 48 ]]
        config = workspace:WaitForChild("PartyConfig");
        config:WaitForChild("running");
        while not config.running.Value do
            for _, v5 in next, startLighting:GetChildren() do
                game.Lighting[v5.Name] = v5.Value;
            end;
            camera.CameraType = Enum.CameraType.Scriptable;
            camera.CFrame = workspace:WaitForChild("campart").CFrame;
            rs.RenderStepped:Wait();
        end;
    end)();
    local _ = player.Character:WaitForChild("Humanoid");
end;