Players = game:GetService("Players");
Debris = game:GetService("Debris");
Player = Players.LocalPlayer;
Camera = game:GetService("Workspace").CurrentCamera;
DestroyScript = function() --[[ Line: 9 ]] --[[ Name: DestroyScript ]]
    Debris:AddItem(script, 1);
end;
Camera.FieldOfView = 70;
for _, v1 in pairs(Camera:GetChildren()) do
    if v1.Name == "GhostEffect" then
        local l_PartTag_0 = v1:FindFirstChild("PartTag");
        if l_PartTag_0 and l_PartTag_0.Value and l_PartTag_0.Value.Parent then
            l_PartTag_0.Value.LocalTransparencyModifier = 0;
        end;
        v1:Destroy();
    end;
end;
Player.CameraMode = Enum.CameraMode.Classic;
DestroyScript();