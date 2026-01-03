local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_Character_0 = l_LocalPlayer_0.Character;
local v6 = nil;
local v7 = nil;
local v8 = game:GetService("GuiService"):IsTenFootInterface();
l_LocalPlayer_0.CharacterAdded:Connect(function(v9) --[[ Line: 9 ]]
    -- upvalues: l_Character_0 (ref), v6 (ref), v7 (ref)
    l_Character_0 = v9;
    v6 = l_Character_0:WaitForChild("HumanoidRootPart");
    v7 = l_Character_0:WaitForChild("Humanoid");
end);
if l_Character_0 and l_Character_0.Parent then
    v6 = l_Character_0:WaitForChild("HumanoidRootPart");
    v7 = l_Character_0:WaitForChild("Humanoid");
end;
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Parent_0 = script.Parent;
uis = game:GetService("UserInputService");
ismobile = uis.AccelerometerEnabled or uis.GyroscopeEnabled or uis.TouchEnabled and not uis.KeyboardEnabled;
l_LocalPlayer_0:WaitForChild("Misc", 60):WaitForChild("shiftlock");
l_LocalPlayer_0:WaitForChild("viewinground");
l_LocalPlayer_0.PlayerGui:WaitForChild("SpectateGui"):WaitForChild("hideables"):WaitForChild("spectateframe");
local function v12() --[[ Line: 29 ]] --[[ Name: ShouldButtonBeVisible ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_CurrentCamera_0 (copy)
    if ismobile and l_LocalPlayer_0.Misc.shiftlock.Value and l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.PlayerGui.SpectateGui.hideables.spectateframe.Visible == false or l_LocalPlayer_0.viewinground.Value == false) and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
        return true;
    else
        return false;
    end;
end;
local function v13() --[[ Line: 37 ]] --[[ Name: CanBeEnabled ]]
    -- upvalues: l_CurrentCamera_0 (copy), l_LocalPlayer_0 (copy)
    if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.PlayerGui.SpectateGui.hideables.spectateframe.Visible == false or l_LocalPlayer_0.viewinground.Value == false) and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
        return true;
    else
        return false;
    end;
end;
l_Parent_0.Visible = v12();
local v14 = {
    OFF = "rbxasset://textures/ui/mouseLock_off@2x.png", 
    ON = "rbxasset://textures/ui/mouseLock_on@2x.png"
};
local v15 = false;
local v16 = CFrame.new(1.7, 0, 0);
local v17 = CFrame.new(-1.7, 0, 0);
local function _(v18) --[[ Line: 55 ]] --[[ Name: UpdateImage ]]
    -- upvalues: l_Parent_0 (copy), v14 (copy)
    l_Parent_0.Image = v14[v18];
end;
local function _(v20) --[[ Line: 58 ]] --[[ Name: UpdateAutoRotate ]]
    -- upvalues: v7 (ref)
    v7.AutoRotate = v20;
end;
local _ = function(_, v23) --[[ Line: 61 ]] --[[ Name: GetUpdatedCameraCFrame ]]
    -- upvalues: v6 (ref)
    return CFrame.new(v6.Position, (Vector3.new(v23.CFrame.LookVector.X * 900000, v6.Position.Y, v23.CFrame.LookVector.Z * 900000)));
end;
local function v28() --[[ Line: 64 ]] --[[ Name: EnableShiftlock ]]
    -- upvalues: l_Parent_0 (copy), v14 (copy), v7 (ref), v6 (ref), l_CurrentCamera_0 (copy), v16 (copy)
    l_Parent_0.Image = v14.ON;
    if v7:GetState() ~= Enum.HumanoidStateType.FallingDown and v7:GetState() ~= Enum.HumanoidStateType.PlatformStanding and v7:GetState() ~= Enum.HumanoidStateType.Seated and v7:GetState() ~= Enum.HumanoidStateType.Dead and v7:GetState() ~= Enum.HumanoidStateType.Swimming and v7:GetState() ~= Enum.HumanoidStateType.GettingUp then
        v7.AutoRotate = false;
        local l_v6_0 = v6;
        local _ = v6;
        local l_l_CurrentCamera_0_0 = l_CurrentCamera_0;
        l_v6_0.CFrame = CFrame.new(v6.Position, (Vector3.new(l_l_CurrentCamera_0_0.CFrame.LookVector.X * 900000, v6.Position.Y, l_l_CurrentCamera_0_0.CFrame.LookVector.Z * 900000)));
    else
        v7.AutoRotate = true;
    end;
    l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v16;
