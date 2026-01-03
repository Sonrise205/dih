Players = game:GetService("Players");
Debris = game:GetService("Debris");
UserInputService = game:GetService("UserInputService");
ContextActionService = game:GetService("ContextActionService");
Player = Players.LocalPlayer;
PlayerGui = Player:FindFirstChild("PlayerGui");
Character = Player.Character;
Mouse = Player:GetMouse();
InputCheck = Instance.new("ScreenGui");
InputCheck.Name = "InputCheck";
InputButton = Instance.new("Frame");
InputButton.Name = "InputMonitor";
InputButton.BackgroundTransparency = 1;
InputButton.Size = UDim2.new(1, 0, 1, 0);
InputButton.Parent = InputCheck;
MobileButtonName = "Ridable_Dismount";
ServerControl = script:WaitForChild("ServerControl").Value;
IsChatting = function() --[[ Line: 25 ]] --[[ Name: IsChatting ]]
    local v0 = true;
    pcall(function() --[[ Line: 27 ]]
        -- upvalues: v0 (ref)
        if not UserInputService:GetFocusedTextBox() then
            v0 = false;
        end;
    end);
    return v0;
end;
InvokeServer = function(v1, v2) --[[ Line: 36 ]] --[[ Name: InvokeServer ]]
    pcall(function() --[[ Line: 37 ]]
        -- upvalues: v1 (copy), v2 (copy)
        return (ServerControl:InvokeServer(v1, v2));
    end);
end;
Dismount = function() --[[ Line: 43 ]] --[[ Name: Dismount ]]
    if DisableJump then
        DisableJump:disconnect();
    end;
    if InputCheckClone and InputCheckClone.Parent then
        InputCheckClone:Destroy();
    end;
    if UserInputService.TouchEnabled then
        ContextActionService:UnbindAction(MobileButtonName);
    end;
    Spawn(function() --[[ Line: 53 ]]
        InvokeServer("Dismount");
    end);
    Debris:AddItem(script, 1);
end;
Humanoid = nil;
for _, v4 in pairs(Character:GetChildren()) do
    if v4:IsA("Humanoid") then
        Humanoid = v4;
        break;
    end;
end;
if Humanoid then
    DisableJump = Humanoid.Changed:connect(function(v5) --[[ Line: 68 ]]
        if v5 == "Jump" then
            Humanoid.Jump = false;
            Spawn(function() --[[ Line: 71 ]]
                InvokeServer("Jump");
            end);
        end;
    end);
end;
KeyPressed = function(v6, v7) --[[ Line: 78 ]] --[[ Name: KeyPressed ]]
    if IsChatting() then
        return;
    elseif (v6 == Enum.KeyCode.LeftControl or v6 == Enum.KeyCode.RightControl) and v7 then
        Dismount();
        return;
    else
        if v6 == Enum.KeyCode.LeftShift or v6 == Enum.KeyCode.RightShift then
            InvokeServer("Sprint", {
                Down = v7
            });
        end;
        return;
    end;
end;
MouseClicked = function(v8) --[[ Line: 89 ]] --[[ Name: MouseClicked ]]
    if v8 then
        local _ = Mouse.Hit.p;
    end;
end;
UserInputService.InputBegan:connect(function(v10) --[[ Line: 95 ]]
    KeyPressed(v10.KeyCode, true);
end);
UserInputService.InputEnded:connect(function(v11) --[[ Line: 99 ]]
    KeyPressed(v11.KeyCode, false);
end);
if UserInputService.TouchEnabled then
    ContextActionService:BindActionToInputTypes(MobileButtonName, function() --[[ Line: 105 ]]
        Dismount();
    end, true, Enum.KeyCode.LeftControl);
    ContextActionService:SetTitle(MobileButtonName, "Dismount");
    if PlayerGui then
        InputCheckClone = InputCheck:Clone();
        InputCheckClone.InputMonitor.InputBegan:connect(function() --[[ Line: 111 ]]
            MouseClicked(true);
        end);
        InputCheckClone.InputMonitor.InputEnded:connect(function() --[[ Line: 114 ]]
            MouseClicked(false);
        end);
        InputCheckClone.Parent = PlayerGui;
    end;
else
    Mouse.Button1Down:connect(function() --[[ Line: 120 ]]
        MouseClicked(true);
    end);
    Mouse.Button1Up:connect(function() --[[ Line: 123 ]]
        MouseClicked(false);
    end);
end;
ServerControl.Changed:connect(function(v12) --[[ Line: 129 ]]
    if v12 == "Parent" and not ServerControl.Parent then
        Dismount();
    end;
end);