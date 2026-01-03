local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GameSettings_0 = UserSettings().GameSettings;
local v3 = {};
while not l_Players_0.LocalPlayer do
    wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local _ = l_LocalPlayer_0:WaitForChild("PlayerGui");
local _ = nil;
local _ = nil;
local v9 = nil;
local v10 = true;
local v11 = true;
local v12 = false;
local v13 = false;
v3.OnShiftLockToggled = Instance.new("BindableEvent");
local function _() --[[ Line: 18 ]] --[[ Name: isShiftLockMode ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_GameSettings_0 (copy)
    return l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
end;
if not l_UserInputService_0.TouchEnabled then
    v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
end;
local function _() --[[ Line: 24 ]] --[[ Name: onShiftLockToggled ]]
    -- upvalues: v11 (ref), v3 (copy)
    v11 = not v11;
    v3.OnShiftLockToggled:Fire();
end;
local function _() --[[ Line: 28 ]]

end;
v3.IsShiftLocked = function(_) --[[ Line: 31 ]] --[[ Name: IsShiftLocked ]]
    -- upvalues: v10 (ref), v11 (ref)
    return v10 and v11;
end;
v3.SetIsInFirstPerson = function(_, v19) --[[ Line: 34 ]] --[[ Name: SetIsInFirstPerson ]]
    -- upvalues: v13 (ref)
    v13 = v19;
end;
local _ = function(_, _, _) --[[ Line: 37 ]] --[[ Name: mouseLockSwitchFunc ]]
    -- upvalues: v10 (ref), v11 (ref), v3 (copy)
    if v10 then
        v11 = not v11;
        v3.OnShiftLockToggled:Fire();
    end;
end;
local function _() --[[ Line: 42 ]] --[[ Name: disableShiftLock ]]
    -- upvalues: v10 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v9 (ref), v12 (ref), v3 (copy)
    v10 = false;
    l_l_LocalPlayer_0_Mouse_0.Icon = "";
    if v9 then
        v9:disconnect();
        v9 = nil;
    end;
    v12 = false;
    v3.OnShiftLockToggled:Fire();
end;
local function v27(v25, v26) --[[ Line: 55 ]]
    if v26 then
        return;
    else
        if v25.UserInputType ~= Enum.UserInputType.Keyboard or v25.KeyCode == Enum.KeyCode.LeftShift or v25.KeyCode == Enum.KeyCode.RightShift then

        end;
        return;
    end;
end;
local function _() --[[ Line: 62 ]] --[[ Name: enableShiftLock ]]
    -- upvalues: v10 (ref), l_LocalPlayer_0 (copy), l_GameSettings_0 (copy), v11 (ref), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v27 (copy)
    v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
    if v10 then
        if v11 then
            v3.OnShiftLockToggled:Fire();
        end;
        if not v12 then
            v9 = l_UserInputService_0.InputBegan:Connect(v27);
            v12 = true;
        end;
    end;
end;
l_GameSettings_0.Changed:Connect(function(v29) --[[ Line: 77 ]]
    -- upvalues: l_GameSettings_0 (copy), v10 (ref), l_LocalPlayer_0 (copy), v11 (ref), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v27 (copy), l_l_LocalPlayer_0_Mouse_0 (copy)
    if v29 == "ControlMode" then
        if l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch then
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v11 then
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:Connect(v27);
                    v12 = true;
                    return;
                end;
            end;
        else
            v10 = false;
            l_l_LocalPlayer_0_Mouse_0.Icon = "";
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        end;
    elseif v29 == "ComputerMovementMode" then
        if l_GameSettings_0.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            v10 = false;
            l_l_LocalPlayer_0_Mouse_0.Icon = "";
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        else
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v11 then
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:Connect(v27);
                    v12 = true;
                end;
            end;
        end;
    end;
end);
l_LocalPlayer_0.Changed:Connect(function(v30) --[[ Line: 92 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v10 (ref), l_GameSettings_0 (copy), v11 (ref), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v27 (copy), l_l_LocalPlayer_0_Mouse_0 (copy)
    if v30 == "DevEnableMouseLock" then
        if l_LocalPlayer_0.DevEnableMouseLock then
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v11 then
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:Connect(v27);
                    v12 = true;
                    return;
                end;
            end;
        else
            v10 = false;
            l_l_LocalPlayer_0_Mouse_0.Icon = "";
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        end;
    elseif v30 == "DevComputerMovementMode" then
        if l_LocalPlayer_0.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or l_LocalPlayer_0.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
            v10 = false;
            l_l_LocalPlayer_0_Mouse_0.Icon = "";
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        else
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v11 then
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:Connect(v27);
                    v12 = true;
                end;
            end;
        end;
    end;
end);
l_LocalPlayer_0.CharacterAdded:Connect(function(_) --[[ Line: 107 ]]
    -- upvalues: l_UserInputService_0 (copy)
    if not l_UserInputService_0.TouchEnabled then

    end;
end);
if not l_UserInputService_0.TouchEnabled and l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
    v9 = l_UserInputService_0.InputBegan:Connect(v27);
    v12 = true;
end;
v10 = l_LocalPlayer_0.DevEnableMouseLock and l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
if v10 then
    if v11 then
        v3.OnShiftLockToggled:Fire();
    end;
    if not v12 then
        v9 = l_UserInputService_0.InputBegan:Connect(v27);
        v12 = true;
    end;
end;
return v3;