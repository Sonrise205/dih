runService = game:GetService("RunService");
ts = game:GetService("TweenService");
debris = game:GetService("Debris");
min = math.min;
ceil = math.ceil;
step = runService.RenderStepped;
config = workspace.PartyConfig;
camerascriptable = config.camerascriptable;
partystuff = game.ReplicatedStorage.partystuff;
util = require(game.ReplicatedStorage.partystuff.Util);
return function(v0, v1, v2, v3, _, v5, _) --[[ Line: 15 ]]
    if runService:IsClient() then
        if not v5 then
            v0:Destroy();
            return;
        else
            v0.PrimaryPart.Attachment.Aura.Enabled = false;
            local l_Dynamite_0 = v0:FindFirstChild("Dynamite");
            local v8 = v3.Humanoid.RigType == Enum.HumanoidRigType.R15 and script.HitAnim or script.HitAnimR6;
            local v9 = v3.Humanoid.Animator:LoadAnimation(v8);
            local l_Boom_0 = l_Dynamite_0.Boom;
            local l_Attachment_0 = l_Dynamite_0.Attachment;
            task.wait(0.4);
            l_Attachment_0.Flame.Enabled = false;
            l_Attachment_0.Sparks.Enabled = false;
            l_Boom_0.Fire:Emit(35);
            l_Boom_0.Boom:Emit(2);
            l_Boom_0.Smoke:Emit(9);
            l_Boom_0.fx:Emit(18);
            l_Dynamite_0.Transparency = 1;
            l_Dynamite_0.Expld.Pitch = 1 + (math.random() - 0.5) * 0.2;
            l_Dynamite_0.Expld:Play();
            if not v2 then
                v9:Play();
                v9.TimePosition = 0.1;
                task.delay(0.85, function() --[[ Line: 42 ]]
                    -- upvalues: v9 (copy)
                    v9:Stop(0.3);
                end);
                game.ReplicatedStorage.partystuff.Bridge:Fire("Tokens", {
                    amount = -20, 
                    plrAmount = v5, 
                    plr = v1, 
                    position = v3.HumanoidRootPart.Position
                });
            else
                local v12 = partystuff.assets.shieldDispel:Clone();
                v12.Pitch = 1 + (math.random() - 0.5) * 0.2;
                v12.Parent = v3.HumanoidRootPart;
                v12:Play();
                debris:AddItem(v12, 5);
                local l_aura_0 = v3.HumanoidRootPart.aura;
                local l_floor_0 = v3.HumanoidRootPart.floor;
                l_aura_0.Take:Emit(20);
                l_floor_0.Boom:Emit(1);
                l_aura_0.ParticleEmitter:Destroy();
                l_floor_0.ParticleEmitter:Destroy();
                task.delay(2, function() --[[ Line: 58 ]]
                    -- upvalues: l_aura_0 (copy), l_floor_0 (copy)
                    l_aura_0:Destroy();
                    l_floor_0:Destroy();
                end);
            end;
            task.delay(5, function() --[[ Line: 63 ]]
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