end;
local function _() --[[ Line: 74 ]] --[[ Name: DisableShiftlock ]]
    -- upvalues: v7 (ref), l_Parent_0 (copy), v14 (copy), l_CurrentCamera_0 (copy), v17 (copy), v15 (ref)
    v7.AutoRotate = true;
    l_Parent_0.Image = v14.OFF;
    l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
    pcall(function() --[[ Line: 78 ]]
        -- upvalues: v15 (ref)
        v15:Disconnect();
        v15 = nil;
    end);
end;
l_Parent_0.Image = v14.OFF;
v15 = false;
ShiftLock = function() --[[ Line: 85 ]] --[[ Name: ShiftLock ]]
    -- upvalues: v15 (ref), l_RunService_0 (copy), l_CurrentCamera_0 (copy), l_LocalPlayer_0 (copy), v28 (copy), v7 (ref), l_Parent_0 (copy), v14 (copy), v17 (copy)
    if not v15 then
        v15 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 87 ]]
            -- upvalues: l_CurrentCamera_0 (ref), l_LocalPlayer_0 (ref), v28 (ref)
            if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
                v28();
            end;
        end);
        return;
    else
        v7.AutoRotate = true;
        l_Parent_0.Image = v14.OFF;
        l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
        pcall(function() --[[ Line: 78 ]]
            -- upvalues: v15 (ref)
            v15:Disconnect();
            v15 = nil;
        end);
        return;
    end;
end;
local _ = l_ContextActionService_0:BindAction("ShiftLOCK", ShiftLock, false, "On");
l_ContextActionService_0:SetPosition("ShiftLOCK", UDim2.new(0.8, 0, 0.8, 0));
local function v31() --[[ Line: 98 ]] --[[ Name: ToggleShiftLock ]]
    -- upvalues: l_CurrentCamera_0 (copy), l_LocalPlayer_0 (copy), v15 (ref), l_RunService_0 (copy), v28 (copy), v7 (ref), l_Parent_0 (copy), v14 (copy), v17 (copy)
    if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
        if not v15 then
            v15 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 101 ]]
                -- upvalues: l_CurrentCamera_0 (ref), l_LocalPlayer_0 (ref), v28 (ref)
                if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
                    v28();
                end;
            end);
            return;
        else
            v7.AutoRotate = true;
            l_Parent_0.Image = v14.OFF;
            l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
            pcall(function() --[[ Line: 78 ]]
                -- upvalues: v15 (ref)
                v15:Disconnect();
                v15 = nil;
            end);
        end;
    end;
end;
l_Parent_0.MouseButton1Click:Connect(function() --[[ Line: 111 ]]
    -- upvalues: v31 (copy)
    v31();
end);
local v32 = false;
local function v35(v33, v34) --[[ Line: 115 ]] --[[ Name: GetTriggerInput ]]
    -- upvalues: v32 (ref), l_LocalPlayer_0 (copy), v31 (copy)
    if v33.UserInputType == Enum.UserInputType.Gamepad1 and v33.KeyCode == Enum.KeyCode.ButtonL2 and game:GetService("VRService").VREnabled == false and not v34 then
        if v33.UserInputState == Enum.UserInputState.Begin and v32 == false then
            v32 = true;
            if l_LocalPlayer_0.PlayerGui.SpectateGui.hideables.spectateframe.Visible == false and l_LocalPlayer_0.PlayerGui.FrontGui.minigamequeue.Visible == false then
                v31();
                return;
            end;
        elseif v33.UserInputState == Enum.UserInputState.Change then
            if v33.Position.Z >= 0.5 and v32 == false then
                v32 = true;
                if l_LocalPlayer_0.PlayerGui.SpectateGui.hideables.spectateframe.Visible == false and l_LocalPlayer_0.PlayerGui.FrontGui.minigamequeue.Visible == false then
                    v31();
                    return;
                end;
            elseif v33.Position.Z <= 0.4 and v32 then
                v32 = false;
                return;
            end;
        elseif v33.UserInputState == Enum.UserInputState.End and v32 then
            v32 = false;
        end;
    end;
