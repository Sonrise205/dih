local l_UserInputService_0 = game:GetService("UserInputService");
local l_ProximityPromptService_0 = game:GetService("ProximityPromptService");
local l_TweenService_0 = game:GetService("TweenService");
local l_TextService_0 = game:GetService("TextService");
local l_Players_0 = game:GetService("Players");
storageQuestStuff = game.ReplicatedStorage.questStuff;
remote = storageQuestStuff.questRemote;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
promptDisable = l_LocalPlayer_0:WaitForChild("hideprompts");
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local v7 = {
    [Enum.KeyCode.ButtonX] = "rbxasset://textures/ui/Controls/xboxX.png", 
    [Enum.KeyCode.ButtonY] = "rbxasset://textures/ui/Controls/xboxY.png", 
    [Enum.KeyCode.ButtonA] = "rbxasset://textures/ui/Controls/xboxA.png", 
    [Enum.KeyCode.ButtonB] = "rbxasset://textures/ui/Controls/xboxB.png", 
    [Enum.KeyCode.DPadLeft] = "rbxasset://textures/ui/Controls/dpadLeft.png", 
    [Enum.KeyCode.DPadRight] = "rbxasset://textures/ui/Controls/dpadRight.png", 
    [Enum.KeyCode.DPadUp] = "rbxasset://textures/ui/Controls/dpadUp.png", 
    [Enum.KeyCode.DPadDown] = "rbxasset://textures/ui/Controls/dpadDown.png", 
    [Enum.KeyCode.ButtonSelect] = "rbxasset://textures/ui/Controls/xboxView.png", 
    [Enum.KeyCode.ButtonStart] = "rbxasset://textures/ui/Controls/xboxmenu.png", 
    [Enum.KeyCode.ButtonL1] = "rbxasset://textures/ui/Controls/xboxLB.png", 
    [Enum.KeyCode.ButtonR1] = "rbxasset://textures/ui/Controls/xboxRB.png", 
    [Enum.KeyCode.ButtonL2] = "rbxasset://textures/ui/Controls/xboxLT.png", 
    [Enum.KeyCode.ButtonR2] = "rbxasset://textures/ui/Controls/xboxRT.png", 
    [Enum.KeyCode.ButtonL3] = "rbxasset://textures/ui/Controls/xboxLS.png", 
    [Enum.KeyCode.ButtonR3] = "rbxasset://textures/ui/Controls/xboxRS.png", 
    [Enum.KeyCode.Thumbstick1] = "rbxasset://textures/ui/Controls/xboxLSDirectional.png", 
    [Enum.KeyCode.Thumbstick2] = "rbxasset://textures/ui/Controls/xboxRSDirectional.png"
};
local v8 = {
    [Enum.KeyCode.Backspace] = "rbxasset://textures/ui/Controls/backspace.png", 
    [Enum.KeyCode.Return] = "rbxasset://textures/ui/Controls/return.png", 
    [Enum.KeyCode.LeftShift] = "rbxasset://textures/ui/Controls/shift.png", 
    [Enum.KeyCode.RightShift] = "rbxasset://textures/ui/Controls/shift.png", 
    [Enum.KeyCode.Tab] = "rbxasset://textures/ui/Controls/tab.png"
};
local v9 = {
    ["'"] = "rbxasset://textures/ui/Controls/apostrophe.png", 
    [","] = "rbxasset://textures/ui/Controls/comma.png", 
    ["`"] = "rbxasset://textures/ui/Controls/graveaccent.png", 
    ["."] = "rbxasset://textures/ui/Controls/period.png", 
    [" "] = "rbxasset://textures/ui/Controls/spacebar.png"
};
local v10 = {
    [Enum.KeyCode.LeftControl] = "Ctrl", 
    [Enum.KeyCode.RightControl] = "Ctrl", 
    [Enum.KeyCode.LeftAlt] = "Alt", 
    [Enum.KeyCode.RightAlt] = "Alt", 
    [Enum.KeyCode.F1] = "F1", 
    [Enum.KeyCode.F2] = "F2", 
    [Enum.KeyCode.F3] = "F3", 
    [Enum.KeyCode.F4] = "F4", 
    [Enum.KeyCode.F5] = "F5", 
    [Enum.KeyCode.F6] = "F6", 
    [Enum.KeyCode.F7] = "F7", 
    [Enum.KeyCode.F8] = "F8", 
    [Enum.KeyCode.F9] = "F9", 
    [Enum.KeyCode.F10] = "F10", 
    [Enum.KeyCode.F11] = "F11", 
    [Enum.KeyCode.F12] = "F12"
};
local function _() --[[ Line: 72 ]] --[[ Name: getScreenGui ]]
    -- upvalues: l_PlayerGui_0 (copy)
    local l_ProximityPrompts_0 = l_PlayerGui_0:FindFirstChild("ProximityPrompts");
    if l_ProximityPrompts_0 == nil then
        l_ProximityPrompts_0 = Instance.new("ScreenGui");
        l_ProximityPrompts_0.Name = "ProximityPrompts";
        l_ProximityPrompts_0.ResetOnSpawn = false;
        l_ProximityPrompts_0.Parent = l_PlayerGui_0;
    end;
    return l_ProximityPrompts_0;
