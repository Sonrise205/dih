Players = game:GetService("Players");
Debris = game:GetService("Debris");
UserInputService = game:GetService("UserInputService");
ContextActionService = game:GetService("ContextActionService");
Player = Players.LocalPlayer;
Character = Player.Character;
Mouse = Player:GetMouse();
Humanoid = nil;
for _, v1 in pairs(Character:GetChildren()) do
    if v1:IsA("Humanoid") then
        Humanoid = v1;
        break;
    end;
end;
ServerControl = script:WaitForChild("ServerControl").Value;
InvokeServer = function(v2, v3) --[[ Line: 22 ]] --[[ Name: InvokeServer ]]
    pcall(function() --[[ Line: 23 ]]
        -- upvalues: v2 (copy), v3 (copy)
        return (ServerControl:InvokeServer(v2, v3));
    end);
end;
Dismount = function() --[[ Line: 29 ]] --[[ Name: Dismount ]]
    if DisableJump then
        DisableJump:disconnect();
    end;
    InvokeServer("Dismount");
    if UserInputService.TouchEnabled then
        ContextActionService:UnbindAction("RidableHorse_Dismount");
    end;
end;
if Humanoid then
    DisableJump = Humanoid.Changed:connect(function(v4) --[[ Line: 40 ]]
        if v4 == "Jump" then
            Humanoid.Jump = false;
            InvokeServer("Jump");
        end;
    end);
end;
UserInputService.InputBegan:connect(function(v5) --[[ Line: 48 ]]
    if v5.KeyCode == Enum.KeyCode.LeftControl or v5.KeyCode == Enum.KeyCode.RightControl then
        Dismount();
    end;
end);
if UserInputService.TouchEnabled then
    ContextActionService:BindActionToInputTypes("RidableHorse_Dismount", function() --[[ Line: 56 ]]
        Dismount();
    end, true, Enum.KeyCode.LeftControl);
    ContextActionService:SetTitle("RidableHorse_Dismount", "Dismount");
end;
ServerControl.Changed:connect(function(v6) --[[ Line: 62 ]]
    if v6 == "Parent" and not ServerControl.Parent then
        ContextActionService:UnbindAction("RidableHorse_Dismount");
        Debris:AddItem(script, 1);
    end;
end);