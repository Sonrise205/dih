runService = game:GetService("RunService");
ts = game:GetService("TweenService");
debris = game:GetService("Debris");
floor = math.floor;
random = math.random;
min = math.min;
ceil = math.ceil;
step = runService.RenderStepped;
config = workspace.PartyConfig;
camerascriptable = config.camerascriptable;
partystuff = game.ReplicatedStorage.partystuff;
util = require(game.ReplicatedStorage.partystuff.Util);
return function(v0, v1, v2, v3, v4, v5, v6) --[[ Line: 17 ]]
    if runService:IsClient() then
        if not v5 then
            v0:Destroy();
            return;
        else
            local l_HitAnim_0 = script.HitAnim;
            local v8 = v3.Humanoid.Animator:LoadAnimation(l_HitAnim_0);
            v0.PrimaryPart.Attachment.Aura.Enabled = false;
            local l_Beartrap_0 = v0:FindFirstChild("Beartrap");
            local v10 = {};
            local v11 = {};
            for _, v13 in next, l_Beartrap_0:GetChildren() do
                if v13:IsA("BasePart") then
                    v10[v13] = v13.Size / 20;
                    local l_Motor6D_0 = v13:FindFirstChildOfClass("Motor6D");
                    if l_Motor6D_0 then
                        v11[v13] = {
                            l_Motor6D_0, 
                            l_Motor6D_0.C0 - l_Motor6D_0.C0.Position, 
                            l_Motor6D_0.C1 - l_Motor6D_0.C1.Position
                        };
                    end;
                end;
            end;
            local l_Animator_0 = l_Beartrap_0.AnimationController.Animator;
            local l_trigger_0 = l_Animator_0.trigger;
            local l_Attachment_0 = l_Beartrap_0.Base.Attachment;
            local v18 = l_Animator_0:LoadAnimation(l_trigger_0);
            v18:Play(0);
            v18:AdjustSpeed(0.001);
            task.wait(0.1);
            l_Beartrap_0.Base.trigger.Pitch = 1 + (random() - 0.5) * 0.1;
            l_Beartrap_0.Base.trigger:Play();
            if not v2 then
                v8:Play(0.05, nil, 2);
            end;
            task.wait(0.1);
            v18:AdjustSpeed(1);
            task.wait(0.05);
            if not v2 then
                local l_Sad_0 = v4[v1].Sad;
                l_Sad_0:Play(nil, nil, 1.5);
                l_Sad_0.TimePosition = 3.9;
                local l_l_Sad_0_0 = l_Sad_0 --[[ copy: 18 -> 23 ]];
                delay(0.7, function() --[[ Line: 59 ]]
                    -- upvalues: v8 (copy), l_l_Sad_0_0 (copy)
                    v8:Stop();
                    l_l_Sad_0_0:Stop(0.5);
                end);
            else
                task.wait(0.15);
            end;
            l_Attachment_0.Boom:Emit(1);
            l_Attachment_0.Charge1:Emit(5);
            l_Attachment_0.ParticleEmitter:Emit(10);
            if not v2 then
                game.ReplicatedStorage.partystuff.Bridge:Fire("Tokens", {
                    amount = -5, 
                    plrAmount = v5, 
                    plr = v1, 
                    position = v3.HumanoidRootPart.Position
                });
                coroutine.wrap(function() --[[ Line: 71 ]]
                    -- upvalues: v6 (copy)
                    local l_dice_0 = v6.dice;
                    local v22 = 0;
                    local v23 = 0;
                    local v24 = tonumber(l_dice_0.Count.Frame.Core.Label.Text);
                    if v24 then
                        local l_v24_0 = v24;
                        local v26 = v24 / 20;
                        while v22 < 1 do
                            v22 = min(1, v22 + v23 / v26);
                            local v27 = floor(v24 - v24 * v22);
                            if v27 ~= l_v24_0 then
                                l_dice_0.Count.Frame.Core.Label.Text = v27;
                                l_dice_0.GameFrame["3D"].ImageLabel.Image = v6.numIds[v27] or "";
                                local l_Sound_0 = Instance.new("Sound");
                                l_Sound_0.Volume = 0.2;
                                l_Sound_0.Name = "tick";
                                l_Sound_0.SoundId = "rbxassetid://7235771795";
                                l_Sound_0.Parent = workspace.PartyMap;
                                l_Sound_0.Pitch = 1 + (random() - 0.5) * 0.05;
                                l_Sound_0:Play();
                                debris:AddItem(l_Sound_0, 2);
                                if l_dice_0.Count.Frame.Core.Label.Text == "0" then
                                    l_dice_0.Count.Frame.Core.Label.Text = "";
                                end;
                                l_v24_0 = v27;
                            end;
                            v23 = step:Wait();
                        end;
                    end;
                end)();
            else
                local v29 = partystuff.assets.shieldDispel:Clone();
                v29.Pitch = 1 + (random() - 0.5) * 0.2;
                v29.Parent = v3.HumanoidRootPart;
                v29:Play();
                debris:AddItem(v29, 5);
                local l_aura_0 = v3.HumanoidRootPart.aura;
                local l_floor_0 = v3.HumanoidRootPart.floor;
                l_aura_0.Take:Emit(20);
                l_floor_0.Boom:Emit(1);
                l_aura_0.ParticleEmitter:Destroy();
                l_floor_0.ParticleEmitter:Destroy();
                task.delay(2, function() --[[ Line: 114 ]]
                    -- upvalues: l_aura_0 (copy), l_floor_0 (copy)
                    l_aura_0:Destroy();
                    l_floor_0:Destroy();
                end);
            end;
            task.wait(0.4);
            for v32, v33 in next, v10 do
                ts:Create(v32, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                    Size = v33
                }):Play();
                if v11[v32] then
                    ts:Create(v11[v32][1], TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                        C0 = v11[v32][2], 
                        C1 = v11[v32][3]
                    }):Play();
                end;
            end;
            task.delay(5, function() --[[ Line: 126 ]]
                -- upvalues: v0 (copy)
                v0:Destroy();
            end);
            return;
        end;
    else
        task.wait(3);
        return;
    end;
end;