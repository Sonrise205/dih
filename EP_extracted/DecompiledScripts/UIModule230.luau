local l_TweenService_0 = game:GetService("TweenService");
local v1 = {
    buttondown = {
        "rbxassetid://2663580411", 
        1, 
        0.2
    }, 
    buttonup = {
        "rbxassetid://2663580411", 
        1.2, 
        0.2
    }, 
    buttontick = {
        "rbxassetid://2663580555", 
        1, 
        0.5
    }, 
    popopen = {
        "rbxassetid://2663580258", 
        1.2, 
        0.2
    }, 
    popclose = {
        "rbxassetid://2663580258", 
        1, 
        0.2
    }, 
    chime = {
        "rbxassetid://6797300561", 
        1, 
        0.3
    }
};
local function _(v2) --[[ Line: 14 ]] --[[ Name: PlaySound ]]
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.SoundId = v2[1];
    l_Sound_0.PlaybackSpeed = v2[2];
    l_Sound_0.Volume = v2[3];
    l_Sound_0.Parent = workspace;
    l_Sound_0:Play();
    wait(5);
    l_Sound_0:Destroy();
end;
return {
    DesignGuiObject = function(v5, v6, v7, v8, v9, v10, v11, v12, v13, v14) --[[ Line: 39 ]] --[[ Name: DesignGuiObject ]]
        -- upvalues: l_TweenService_0 (copy), v1 (copy)
        local v15 = 0;
        local v16 = false;
        if v7 or v10 or v11 then
            local v17 = false;
            do
                local l_v17_0 = v17;
                local function v24() --[[ Line: 45 ]] --[[ Name: OnEnter ]]
                    -- upvalues: l_v17_0 (ref), v15 (ref), v7 (copy), v16 (ref), l_TweenService_0 (ref), v6 (copy), v10 (copy), v1 (ref)
                    if l_v17_0 == false then
                        l_v17_0 = true;
                        v15 = v15 + 1;
                        local l_v15_0 = v15;
                        if v7 then
                            for _, v21 in pairs(v7) do
                                if v21 == "enlarge" then
                                    v16 = true;
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1.05, 0, 1.05, 0)
                                    }):Play();
                                elseif v21 == "rise" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Position = UDim2.new(0.5, 0, 0.45, 0)
                                    }):Play();
                                elseif v21 == "lower" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Position = UDim2.new(0.5, 0, 0.55, 0)
                                    }):Play();
                                elseif v21 == "tilt" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Rotation = -25
                                    }):Play();
                                elseif v21 == "shake" then
                                    coroutine.wrap(function() --[[ Line: 62 ]]
                                        -- upvalues: l_TweenService_0 (ref), v6 (ref), v15 (ref), l_v15_0 (copy)
                                        l_TweenService_0:Create(v6, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Rotation = -15
                                        }):Play();
                                        wait(0.05);
                                        if v15 ~= l_v15_0 then
                                            return;
                                        else
                                            l_TweenService_0:Create(v6, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                Rotation = 10
                                            }):Play();
                                            wait(0.12);
                                            if v15 ~= l_v15_0 then
                                                return;
                                            else
                                                l_TweenService_0:Create(v6, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                    Rotation = -5
                                                }):Play();
                                                wait(0.16);
                                                if v15 ~= l_v15_0 then
                                                    return;
                                                else
                                                    l_TweenService_0:Create(v6, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                        Rotation = 0
                                                    }):Play();
                                                    return;
                                                end;
                                            end;
                                        end;
                                    end)();
                                elseif v21 == "wobble" then
                                    coroutine.wrap(function() --[[ Line: 75 ]]
                                        -- upvalues: l_TweenService_0 (ref), v6 (ref), l_v17_0 (ref), l_v15_0 (copy), v15 (ref)
                                        l_TweenService_0:Create(v6, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                            Rotation = -15
                                        }):Play();
                                        wait(0.4);
                                        while l_v17_0 and l_v15_0 == v15 do
                                            l_TweenService_0:Create(v6, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                Rotation = 15
                                            }):Play();
                                            wait(0.8);
                                            if l_v17_0 ~= false and l_v15_0 == v15 then
                                                l_TweenService_0:Create(v6, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                    Rotation = -15
                                                }):Play();
                                                wait(0.8);
                                            else
                                                break;
                                            end;
                                        end;
                                    end)();
                                end;
                            end;
                        end;
                        if v10 then
                            local v22 = v1[v10];
                            local l_Sound_1 = Instance.new("Sound");
                            l_Sound_1.SoundId = v22[1];
                            l_Sound_1.PlaybackSpeed = v22[2];
                            l_Sound_1.Volume = v22[3];
                            l_Sound_1.Parent = workspace;
                            l_Sound_1:Play();
                            wait(5);
                            l_Sound_1:Destroy();
                        end;
                    end;
                end;
                local function v29() --[[ Line: 94 ]] --[[ Name: OnLeave ]]
                    -- upvalues: l_v17_0 (ref), v7 (copy), v16 (ref), l_TweenService_0 (ref), v6 (copy), v11 (copy), v1 (ref)
                    if l_v17_0 then
                        l_v17_0 = false;
                        if v7 then
                            for _, v26 in pairs(v7) do
                                if v26 == "enlarge" then
                                    v16 = false;
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, 0, 1, 0)
                                    }):Play();
                                elseif v26 == "rise" or v26 == "lower" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Position = UDim2.new(0.5, 0, 0.5, 0)
                                    }):Play();
                                elseif v26 == "tilt" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Rotation = 0
                                    }):Play();
                                elseif v26 == "wobble" then
                                    l_TweenService_0:Create(v6, TweenInfo.new(math.abs(v6.Rotation) / 15 * 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                        Rotation = 0
                                    }):Play();
                                end;
                            end;
                        end;
                        if v11 then
                            local v27 = v1[v11];
                            local l_Sound_2 = Instance.new("Sound");
                            l_Sound_2.SoundId = v27[1];
                            l_Sound_2.PlaybackSpeed = v27[2];
                            l_Sound_2.Volume = v27[3];
                            l_Sound_2.Parent = workspace;
                            l_Sound_2:Play();
                            wait(5);
                            l_Sound_2:Destroy();
                        end;
                    end;
                end;
                v5.MouseEnter:connect(v24);
                v5.MouseLeave:connect(v29);
                local l_v29_0 = v29 --[[ copy: 14 -> 15 ]];
                v5.Parent:GetPropertyChangedSignal("Visible"):connect(function() --[[ Line: 118 ]]
                    -- upvalues: v5 (copy), l_v29_0 (copy)
                    if v5.Parent.Visible == false then
                        l_v29_0();
                    end;
                end);
            end;
        end;
        if v8 or v12 or v13 then
            local v31 = false;
            do
                local l_v31_0 = v31;
                local function v35() --[[ Line: 127 ]] --[[ Name: OnHold ]]
                    -- upvalues: l_v31_0 (ref), v8 (copy), l_TweenService_0 (ref), v6 (copy), v16 (ref), v12 (copy), v1 (ref)
                    if l_v31_0 == false then
                        l_v31_0 = true;
                        if v8 then
                            if v8 == "enlarge" then
                                l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(1.05, 0, 1.05, 0)
                                }):Play();
                            elseif v8 == "rise" then
                                l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Position = UDim2.new(0.5, 0, 0.45, 0)
                                }):Play();
                            elseif v8 == "lower" then
                                l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Position = UDim2.new(0.5, 0, 0.55, 0)
                                }):Play();
                            elseif v8 == "squish" then
                                if v16 then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1.155, 0, 0.945, 0)
                                    }):Play();
                                else
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1.1, 0, 0.9, 0)
                                    }):Play();
                                end;
                            elseif v8 == "squeeze" then
                                if v16 then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(0.945, 0, 0.945, 0)
                                    }):Play();
                                else
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(0.9, 0, 0.9, 0)
                                    }):Play();
                                end;
                            end;
                        end;
                        if v12 then
                            local v33 = v1[v12];
                            local l_Sound_3 = Instance.new("Sound");
                            l_Sound_3.SoundId = v33[1];
                            l_Sound_3.PlaybackSpeed = v33[2];
                            l_Sound_3.Volume = v33[3];
                            l_Sound_3.Parent = workspace;
                            l_Sound_3:Play();
                            wait(5);
                            l_Sound_3:Destroy();
                        end;
                    end;
                end;
                local function v38() --[[ Line: 156 ]] --[[ Name: OnRelease ]]
                    -- upvalues: l_v31_0 (ref), v8 (copy), l_TweenService_0 (ref), v6 (copy), v16 (ref), v13 (copy), v1 (ref)
                    if l_v31_0 then
                        l_v31_0 = false;
                        if v8 then
                            if v8 == "enlarge" then
                                l_TweenService_0:Create(v6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(1, 0, 1, 0)
                                }):Play();
                            elseif v8 == "rise" or v8 == "lower" then
                                l_TweenService_0:Create(v6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Position = UDim2.new(0.5, 0, 0.5, 0)
                                }):Play();
                            elseif v8 == "squish" then
                                if v16 then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1.05, 0, 1.05, 0)
                                    }):Play();
                                else
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, 0, 1, 0)
                                    }):Play();
                                end;
                            elseif v8 == "squeeze" then
                                if v16 then
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1.05, 0, 1.05, 0)
                                    }):Play();
                                else
                                    l_TweenService_0:Create(v6, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, 0, 1, 0)
                                    }):Play();
                                end;
                            end;
                        end;
                        if v13 then
                            local v36 = v1[v13];
                            local l_Sound_4 = Instance.new("Sound");
                            l_Sound_4.SoundId = v36[1];
                            l_Sound_4.PlaybackSpeed = v36[2];
                            l_Sound_4.Volume = v36[3];
                            l_Sound_4.Parent = workspace;
                            l_Sound_4:Play();
                            wait(5);
                            l_Sound_4:Destroy();
                        end;
                    end;
                end;
                v5.InputBegan:connect(function(v39) --[[ Line: 183 ]]
                    -- upvalues: v35 (copy)
                    if v39.UserInputState == Enum.UserInputState.Begin and (v39.UserInputType == Enum.UserInputType.MouseButton1 or v39.UserInputType == Enum.UserInputType.Touch or v39.KeyCode == Enum.KeyCode.ButtonA) then
                        v35();
                    end;
                end);
                v5.InputEnded:connect(function(v40) --[[ Line: 188 ]]
                    -- upvalues: v38 (copy)
                    if v40.UserInputState == Enum.UserInputState.End and (v40.UserInputType == Enum.UserInputType.MouseButton1 or v40.KeyCode == Enum.KeyCode.ButtonA) then
                        v38();
                    end;
                end);
                v5.MouseLeave:connect(v38);
                v5.SelectionLost:connect(v38);
                v5.Parent:GetPropertyChangedSignal("Visible"):connect(function() --[[ Line: 195 ]]
                    -- upvalues: v5 (copy), v38 (copy)
                    if v5.Parent.Visible == false then
                        v38();
                    end;
                end);
            end;
        end;
        if (v9 or v14) and (v5:IsA("TextButton") or v5:IsA("ImageButton")) then
            local function v43() --[[ Line: 202 ]] --[[ Name: OnClick ]]
                -- upvalues: v14 (copy), v1 (ref)
                if v14 then
                    local v41 = v1[v14];
                    local l_Sound_5 = Instance.new("Sound");
                    l_Sound_5.SoundId = v41[1];
                    l_Sound_5.PlaybackSpeed = v41[2];
                    l_Sound_5.Volume = v41[3];
                    l_Sound_5.Parent = workspace;
                    l_Sound_5:Play();
                    wait(5);
                    l_Sound_5:Destroy();
                end;
            end;
            v5.MouseButton1Click:connect(v43);
        end;
    end
};