end;
if v8 then
    uis.InputBegan:Connect(v35);
    uis.InputChanged:Connect(v35);
    uis.InputEnded:Connect(v35);
end;
local function v36() --[[ Line: 141 ]] --[[ Name: ForceLockCenter ]]
    -- upvalues: v13 (copy), l_RunService_0 (copy)
    if v13 then
        uis.MouseBehavior = Enum.MouseBehavior.LockCenter;
        return;
    else
        uis.MouseBehavior = Enum.MouseBehavior.Default;
        l_RunService_0:UnbindFromRenderStep("ForceLock");
        return;
    end;
end;
if v8 then
    uis.InputBegan:Connect(function(v37, v38) --[[ Line: 150 ]]
        -- upvalues: v31 (copy), v15 (ref), l_RunService_0 (copy), v36 (copy)
        if v37.UserInputState == Enum.UserInputState.Begin and v37.KeyCode == Enum.KeyCode.LeftShift and game:GetService("VRService").VREnabled == false and not v38 then
            v31();
            if v15 then
                uis.MouseBehavior = Enum.MouseBehavior.LockCenter;
                uis.MouseIcon = "rbxasset://textures/MouseLockedCursor.png";
                l_RunService_0:BindToRenderStep("ForceLock", Enum.RenderPriority.Camera.Value, v36);
                return;
            else
                uis.MouseBehavior = Enum.MouseBehavior.Default;
                uis.MouseIcon = "";
                l_RunService_0:UnbindFromRenderStep("ForceLock");
            end;
        end;
    end);
end;
l_LocalPlayer_0.PlayerGui:WaitForChild("SpectateGui"):WaitForChild("hideables"):WaitForChild("spectateframe"):GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 165 ]]
    -- upvalues: l_Parent_0 (copy), v12 (copy), v13 (copy), v15 (ref), v7 (ref), v14 (copy), l_CurrentCamera_0 (copy), v17 (copy)
    l_Parent_0.Visible = v12();
    if v13() == false and v15 then
        v7.AutoRotate = true;
        l_Parent_0.Image = v14.OFF;
        l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
        pcall(function() --[[ Line: 78 ]]
            -- upvalues: v15 (ref)
            v15:Disconnect();
            v15 = nil;
        end);
    end;
end);
l_LocalPlayer_0:WaitForChild("viewinground"):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 171 ]]
    -- upvalues: v13 (copy), l_Parent_0 (copy), v12 (copy), v15 (ref), v7 (ref), v14 (copy), l_CurrentCamera_0 (copy), v17 (copy)
    if v13() == false then
        l_Parent_0.Visible = v12();
        if v15 then
            v7.AutoRotate = true;
            l_Parent_0.Image = v14.OFF;
            l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
            pcall(function() --[[ Line: 78 ]]
                -- upvalues: v15 (ref)
                v15:Disconnect();
                v15 = nil;
            end);
            return;
        end;
    else
        l_Parent_0.Visible = v12();
    end;
end);
l_Parent_0.Visible = v12();
if v13() == false and v15 then
    v7.AutoRotate = true;
    l_Parent_0.Image = v14.OFF;
    l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
    pcall(function() --[[ Line: 78 ]]
        -- upvalues: v15 (ref)
        v15:Disconnect();
        v15 = nil;
    end);
