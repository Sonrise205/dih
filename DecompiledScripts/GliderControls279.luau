local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local _ = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_Parent_0 = script.Parent;
local l_Handle_0 = l_Parent_0:WaitForChild("Handle");
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local l_ServerControls_0 = l_Parent_0:WaitForChild("Remotes"):WaitForChild("ServerControls");
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local v17 = false;
local v18 = false;
local v19 = false;
local v20 = tostring((0/0));
local v21 = {};
local v22 = {
    Fly = {
        Animation = l_Parent_0:WaitForChild("Animations"):WaitForChild("R6"):WaitForChild("Fly"), 
        FadeTime = 0.3, 
        Weight = nil, 
        Speed = nil
    }
};
local function _() --[[ Line: 39 ]] --[[ Name: DropBomb ]]

end;
SetAnimation = function(v24, v25) --[[ Line: 43 ]] --[[ Name: SetAnimation ]]
    -- upvalues: v13 (ref), v19 (ref), v21 (copy)
    if not v13 or v13.Health == 0 then
        return;
    elseif v24 == "PlayAnimation" and v25 and v19 then
        for v26, v27 in pairs(v21) do
            if v27.Animation == v25.Animation then
                v27.AnimationTrack:Stop();
                table.remove(v21, v26);
            end;
        end;
        local v28 = v13:LoadAnimation(v25.Animation);
        table.insert(v21, {
            Animation = v25.Animation, 
            AnimationTrack = v28
        });
        v28:Play(v25.FadeTime, v25.Weight, v25.Speed);
        return;
    else
        if v24 == "StopAnimation" and v25 then
            for v29, v30 in pairs(v21) do
                if v30.Animation == v25.Animation then
                    v30.AnimationTrack:Stop(v25.FadeTime);
                    table.remove(v21, v29);
                end;
            end;
        end;
        return;
    end;
end;
local function v31() --[[ Line: 67 ]] --[[ Name: EndFlight ]]
    -- upvalues: v17 (ref), l_LocalPlayer_0 (copy), v12 (ref), v13 (ref), l_ContextActionService_0 (copy), v22 (ref)
    v17 = false;
    workspace.CurrentCamera.CameraSubject = l_LocalPlayer_0.Character;
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
    v12.RotVelocity = Vector3.new(0, 0, 0, 0);
    v13:ChangeState(Enum.HumanoidStateType.Freefall);
    l_ContextActionService_0:UnbindAction("Glider_Unequip");
    SetAnimation("StopAnimation", v22.Fly);
end;
local function v36() --[[ Line: 78 ]] --[[ Name: BeginFlight ]]
    -- upvalues: v14 (ref), v12 (ref), v15 (ref), v13 (ref), v17 (ref), l_Handle_0 (copy), v16 (ref), l_ContextActionService_0 (copy), v19 (ref), l_ServerControls_0 (copy), v31 (copy), l_RunService_0 (copy), v22 (ref)
    v14 = v12:WaitForChild("FlyingForce", 5);
    v15 = v12:WaitForChild("FlyingGyro", 5);
    if not v14 or not v15 then
        return;
    else
        v13.Jump = true;
        wait(0.2);
        if v17 then
            return;
        else
            for v32 = 0, 1, 0.1 do
                v15.MaxTorque = Vector3.new(v32 * 10000, v32 * 10000, v32 * 10000);
            end;
            v17 = true;
            workspace.CurrentCamera.CameraSubject = l_Handle_0;
            workspace.CurrentCamera.CameraType = Enum.CameraType.Track;
            v13.Sit = true;
            v16 = (v12.CFrame - v12.CFrame.p) * CFrame.Angles(0, 0, 0.01);
            l_ContextActionService_0:BindAction("Glider_Unequip", function(_, _, v35) --[[ Line: 95 ]]
                -- upvalues: v19 (ref), v17 (ref), l_ServerControls_0 (ref), v31 (ref), l_RunService_0 (ref)
                if v19 and v17 then
                    l_ServerControls_0:InvokeServer("KeyPressed", v35.KeyCode);
                    v31();
                    l_RunService_0:UnbindFromRenderStep("Glider_Controls");
                end;
            end, false, Enum.KeyCode.Space);
            SetAnimation("PlayAnimation", v22.Fly);
            return;
        end;
    end;
end;
local function v37(v38) --[[ Line: 106 ]] --[[ Name: GetMassOf ]]
    -- upvalues: v37 (copy)
    if v38:IsA("BasePart") then
        return v38:GetMass();
    else
        local v39 = 0;
        for _, v41 in pairs(v38:GetChildren()) do
            v39 = v39 + v37(v41);
        end;
        return v39;
    end;
end;
local function v46(v42, v43, v44) --[[ Line: 118 ]] --[[ Name: Slerp ]]
    local v45 = math.acos((math.min(1, v43:Dot(v44))));
    if v45 < 0.01 then
        return (1 - v42) * v43 + v42 * v44;
    else
        return math.sin((1 - v42) * v45) / math.sin(v45) * v43 + math.sin(v42 * v45) / math.sin(v45) * v44;
    end;
