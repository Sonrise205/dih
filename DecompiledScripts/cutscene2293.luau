runService = game:GetService("RunService");
replicatedStorage = game:GetService("ReplicatedStorage");
textChatService = game:GetService("TextChatService");
debris = game:GetService("Debris");
tweenService = game:GetService("TweenService");
player = game.Players.LocalPlayer;
camera = workspace.CurrentCamera;
storageQuestStuff = replicatedStorage.questStuff;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
questStuff = script.Parent;
mmin = math.min;
easing = require(replicatedStorage:WaitForChild("Easing"));
lcm = require(replicatedStorage:WaitForChild("LoadCharacterModule"));
renderStepped = runService.RenderStepped;
tweenCam = function(v0, v1, v2, v3) --[[ Line: 20 ]] --[[ Name: tweenCam ]]
    local v4 = easing[v3] or easing.inOutSine;
    local v5 = 0;
    local v6 = 0;
    while v6 < 1 do
        v6 = mmin(1, v6 + v5 / v2);
        camera.CFrame = v0:Lerp(v1, v4(v6, 0, 1, 1));
        v5 = renderStepped:Wait();
    end;
end;
speech = function(v7, v8) --[[ Line: 31 ]] --[[ Name: speech ]]
    textChatService:DisplayBubble(v7:FindFirstChild("Head") and v7.Head or v7, v8);