end;
if ismobile then
    game.Players.LocalPlayer.Misc.shiftlock:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 186 ]]
        -- upvalues: l_Parent_0 (copy), v12 (copy), v15 (ref), v7 (ref), v14 (copy), l_CurrentCamera_0 (copy), v17 (copy)
        if game.Players.LocalPlayer.Misc.shiftlock.Value then
            l_Parent_0.Visible = v12();
            return;
        else
            l_Parent_0.Visible = v12();
            if v15 then
                v7.AutoRotate = true;
                l_Parent_0.Image = v14.OFF;
                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
                pcall(function() --[[ Line: 78 ]]
                    -- upvalues: v15 (ref)
                    v15:Disconnect();
                    v15 = nil;
                end);
            end;
            return;
        end;
    end);
    if game.Players.LocalPlayer.Misc.shiftlock.Value then
        if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
            l_Parent_0.Visible = v12();
        end;
    else
        l_Parent_0.Visible = v12();
        if v15 then
            v7.AutoRotate = true;
            l_Parent_0.Image = v14.OFF;
            l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
            pcall(function() --[[ Line: 78 ]]
                -- upvalues: v15 (ref)
                v15:Disconnect();
                v15 = nil;
            end);
        end;
    end;
    l_CurrentCamera_0:GetPropertyChangedSignal("CameraType"):Connect(function() --[[ Line: 206 ]]
        -- upvalues: l_CurrentCamera_0 (copy), l_LocalPlayer_0 (copy), l_Parent_0 (copy), v12 (copy), v15 (ref), v7 (ref), v14 (copy), v17 (copy)
        if l_CurrentCamera_0.CameraType == Enum.CameraType.Custom and (l_LocalPlayer_0.inround.Value == false or not workspace:FindFirstChild("Block Hunt") and not workspace:FindFirstChild("Mower Mania") and not workspace:FindFirstChild("Robot Rampage")) then
            if game.Players.LocalPlayer.Misc.shiftlock.Value then
                l_Parent_0.Visible = v12();
                return;
            end;
        else
            l_Parent_0.Visible = v12();
            if v15 then
                v7.AutoRotate = true;
                l_Parent_0.Image = v14.OFF;
                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
                pcall(function() --[[ Line: 78 ]]
                    -- upvalues: v15 (ref)
                    v15:Disconnect();
                    v15 = nil;
                end);
            end;
        end;
    end);
    if uis.AccelerometerEnabled or uis.GyroscopeEnabled or uis.TouchEnabled and not uis.KeyboardEnabled then
        coroutine.wrap(function() --[[ Line: 219 ]]
            for _ = 1, 500 do
                if script.Parent.Parent.AbsoluteSize.Y / script.Parent.Parent.AbsoluteSize.X >= 1 then
                    wait();
                else
                    break;
                end;
            end;
            if workspace.CurrentCamera.ViewportSize.Y / workspace.CurrentCamera.ViewportSize.X < 0.62 then
                script.Parent.Position = UDim2.new(0.83, 0, 1, 0);
            end;
        end)();
    end;
else
    l_CurrentCamera_0:GetPropertyChangedSignal("CameraType"):Connect(function() --[[ Line: 232 ]]
        -- upvalues: v13 (copy), l_Parent_0 (copy), v12 (copy), v15 (ref), v7 (ref), v14 (copy), l_CurrentCamera_0 (copy), v17 (copy)
        if v13() == false then
            l_Parent_0.Visible = v12();
            if v15 then
                v7.AutoRotate = true;
                l_Parent_0.Image = v14.OFF;
                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v17;
                pcall(function() --[[ Line: 78 ]]
                    -- upvalues: v15 (ref)
                    v15:Disconnect();
                    v15 = nil;
                end);
                return;
            end;
        else
            l_Parent_0.Visible = v12();
        end;
    end);
end;
return v0;