end;
local function v65(v47) --[[ Line: 127 ]] --[[ Name: Update ]]
    -- upvalues: v17 (ref), v13 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v18 (ref), v16 (ref), v46 (copy), v20 (copy), v12 (ref), v15 (ref), v37 (copy), l_LocalPlayer_0 (copy), v14 (ref)
    if v17 and v13 and v13.Health > 0 then
        local v48 = workspace.CurrentCamera.CFrame * CFrame.Angles(0.6, 0.6, 0.6);
        v48 = CFrame.new(v48.p, l_l_LocalPlayer_0_Mouse_0.Hit.p);
        if v18 then
            local v49 = math.acos((v16.lookVector:Dot(v48.lookVector)));
            local v50 = math.min(1, 1.5 * v47 / v49);
            local v51 = v46(v50, v16.lookVector, v48.lookVector);
            v16 = CFrame.new(workspace.CurrentCamera.CFrame.p, l_l_LocalPlayer_0_Mouse_0.Hit.p);
            if tostring(v51.X) == v20 or tostring(v51.Y) == v20 or tostring(v51.Z) == v20 then
                return;
            end;
        end;
        local l_Velocity_0 = v12.Velocity;
        local v53 = l_Velocity_0 * Vector3.new(1, 0, 1, 0);
        local l_lookVector_0 = v16.lookVector;
        local l_Unit_0 = (l_lookVector_0 * Vector3.new(1, 0, 1, 0)).Unit;
        v15.CFrame = v16 * CFrame.Angles(0, 0, v12.RotVelocity.y / 3 * (1 - math.abs(l_lookVector_0.y) ^ 2)) * CFrame.Angles(-1.5707963267948966, 0, 0);
        local v56 = -l_lookVector_0.y;
        local l_y_0 = l_lookVector_0.y;
        local _ = math.max(0, l_Velocity_0.Magnitude);
        local v59 = v37(l_LocalPlayer_0.Character) * workspace.Gravity;
        local _ = (l_Velocity_0.Magnitude / 10) ^ 2 * v59;
        local v61 = (l_Velocity_0.y / 15) ^ 2 * v59;
        local v62 = (v53.Magnitude / 35) ^ 2 * v59;
        local v63 = 0;
        if l_lookVector_0.y < 0 then
            v63 = (-l_lookVector_0.y) ^ 2;
        end;
        local v64 = Vector3.new(0, v59 * (1 - v63 + 0.3 * l_y_0), 0) + l_Unit_0 * (v59 * math.max(0, 0.5 * v56 + 0.6)) - v53.Unit * v62 - Vector3.new(0, l_Velocity_0.y, 0).Unit * v61;
        if tostring(v64.X) == v20 or tostring(v64.Y) == v20 or tostring(v64.Z) == v20 then
            return;
        else
            v14.Force = v64;
        end;
    end;
end;
l_Parent_0.Equipped:Connect(function() --[[ Line: 168 ]]
    -- upvalues: v13 (ref), l_LocalPlayer_0 (copy), v12 (ref), v22 (ref), l_Parent_0 (copy), l_UserInputService_0 (copy), l_ContextActionService_0 (copy), v17 (ref), v10 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v18 (ref), v36 (copy), l_RunService_0 (copy), v65 (copy), v11 (ref), v19 (ref)
    v13 = l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChildOfClass("Humanoid");
    v12 = l_LocalPlayer_0.Character and (l_LocalPlayer_0.Character:FindFirstChild("Torso") or l_LocalPlayer_0.Character:FindFirstChild("UpperTorso"));
    if not v13 or v13.Health == 0 or not v12 then
        return;
    else
        if v13 and v13.RigType == Enum.HumanoidRigType.R15 then
            v22 = {
                Fly = {
                    Animation = l_Parent_0:WaitForChild("Animations"):WaitForChild("R15"):WaitForChild("Fly"), 
                    FadeTime = 0.3, 
                    Weight = nil, 
                    Speed = nil
                }
            };
        else
            v22 = {
                Fly = {
                    Animation = l_Parent_0:WaitForChild("Animations"):WaitForChild("R6"):WaitForChild("Fly"), 
                    FadeTime = 0.3, 
                    Weight = nil, 
                    Speed = nil
                }
            };
        end;
        if l_UserInputService_0.TouchEnabled then
            l_ContextActionService_0:BindAction("Glider_DropBomb", function(_, v67, _) --[[ Line: 185 ]]
                -- upvalues: v17 (ref)
                if not v17 or v67 == Enum.UserInputState.Begin then

                end;
            end, true);
            l_ContextActionService_0:SetTitle("Glider_DropBomb", "Drop Bomb");
        end;
        v10 = l_l_LocalPlayer_0_Mouse_0.Button1Down:Connect(function() --[[ Line: 194 ]]
            -- upvalues: v18 (ref), v17 (ref), v36 (ref), l_RunService_0 (ref), v65 (ref)
            v18 = true;
            if not v17 then
                v36();
                l_RunService_0:BindToRenderStep("Glider_Controls", Enum.RenderPriority.Input.Value, v65);
            end;
        end);
        v11 = l_l_LocalPlayer_0_Mouse_0.Button1Up:Connect(function() --[[ Line: 202 ]]
            -- upvalues: v18 (ref)
            v18 = false;
        end);
        v19 = true;
        return;
    end;
end);
l_Parent_0.Unequipped:Connect(function() --[[ Line: 209 ]]
    -- upvalues: v19 (ref), l_RunService_0 (copy), l_ContextActionService_0 (copy), v31 (copy), v10 (ref), v11 (ref)
    if not v19 then
        return;
    else
        v19 = false;
        l_RunService_0:UnbindFromRenderStep("Glider_Controls");
        l_ContextActionService_0:UnbindAction("Glider_DropBomb");
        l_ContextActionService_0:UnbindAction("Glider_Unequip");
        v31();
        if v10 then
            v10:Disconnect();
        end;
        if v11 then
            v11:Disconnect();
        end;
        v11 = nil;
        v10 = nil;
        return;
    end;
end);
l_Handle_0.Touched:Connect(function(v69) --[[ Line: 229 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v17 (ref), v19 (ref), l_RunService_0 (copy), v31 (copy)
    if not v69:IsDescendantOf(l_LocalPlayer_0.Character) and v17 and v19 then
        l_RunService_0:UnbindFromRenderStep("Glider_Controls");
        v31();
    end;
end);