end;
cache = {};
return {
    preload = function() --[[ Line: 37 ]] --[[ Name: preload ]]
        cache.map = questStuff.cutsceneSet:Clone();
        cache.npcs = {};
        cache.npcs.figure = script.Figure:Clone();
        cache.npcs.epicGuy = cache.map.NPCs["Epic Guy"];
        cache.npcs.azarctic = cache.map.NPCs.Azarctic;
        cache.npcs.mikazombie = cache.map.NPCs.MikaZombie1670;
        cache.npcs.siriologist = cache.map.NPCs.Siriologist;
        cache.npcs.shady = cache.map.NPCs.ShamelessShady;
        cache.npcs.oredude = cache.map.NPCs.oredude;
        cache.npcs.worthy = cache.map.NPCs.worthyshiningkazoo;
        cache.npcs.player = lcm(player, nil);
        cache.map.Parent = workspace.Stuff;
        cache.npcs.epicGuy.HumanoidRootPart.CFrame = script.guyLoc.CFrame;
    end, 
    deload = function() --[[ Line: 52 ]] --[[ Name: deload ]]
        cache.npcs = nil;
        cache.map:Destroy();
    end, 
    sequence = function(_) --[[ Line: 56 ]] --[[ Name: sequence ]]
        local _ = replicatedStorage.SpellFX;
        local l_random_0 = math.random;
        local l_min_0 = math.min;
        local l_player_0 = cache.npcs.player;
        local l_Humanoid_0 = l_player_0.Humanoid;
        l_player_0.Parent = cache.map.NPCs;
        l_Humanoid_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        l_player_0.HumanoidRootPart.CFrame = script.playerLoc.CFrame;
        l_player_0.HumanoidRootPart.Anchored = false;
        pcall(function() --[[ Line: 69 ]]
            -- upvalues: l_player_0 (copy)
            coroutine.wrap(require(game.StarterPlayer.StarterPlayerScripts.partyClient["Animation" .. (l_player_0.Humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "")]))(l_player_0, player.Character.Animate);
        end);
        local l_epicGuy_0 = cache.npcs.epicGuy;
        local v16 = l_epicGuy_0.NPC.Animator:LoadAnimation(script.anims.reach);
        local l_azarctic_0 = cache.npcs.azarctic;
        local l_worthy_0 = cache.npcs.worthy;
        local l_mikazombie_0 = cache.npcs.mikazombie;
        local l_shady_0 = cache.npcs.shady;
        local l_oredude_0 = cache.npcs.oredude;
        local l_siriologist_0 = cache.npcs.siriologist;
        local l_figureLoc_0 = script.figureLoc;
        local l_figure_0 = cache.npcs.figure;
        local l_Animator_0 = l_figure_0.NPC.Animator;
        local l_ChargeR6_0 = l_figure_0.ChargeR6;
        l_figure_0.Parent = cache.map.NPCs;
        local _ = l_Animator_0:LoadAnimation(l_ChargeR6_0);
        local function v33(v28) --[[ Line: 88 ]] --[[ Name: TeleFX ]]
            -- upvalues: l_min_0 (copy), l_random_0 (copy)
            local v29 = replicatedStorage.partystuff.TeleFX:Clone();
            v29.teleportSound.Playing = true;
            v29.CFrame = v28;
            v29.Parent = workspace.Stuff;
            v29.TFX.RunActive3.Enabled = true;
            v29.TFX.RunActive1.Enabled = true;
            task.delay(0, function() --[[ Line: 95 ]]
                -- upvalues: v29 (copy)
                if player.inround.Value or player.viewinground.Value then
                    v29.teleportSound:Play();
                end;
            end);
            local v30 = 0;
            local _ = 0.016666666666666666;
            local v32 = 1;
            while v30 < 1 do
                v30 = l_min_0(1, v30 + v32 * 0.008333333333333333);
                v29.TFX.RunActive3.Rate = v30 * 50;
                v29.TFX.RunActive1.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(0.1, 1 - v30, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                if v30 >= 0.333 then
                    v29.RingFX.RunActive2.Enabled = true;
                end;
                v32 = renderStepped:Wait() / 0.016666666666666666;
            end;
            v29.RingFX.RunActive2.Enabled = false;
            v29.TFX.RunActive3.Enabled = false;
            v29.TFX.RunActive1.Enabled = false;
            v29.TFX.RunActive2:Emit(1);
            v29.TFX.Flare:Emit(1);
            v29.TFX.Boom:Emit(l_random_0(24, 36));
        end;
        script.music1:Play();
        local l_Animation_0 = Instance.new("Animation");
        l_Animation_0.AnimationId = "rbxassetid://7611702707";
        for _, v36 in ipairs({
            l_epicGuy_0, 
            l_azarctic_0, 
            l_worthy_0, 
            l_mikazombie_0, 
            l_shady_0, 
            l_oredude_0, 
            l_siriologist_0, 
            l_figure_0
        }) do
            v36:FindFirstChildOfClass("Humanoid"):WaitForChild("Animator"):LoadAnimation(l_Animation_0):Play();
            local l_Neck_0 = v36.Torso.Neck;
            local v38 = l_Neck_0.C0 * CFrame.Angles(0, 0, l_Neck_0:GetAttribute("NeckAngle") or 0);
            tweenService:Create(v36.Torso.Neck, TweenInfo.new(0.4), {
                C0 = v38
            }):Play();
        end;
        camera.CFrame = script.camPart2.CFrame;
        task.wait(0.5);
        speech(l_epicGuy_0, "Well, now that the unpleasantness is over. Let's celebrate!");
        task.wait(5);
        camera.CFrame = script.camPart4.CFrame;
        task.delay(0.1, function() --[[ Line: 143 ]]
            -- upvalues: l_azarctic_0 (copy), l_oredude_0 (copy), l_worthy_0 (copy), l_siriologist_0 (copy), l_shady_0 (copy), l_mikazombie_0 (copy)
            speech(l_azarctic_0, "Hooray, I'm still hungry!");
            speech(l_oredude_0, "After that just happened?!");
            task.wait(0.1);
            speech(l_worthy_0, "Seriously?!");
            speech(l_siriologist_0, "We just gonna move on?!");
            task.wait(0.1);
            speech(l_shady_0, "Why am I even here?");
            speech(l_mikazombie_0, "I don't feel safe anymore!");
        end);
        task.wait(5);
        camera.CFrame = script.camPart2.CFrame;
        task.wait(0.5);
        speech(l_epicGuy_0, "Don't worry, that Mysterious Figure won't bother us anymore...");
        task.wait(5);
        camera.CFrame = script.camPart1.CFrame;
        tweenService:Create(script.music1, TweenInfo.new(2), {
            Volume = 0
        }):Play();
        v33(l_figureLoc_0.CFrame - Vector3.new(0, 2.5, 0, 0));
        l_figure_0.HumanoidRootPart.CFrame = l_figureLoc_0.CFrame;
        task.wait(2);
        script.music2:Play();
        task.wait(1);
        speech(l_figure_0, "Well, looks like you foiled my evil plans...");
        task.wait(3);
        local _ = l_epicGuy_0.HumanoidRootPart.CFrame;
        task.spawn(function() --[[ Line: 176 ]]
            -- upvalues: l_epicGuy_0 (copy)
            local v40 = CFrame.new(l_epicGuy_0.HumanoidRootPart.Position, script.figureLoc.Position);
            for _ = 1, 30 do
                l_epicGuy_0.HumanoidRootPart.CFrame = l_epicGuy_0.HumanoidRootPart.CFrame:Lerp(v40, 0.1);
                renderStepped:Wait();
            end;
        end);
        camera.CFrame = script.camPart2.CFrame;
        task.wait(0.5);
        speech(l_epicGuy_0, "AHA! Time to unmask you, assailant!");
        task.wait(3);
        tweenService:Create(script.music2, TweenInfo.new(2), {
            Volume = 0
        }):Play();
        l_epicGuy_0.HumanoidRootPart.Anchored = false;
        l_epicGuy_0.NPC:ChangeState(Enum.HumanoidStateType.Running);
        l_epicGuy_0.NPC:MoveTo(script.guyLoc2.Position);
        camera.CFrame = script.camPart1.CFrame;
        l_epicGuy_0.NPC.MoveToFinished:Wait();
        v16:Play();
        task.wait(0.3);
        tweenCam(script.camPart1.CFrame, script.camPart5.CFrame, 4, "linear");
        speech(l_azarctic_0, "WHAT?!");
        speech(l_oredude_0.bubblePart, "I KNEW IT!");
        task.wait(0.1);
        speech(l_worthy_0.bubblePart, "NO WAY!");
        task.wait(0.1);
        speech(l_siriologist_0, "UNBELIEVABLE!");
        speech(l_shady_0.bubblePart, "WHO IS THAT?");
        task.wait(0.1);
        speech(l_mikazombie_0.bubblePart, "OF COURSE IT WAS HIM!!");
        task.wait(3);
        script.music1:Stop();
        script.music2:Stop();
        return true;
    end
};