local l_Players_0 = game:GetService("Players");
local l_Debris_0 = game:GetService("Debris");
local l_Lighting_0 = game:GetService("Lighting");
local l_TweenService_0 = game:GetService("TweenService");
local l_Parent_0 = script.Parent;
local l_Handle_0 = l_Parent_0:FindFirstChild("Handle");
local l_Mouse_0 = l_Players_0.LocalPlayer:GetMouse();
local v7 = false;
local v8 = nil;
local v9 = nil;
local l_Remotes_0 = l_Parent_0:WaitForChild("Remotes");
local l_ClientControls_0 = l_Remotes_0:WaitForChild("ClientControls");
local _ = l_Remotes_0:WaitForChild("ServerControls");
local v13 = {};
l_ClientControls_0.OnClientInvoke = function(v14, v15) --[[ Line: 23 ]] --[[ Name: OnClientInvoke ]]
    -- upvalues: v7 (ref), l_Mouse_0 (copy), v9 (ref), v13 (ref), l_Handle_0 (copy), l_Lighting_0 (copy), l_TweenService_0 (copy), l_Debris_0 (copy)
    if not v14 or not v7 then
        return;
    elseif v14 == "GetMouseData" then
        return {
            Position = l_Mouse_0.Hit.p, 
            Target = l_Mouse_0.Target
        };
    elseif v14 == "PlayAnimation" and v7 and v9 then
        for v16, v17 in next, v13 do
            if v17.Animation == v15.Animation then
                v17.AnimationTrack:Stop();
                table.remove(v13, v16);
            end;
        end;
        local v18 = v9:LoadAnimation(v15.Animation);
        table.insert(v13, {
            Animation = v15.Animation, 
            AnimationTrack = v18
        });
        v18:Play(v15.FadeTime, v15.Weight, v15.Speed);
        return;
    elseif v14 == "StopAnimation" and v15 then
        for v19, v20 in next, v13 do
            if v20.Animation == v15.Animation then
                v20.AnimationTrack:Stop();
                table.remove(v13, v19);
            end;
        end;
        return;
    elseif v14 == "PlaySound" and v15 and typeof(v15) == "Instance" and v15:IsA("Sound") then
        v15:Play();
        return;
    elseif v14 == "StopSound" and v15 and typeof(v15) == "Instance" and v15:IsA("Sound") then
        v15:Stop();
        return;
    else
        if v14 == "CameraFlash" and l_Handle_0 and (v15 or 20) >= (workspace.CurrentCamera.CFrame.p - l_Handle_0.Position).Magnitude then
            local l_ColorCorrectionEffect_0 = Instance.new("ColorCorrectionEffect");
            l_ColorCorrectionEffect_0.Parent = l_Lighting_0;
            local v22 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true);
            l_TweenService_0:Create(l_ColorCorrectionEffect_0, v22, {
                Brightness = 1
            }):Play();
            l_Debris_0:AddItem(l_ColorCorrectionEffect_0, 5);
        end;
        return;
    end;
end;
l_Parent_0.Equipped:Connect(function() --[[ Line: 65 ]]
    -- upvalues: v7 (ref), v8 (ref), l_Parent_0 (copy), v9 (ref)
    v7 = true;
    v8 = l_Parent_0.Parent;
    v9 = v8:FindFirstChildOfClass("Humanoid");
end);
l_Parent_0.Unequipped:Connect(function() --[[ Line: 71 ]]
    -- upvalues: v7 (ref), v13 (ref), v8 (ref), v9 (ref)
    v7 = false;
    for _, v24 in next, v13 do
        if v24 and v24.AnimationTrack then
            v24.AnimationTrack:Stop();
        end;
    end;
    v13 = {};
    v8 = nil;
    v9 = nil;
end);