end;
local function v18(v13, v14) --[[ Line: 83 ]] --[[ Name: createProgressBarGradient ]]
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Size = UDim2.fromScale(0.5, 1);
    l_Frame_0.Position = UDim2.fromScale(v14 and 0 or 0.5, 0);
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.ClipsDescendants = true;
    l_Frame_0.Parent = v13;
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Size = UDim2.fromScale(2, 1);
    l_ImageLabel_0.Position = UDim2.fromScale(v14 and 0 or -1, 0);
    l_ImageLabel_0.Image = "rbxasset://textures/ui/Controls/RadialFill.png";
    l_ImageLabel_0.Parent = l_Frame_0;
    local l_UIGradient_0 = Instance.new("UIGradient");
    l_UIGradient_0.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0), 
        NumberSequenceKeypoint.new(0.4999, 0), 
        NumberSequenceKeypoint.new(0.5, 1), 
        NumberSequenceKeypoint.new(1, 1)
    });
    l_UIGradient_0.Rotation = v14 and 180 or 0;
    l_UIGradient_0.Parent = l_ImageLabel_0;
    return l_UIGradient_0;
end;
local function v25() --[[ Line: 111 ]] --[[ Name: createCircularProgressBar ]]
    -- upvalues: v18 (copy)
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "CircularProgressBar";
    l_Frame_1.Size = UDim2.fromOffset(58, 58);
    l_Frame_1.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_1.Position = UDim2.fromScale(0.5, 0.5);
    l_Frame_1.BackgroundTransparency = 1;
    local v20 = v18(l_Frame_1, true);
    local v21 = v18(l_Frame_1, false);
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Name = "Progress";
    l_NumberValue_0.Parent = l_Frame_1;
    l_NumberValue_0.Changed:Connect(function(v23) --[[ Line: 125 ]]
        -- upvalues: v20 (copy), v21 (copy)
        local v24 = math.clamp(v23 * 360, 0, 360);
        v20.Rotation = math.clamp(v24, 180, 360);
        v21.Rotation = math.clamp(v24, 0, 180);
    end);
    return l_Frame_1;
