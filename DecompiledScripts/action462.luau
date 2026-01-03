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
return function(v0, v1, _, v3, _, v5, v6) --[[ Line: 15 ]]
    if runService:IsClient() then
        if not v5 then
            v0:Destroy();
            return;
        else
            v6.dice.GameFrame.Visible = false;
            local l_PrimaryPart_0 = v0.PrimaryPart;
            l_PrimaryPart_0.Attachment.Aura.Enabled = false;
            l_PrimaryPart_0.Attachment.FX.Enabled = false;
            local l_Handle_0 = v0:FindFirstChild("Handle");
            local l_Token_0 = v0:FindFirstChild("Token");
            local v10 = v3.Humanoid.RigType == Enum.HumanoidRigType.R15 and partystuff.animations.R15.Celebrate or partystuff.animations.R6.Celebrate;
            local v11 = v3.Humanoid.Animator:LoadAnimation(v10);
            task.wait(0.4);
            l_Handle_0.Transparency = 1;
            l_Token_0.Transparency = 1;
            l_PrimaryPart_0.Attachment.Get:Emit(1);
            v11:Play();
            v11.TimePosition = 0.1;
            task.delay(0.85, function() --[[ Line: 39 ]]
                -- upvalues: v11 (copy)
                v11:Stop(0.3);
            end);
            game.ReplicatedStorage.partystuff.Bridge:Fire("Tokens", {
                amount = 20, 
                plrAmount = v5, 
                plr = v1, 
                position = v3.HumanoidRootPart.Position
            });
            task.delay(5, function() --[[ Line: 45 ]]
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