end;
local function v87(v26, v27, v28) --[[ Line: 134 ]] --[[ Name: createPrompt ]]
    -- upvalues: l_TweenService_0 (copy), v7 (copy), l_UserInputService_0 (copy), v8 (copy), v9 (copy), v10 (copy), v25 (copy), l_TextService_0 (copy)
    local v29 = {};
    local v30 = {};
    local v31 = {};
    local v32 = {};
    local v33 = TweenInfo.new(v26.HoldDuration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    local v34 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v35 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v36 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    local l_BillboardGui_0 = Instance.new("BillboardGui");
    l_BillboardGui_0.Name = "Prompt";
    l_BillboardGui_0.AlwaysOnTop = true;
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.BackgroundTransparency = 1;
    l_ImageLabel_1.AnchorPoint = Vector2.new(0.5, 0.5);
    l_ImageLabel_1.Position = UDim2.fromScale(0.5, 0.5);
    l_ImageLabel_1.Size = UDim2.fromOffset(300, 200);
    l_ImageLabel_1.ImageColor3 = Color3.new(0, 0, 0);
    l_ImageLabel_1.ImageTransparency = 1;
    l_ImageLabel_1.Image = "rbxassetid://52140820";
    l_ImageLabel_1.Parent = l_BillboardGui_0;
    table.insert(v29, l_TweenService_0:Create(l_ImageLabel_1, v35, {
        ImageTransparency = 1
    }));
    table.insert(v30, l_TweenService_0:Create(l_ImageLabel_1, v35, {
        ImageTransparency = 0.5
    }));
    table.insert(v31, l_TweenService_0:Create(l_ImageLabel_1, v35, {
        ImageTransparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_ImageLabel_1, v35, {
        ImageTransparency = 0.5
    }));
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Size = UDim2.fromScale(0.5, 1);
    l_Frame_2.BackgroundTransparency = 1;
    l_Frame_2.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5);
    l_Frame_2.Parent = l_BillboardGui_0;
    local l_UICorner_0 = Instance.new("UICorner");
    l_UICorner_0.CornerRadius = UDim.new(0.25, 0);
    l_UICorner_0.Parent = l_Frame_2;
    local l_Frame_3 = Instance.new("Frame");
    l_Frame_3.Name = "InputFrame";
    l_Frame_3.Size = UDim2.fromScale(1, 1);
    l_Frame_3.BackgroundTransparency = 1;
    l_Frame_3.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    l_Frame_3.Parent = l_Frame_2;
    local l_Frame_4 = Instance.new("Frame");
    l_Frame_4.Size = UDim2.fromScale(1, 1);
    l_Frame_4.Position = UDim2.fromScale(0.5, 0.5);
    l_Frame_4.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_4.BackgroundTransparency = 1;
    l_Frame_4.Parent = l_Frame_3;
    local l_UIScale_0 = Instance.new("UIScale");
    l_UIScale_0.Parent = l_Frame_4;
    local v44 = v27 == Enum.ProximityPromptInputType.Touch and 1.6 or 1.33;
    table.insert(v29, l_TweenService_0:Create(l_UIScale_0, v35, {
        Scale = v44
    }));
    table.insert(v30, l_TweenService_0:Create(l_UIScale_0, v35, {
        Scale = 1
    }));
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "ActionText";
    l_TextLabel_0.Size = UDim2.fromScale(1, 1);
    l_TextLabel_0.Font = Enum.Font.GothamMedium;
    l_TextLabel_0.TextSize = 19;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.TextTransparency = 1;
    l_TextLabel_0.TextStrokeTransparency = 0.5;
    l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_0.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_0.Parent = l_Frame_2;
    table.insert(v29, l_TweenService_0:Create(l_TextLabel_0, v35, {
        TextTransparency = 1
    }));
    table.insert(v30, l_TweenService_0:Create(l_TextLabel_0, v35, {
        TextTransparency = 0
    }));
    table.insert(v31, l_TweenService_0:Create(l_TextLabel_0, v35, {
        TextTransparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_TextLabel_0, v35, {
        TextTransparency = 0
    }));
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "ObjectText";
    l_TextLabel_1.Size = UDim2.fromScale(1, 1);
    l_TextLabel_1.Font = Enum.Font.GothamMedium;
    l_TextLabel_1.TextSize = 14;
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.TextTransparency = 1;
    l_TextLabel_1.TextStrokeTransparency = 0.5;
    l_TextLabel_1.TextColor3 = Color3.new(0.7, 0.7, 0.7);
    l_TextLabel_1.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_1.Parent = l_Frame_2;
    table.insert(v29, l_TweenService_0:Create(l_TextLabel_1, v35, {
        TextTransparency = 1
    }));
    table.insert(v30, l_TweenService_0:Create(l_TextLabel_1, v35, {
        TextTransparency = 0
    }));
    table.insert(v31, l_TweenService_0:Create(l_TextLabel_1, v35, {
        TextTransparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_TextLabel_1, v35, {
        TextTransparency = 0
    }));
    table.insert(v29, l_TweenService_0:Create(l_Frame_2, v35, {
        Size = UDim2.fromScale(0.5, 1), 
        BackgroundTransparency = 1
    }));
    table.insert(v30, l_TweenService_0:Create(l_Frame_2, v35, {
        Size = UDim2.fromScale(1, 1), 
        BackgroundTransparency = 1
    }));
    table.insert(v31, l_TweenService_0:Create(l_Frame_2, v35, {
        Size = UDim2.fromScale(0.5, 1), 
        BackgroundTransparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_Frame_2, v35, {
        Size = UDim2.fromScale(1, 1), 
        BackgroundTransparency = 1
    }));
    local l_Frame_5 = Instance.new("Frame");
    l_Frame_5.Name = "RoundFrame";
    l_Frame_5.Size = UDim2.fromOffset(48, 48);
    l_Frame_5.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5);
    l_Frame_5.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_5.Position = UDim2.fromScale(0.5, 0.5);
    l_Frame_5.BackgroundTransparency = 1;
    l_Frame_5.Parent = l_Frame_4;
    local l_UICorner_1 = Instance.new("UICorner");
    l_UICorner_1.CornerRadius = UDim.new(0.5, 0);
    l_UICorner_1.Parent = l_Frame_5;
    local l_UIStroke_0 = Instance.new("UIStroke");
    l_UIStroke_0.Thickness = 2;
    l_UIStroke_0.Transparency = 0.75;
    l_UIStroke_0.Parent = l_Frame_5;
    table.insert(v31, l_TweenService_0:Create(l_Frame_5, v36, {
        BackgroundTransparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_Frame_5, v36, {
        BackgroundTransparency = 0
    }));
    table.insert(v31, l_TweenService_0:Create(l_UIStroke_0, v36, {
        Transparency = 1
    }));
    table.insert(v32, l_TweenService_0:Create(l_UIStroke_0, v36, {
        Transparency = 0.75
    }));
    if v27 == Enum.ProximityPromptInputType.Gamepad then
        if v7[v26.GamepadKeyCode] then
            local l_ImageLabel_2 = Instance.new("ImageLabel");
            l_ImageLabel_2.Name = "ButtonImage";
            l_ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5);
            l_ImageLabel_2.Size = UDim2.fromOffset(24, 24);
            l_ImageLabel_2.Position = UDim2.fromScale(0.5, 0.5);
            l_ImageLabel_2.BackgroundTransparency = 1;
            l_ImageLabel_2.ImageTransparency = 1;
            l_ImageLabel_2.Image = v7[v26.GamepadKeyCode];
            l_ImageLabel_2.Parent = l_Frame_4;
            table.insert(v31, l_TweenService_0:Create(l_ImageLabel_2, v36, {
                ImageTransparency = 1
            }));
            table.insert(v32, l_TweenService_0:Create(l_ImageLabel_2, v36, {
                ImageTransparency = 0
            }));
        end;
    elseif v27 == Enum.ProximityPromptInputType.Touch then
        local l_ImageLabel_3 = Instance.new("ImageLabel");
        l_ImageLabel_3.Name = "ButtonImage";
        l_ImageLabel_3.BackgroundTransparency = 1;
        l_ImageLabel_3.ImageTransparency = 1;
        l_ImageLabel_3.Size = UDim2.fromOffset(25, 31);
        l_ImageLabel_3.AnchorPoint = Vector2.new(0.5, 0.5);
        l_ImageLabel_3.Position = UDim2.fromScale(0.5, 0.5);
        l_ImageLabel_3.Image = "rbxasset://textures/ui/Controls/TouchTapIcon.png";
        l_ImageLabel_3.Parent = l_Frame_4;
        table.insert(v31, l_TweenService_0:Create(l_ImageLabel_3, v36, {
            ImageTransparency = 1
        }));
        table.insert(v32, l_TweenService_0:Create(l_ImageLabel_3, v36, {
            ImageTransparency = 0
        }));
    else
        local l_ImageLabel_4 = Instance.new("ImageLabel");
        l_ImageLabel_4.Name = "ButtonImage";
        l_ImageLabel_4.BackgroundTransparency = 1;
        l_ImageLabel_4.ImageTransparency = 1;
        l_ImageLabel_4.Size = UDim2.fromOffset(28, 30);
        l_ImageLabel_4.AnchorPoint = Vector2.new(0.5, 0.5);
        l_ImageLabel_4.Position = UDim2.fromScale(0.5, 0.5);
        l_ImageLabel_4.Image = "rbxasset://textures/ui/Controls/key_single.png";
        l_ImageLabel_4.Parent = l_Frame_4;
        table.insert(v31, l_TweenService_0:Create(l_ImageLabel_4, v36, {
            ImageTransparency = 1
        }));
        table.insert(v32, l_TweenService_0:Create(l_ImageLabel_4, v36, {
            ImageTransparency = 0
        }));
        local l_l_UserInputService_0_StringForKeyCode_0 = l_UserInputService_0:GetStringForKeyCode(v26.KeyboardKeyCode);
        local v54 = v8[v26.KeyboardKeyCode];
        if v54 == nil then
            v54 = v9[l_l_UserInputService_0_StringForKeyCode_0];
        end;
        if v54 == nil then
            local v55 = v10[v26.KeyboardKeyCode];
            if v55 then
                l_l_UserInputService_0_StringForKeyCode_0 = v55;
            end;
        end;
        if v54 then
            local l_ImageLabel_5 = Instance.new("ImageLabel");
            l_ImageLabel_5.Name = "ButtonImage";
            l_ImageLabel_5.AnchorPoint = Vector2.new(0.5, 0.5);
            l_ImageLabel_5.Size = UDim2.fromOffset(36, 36);
            l_ImageLabel_5.Position = UDim2.fromScale(0.5, 0.5);
            l_ImageLabel_5.BackgroundTransparency = 1;
            l_ImageLabel_5.ImageTransparency = 1;
            l_ImageLabel_5.Image = v54;
            l_ImageLabel_5.Parent = l_Frame_4;
            table.insert(v31, l_TweenService_0:Create(l_ImageLabel_5, v36, {
                ImageTransparency = 1
            }));
            table.insert(v32, l_TweenService_0:Create(l_ImageLabel_5, v36, {
                ImageTransparency = 0
            }));
        elseif l_l_UserInputService_0_StringForKeyCode_0 ~= nil and l_l_UserInputService_0_StringForKeyCode_0 ~= "" then
            local l_TextLabel_2 = Instance.new("TextLabel");
            l_TextLabel_2.Name = "ButtonText";
            l_TextLabel_2.Position = UDim2.fromOffset(0, -1);
            l_TextLabel_2.Size = UDim2.fromScale(1, 1);
            l_TextLabel_2.Font = Enum.Font.GothamMedium;
            l_TextLabel_2.TextSize = 14;
            if string.len(l_l_UserInputService_0_StringForKeyCode_0) > 2 then
                l_TextLabel_2.TextSize = 12;
            end;
            l_TextLabel_2.BackgroundTransparency = 1;
            l_TextLabel_2.TextTransparency = 1;
            l_TextLabel_2.TextColor3 = Color3.new(1, 1, 1);
            l_TextLabel_2.TextXAlignment = Enum.TextXAlignment.Center;
            l_TextLabel_2.Text = l_l_UserInputService_0_StringForKeyCode_0;
            l_TextLabel_2.Parent = l_Frame_4;
            table.insert(v31, l_TweenService_0:Create(l_TextLabel_2, v36, {
                TextTransparency = 1
            }));
            table.insert(v32, l_TweenService_0:Create(l_TextLabel_2, v36, {
                TextTransparency = 0
            }));
        else
            error("ProximityPrompt '" .. v26.Name .. "' has an unsupported keycode for rendering UI: " .. tostring(v26.KeyboardKeyCode));
        end;
    end;
    if v27 == Enum.ProximityPromptInputType.Touch or v26.ClickablePrompt then
        local l_TextButton_0 = Instance.new("TextButton");
        l_TextButton_0.BackgroundTransparency = 1;
        l_TextButton_0.TextTransparency = 1;
        l_TextButton_0.Size = UDim2.fromScale(1, 1);
        l_TextButton_0.Parent = l_BillboardGui_0;
        local v59 = false;
        do
            local l_v59_0 = v59;
            l_TextButton_0.InputBegan:Connect(function(v61) --[[ Line: 380 ]]
                -- upvalues: v26 (copy), l_v59_0 (ref)
                if (v61.UserInputType == Enum.UserInputType.Touch or v61.UserInputType == Enum.UserInputType.MouseButton1) and v61.UserInputState ~= Enum.UserInputState.Change then
                    v26:InputHoldBegin();
                    l_v59_0 = true;
                end;
            end);
            l_TextButton_0.InputEnded:Connect(function(v62) --[[ Line: 391 ]]
                -- upvalues: l_v59_0 (ref), v26 (copy)
                if (v62.UserInputType == Enum.UserInputType.Touch or v62.UserInputType == Enum.UserInputType.MouseButton1) and l_v59_0 then
                    l_v59_0 = false;
                    v26:InputHoldEnd();
                end;
            end);
            l_BillboardGui_0.Active = true;
        end;
    end;
    if v26.HoldDuration > 0 then
        local v63 = v25();
        v63.Parent = l_Frame_4;
        table.insert(v29, l_TweenService_0:Create(v63.Progress, v33, {
            Value = 1
        }));
        table.insert(v30, l_TweenService_0:Create(v63.Progress, v34, {
            Value = 0
        }));
    end;
    local v64 = nil;
    local v65 = nil;
    local v66 = nil;
    local v67 = nil;
    if v26.HoldDuration > 0 then
        v64 = v26.PromptButtonHoldBegan:Connect(function() --[[ Line: 425 ]]
            -- upvalues: v29 (copy)
            for _, v69 in ipairs(v29) do
                v69:Play();
            end;
        end);
        v65 = v26.PromptButtonHoldEnded:Connect(function() --[[ Line: 431 ]]
            -- upvalues: v30 (copy)
            for _, v71 in ipairs(v30) do
                v71:Play();
            end;
        end);
    end;
    v66 = v26.Triggered:Connect(function() --[[ Line: 438 ]]
        -- upvalues: v31 (copy)
        for _, v73 in ipairs(v31) do
            v73:Play();
        end;
    end);
    v67 = v26.TriggerEnded:Connect(function() --[[ Line: 444 ]]
        -- upvalues: v32 (copy)
        for _, v75 in ipairs(v32) do
            v75:Play();
        end;
    end);
    local function v81() --[[ Line: 450 ]] --[[ Name: updateUIFromPrompt ]]
        -- upvalues: l_TextService_0 (ref), v26 (copy), l_TextLabel_0 (copy), l_TextLabel_1 (copy), l_BillboardGui_0 (copy)
        local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(v26.ActionText, 19, Enum.Font.GothamMedium, Vector2.new(1000, 1000));
        local l_l_TextService_0_TextSize_1 = l_TextService_0:GetTextSize(v26.ObjectText, 14, Enum.Font.GothamMedium, Vector2.new(1000, 1000));
        local v78 = math.max(l_l_TextService_0_TextSize_0.X, l_l_TextService_0_TextSize_1.X);
        local v79 = 72;
        if v26.ActionText ~= nil and v26.ActionText ~= "" or v26.ObjectText ~= nil and v26.ObjectText ~= "" then
            v79 = v78 + 72 + 24;
        end;
        local v80 = 0;
        if v26.ObjectText ~= nil and v26.ObjectText ~= "" then
            v80 = 9;
        end;
        l_TextLabel_0.Position = UDim2.new(0.5, 72 - v79 / 2, 0, v80);
        l_TextLabel_1.Position = UDim2.new(0.5, 72 - v79 / 2, 0, -10);
        l_TextLabel_0.Text = v26.ActionText;
        l_TextLabel_1.Text = v26.ObjectText;
        l_TextLabel_0.AutoLocalize = v26.AutoLocalize;
        l_TextLabel_0.RootLocalizationTable = v26.RootLocalizationTable;
        l_TextLabel_1.AutoLocalize = v26.AutoLocalize;
        l_TextLabel_1.RootLocalizationTable = v26.RootLocalizationTable;
        l_BillboardGui_0.Size = UDim2.fromOffset(v79, 72);
        l_BillboardGui_0.SizeOffset = Vector2.new(v26.UIOffset.X / l_BillboardGui_0.Size.Width.Offset, v26.UIOffset.Y / l_BillboardGui_0.Size.Height.Offset);
    end;
    local v82 = v26.Changed:Connect(v81);
    v81();
    l_BillboardGui_0.Adornee = v26.Parent;
    l_BillboardGui_0.Parent = v28;
    for _, v84 in ipairs(v32) do
        v84:Play();
    end;
    return function() --[[ Line: 508 ]] --[[ Name: cleanup ]]
        -- upvalues: v64 (ref), v65 (ref), v66 (ref), v67 (ref), v82 (copy), v31 (copy), l_BillboardGui_0 (copy)
        if v64 then
            v64:Disconnect();
        end;
        if v65 then
            v65:Disconnect();
        end;
        v66:Disconnect();
        v67:Disconnect();
        v82:Disconnect();
        for _, v86 in ipairs(v31) do
            v86:Play();
        end;
        task.wait(0.2);
        l_BillboardGui_0.Parent = nil;
    end;
end;
(function() --[[ Line: 533 ]] --[[ Name: onLoad ]]
    -- upvalues: l_ProximityPromptService_0 (copy), l_PlayerGui_0 (copy), v87 (copy)
    l_ProximityPromptService_0.PromptShown:Connect(function(v88, v89) --[[ Line: 534 ]]
        -- upvalues: l_PlayerGui_0 (ref), v87 (ref)
        if v88.Style == Enum.ProximityPromptStyle.Default then
            return;
        else
            local l_ProximityPrompts_1 = l_PlayerGui_0:FindFirstChild("ProximityPrompts");
            if l_ProximityPrompts_1 == nil then
                l_ProximityPrompts_1 = Instance.new("ScreenGui");
                l_ProximityPrompts_1.Name = "ProximityPrompts";
                l_ProximityPrompts_1.ResetOnSpawn = false;
                l_ProximityPrompts_1.Parent = l_PlayerGui_0;
            end;
            l_ProximityPrompts_1 = v87(v88, v89, l_ProximityPrompts_1);
            v88.PromptHidden:Wait();
            l_ProximityPrompts_1();
            return;
        end;
    end);
    l_ProximityPromptService_0.PromptTriggered:Connect(function(v91, _) --[[ Line: 547 ]]
        remote:FireServer(v91.Name, {
            prompt = v91
        });
        local v93 = string.split(promptDisable.Value, ",");
        v93[1] = "1";
        promptDisable.Value = table.concat(v93, ",");
        task.wait(0.5);
        v93 = string.split(promptDisable.Value, ",");
        v93[1] = "0";
        promptDisable.Value = table.concat(v93, ",");
    end);
    local function v94() --[[ Line: 558 ]] --[[ Name: settingUpdate ]]
        -- upvalues: l_ProximityPromptService_0 (ref)
        l_ProximityPromptService_0.Enabled = promptDisable.Value == "0,0,0,0,0,0,0,0";
    end;
    l_ProximityPromptService_0.Enabled = promptDisable.Value == "0,0,0,0,0,0,0,0";
    promptDisable:GetPropertyChangedSignal("Value"):Connect(v94);
end)();