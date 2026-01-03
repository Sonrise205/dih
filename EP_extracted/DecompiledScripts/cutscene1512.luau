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
    textChatService:DisplayBubble(v7.Head, v8);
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
    end, 
    deload = function() --[[ Line: 51 ]] --[[ Name: deload ]]
        cache.npcs = nil;
        cache.map:Destroy();
    end, 
    sequence = function(_) --[[ Line: 55 ]] --[[ Name: sequence ]]
        local l_SpellFX_0 = replicatedStorage.SpellFX;
        local l_random_0 = math.random;
        local l_min_0 = math.min;
        local l_player_0 = cache.npcs.player;
        local l_Humanoid_0 = l_player_0.Humanoid;
        l_player_0.Parent = cache.map.NPCs;
        l_Humanoid_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        l_player_0.HumanoidRootPart.CFrame = script.playerLoc.CFrame;
        l_player_0.HumanoidRootPart.Anchored = false;
        pcall(function() --[[ Line: 68 ]]
            -- upvalues: l_player_0 (copy)
            coroutine.wrap(require(game.StarterPlayer.StarterPlayerScripts.partyClient["Animation" .. (l_player_0.Humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "")]))(l_player_0, player.Character.Animate);
        end);
        local l_epicGuy_0 = cache.npcs.epicGuy;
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
        local v26 = l_Animator_0:LoadAnimation(l_ChargeR6_0);
        local l_Objects_0 = cache.map:WaitForChild("Objects");
        local v28 = {
            l_Objects_0:WaitForChild("crystal1"), 
            l_Objects_0:WaitForChild("crystal2"), 
            l_Objects_0:WaitForChild("crystal3"), 
            l_Objects_0:WaitForChild("crystal4"), 
            l_Objects_0:WaitForChild("crystal5"), 
            l_Objects_0:WaitForChild("crystal6")
        };
        local function v34(v29) --[[ Line: 96 ]] --[[ Name: TeleFX ]]
            -- upvalues: l_min_0 (copy), l_random_0 (copy)
            local v30 = replicatedStorage.partystuff.TeleFX:Clone();
            v30.teleportSound.Playing = true;
            v30.CFrame = v29;
            v30.Parent = workspace.Stuff;
            v30.TFX.RunActive3.Enabled = true;
            v30.TFX.RunActive1.Enabled = true;
            task.delay(0, function() --[[ Line: 103 ]]
                -- upvalues: v30 (copy)
                if player.inround.Value or player.viewinground.Value then
                    v30.teleportSound:Play();
                end;
            end);
            local v31 = 0;
            local _ = 0.016666666666666666;
            local v33 = 1;
            while v31 < 1 do
                v31 = l_min_0(1, v31 + v33 * 0.008333333333333333);
                v30.TFX.RunActive3.Rate = v31 * 50;
                v30.TFX.RunActive1.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(0.1, 1 - v31, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                if v31 >= 0.333 then
                    v30.RingFX.RunActive2.Enabled = true;
                end;
                v33 = renderStepped:Wait() / 0.016666666666666666;
            end;
            v30.RingFX.RunActive2.Enabled = false;
            v30.TFX.RunActive3.Enabled = false;
            v30.TFX.RunActive1.Enabled = false;
            v30.TFX.RunActive2:Emit(1);
            v30.TFX.Flare:Emit(1);
            v30.TFX.Boom:Emit(l_random_0(24, 36));
        end;
        local l_AFX_0 = l_figure_0.Staff["Cube.006"].AFX;
        local _ = l_figure_0.ChargeR6;
        local function v67(v37) --[[ Line: 132 ]] --[[ Name: Spell ]]
            -- upvalues: v26 (copy), l_AFX_0 (copy), l_SpellFX_0 (copy), l_min_0 (copy), v28 (copy), l_azarctic_0 (copy), l_worthy_0 (copy), l_mikazombie_0 (copy), l_shady_0 (copy), l_oredude_0 (copy), l_siriologist_0 (copy)
            v26:Play(0.3);
            l_AFX_0.Charge2.Enabled = true;
            l_AFX_0.Charge3.Enabled = true;
            local v38 = l_SpellFX_0:Clone();
            local l_Ball_0 = v38.Ball;
            local l_AFX_1 = l_Ball_0.AFX;
            local l_ParticleBox_0 = v38.ParticleBox;
            local v42 = {
                l_Ball_0, 
                l_ParticleBox_0
            };
            local l_Emitter_0 = l_ParticleBox_0.Emitter;
            l_Emitter_0.Enabled = true;
            l_AFX_1.Charge1.Enabled = true;
            l_AFX_1.Charge2.Enabled = true;
            l_AFX_1.Charge3.Enabled = true;
            l_Ball_0.Beam1.Enabled = true;
            l_Ball_0.Beam2.Enabled = true;
            l_Ball_0.Beam1.Attachment0 = l_AFX_0;
            l_Ball_0.Beam2.Attachment0 = l_AFX_0;
            for _, v45 in next, v42 do
                v45.CFrame = CFrame.new(l_AFX_0.WorldPosition);
            end;
            v38.Parent = workspace.Stuff;
            debris:AddItem(v38, 30);
            l_Ball_0.cast.Volume = 0.5;
            l_Ball_0.cast:Play();
            l_Ball_0.charge.PlaybackSpeed = 1.015;
            l_Ball_0.charge:Play();
            local l_CFrame_0 = l_Ball_0.CFrame;
            local v47 = l_CFrame_0:ToObjectSpace((CFrame.new(v37)));
            local _ = l_Ball_0.Color;
            local _ = CFrame.new();
            local v50 = 0;
            local v51 = 0;
            while v50 < 1 do
                v50 = l_min_0(1, v50 + v51 / 5);
                local v52 = easing.outSine(v50, 0, 1, 1);
                local _ = easing.inOutSine(v50, 0, 1, 1);
                local v54 = l_CFrame_0:Lerp(l_CFrame_0 * v47, v52) * CFrame.Angles(0, v50 * 4 * 3.141592653589793, 0) * CFrame.new(12 * (1 - easing.inSine(v50, 0, 1, 1) * 0.333), 0, 0);
                l_Ball_0.Size = Vector3.new(6, 6, 6, 0) * v52;
                local v55 = 0;
                if v50 > 0 and v50 <= 0.3 then
                    v55 = l_min_0(1, (v50 - 0) / 0.3);
                    v55 = easing.inOutSine(v55, 0, 1, 1);
                elseif v50 > 0.3 and v50 < 0.7 then
                    v55 = 1;
                elseif v50 >= 0.7 then
                    v55 = 1 - (v50 - 0.7) / 0.3;
                    v55 = easing.inOutSine(v55, 0, 1, 1);
                end;
                l_Ball_0.CFrame = l_CFrame_0:Lerp(l_CFrame_0 * v47, v52):Lerp(v54, v55 * 0.75);
                l_ParticleBox_0.CFrame = l_Ball_0.CFrame;
                l_Emitter_0.Rate = v50 * 100;
                l_AFX_1.Charge1.Rate = v50 * 50;
                l_AFX_1.Charge2.Rate = v50 * 50;
                l_AFX_1.Charge2.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, v50 * 9 + 1, 0), 
                    NumberSequenceKeypoint.new(1, 0, 0)
                });
                l_AFX_1.Charge3.Rate = v50 * 50;
                l_AFX_1.Charge3.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, v50 * 4, 0), 
                    NumberSequenceKeypoint.new(0.2, v50 * 6.65, v50 * 1), 
                    NumberSequenceKeypoint.new(1, v50 * 2.5, 0)
                });
                l_Ball_0.Beam1.CurveSize0 = v50 * 30;
                l_Ball_0.Beam1.CurveSize1 = v50 * 0;
                l_Ball_0.Beam2.CurveSize0 = v50 * 30;
                l_Ball_0.Beam2.CurveSize1 = v50 * 0;
                l_Ball_0.Beam1.Width1 = v50 * 8;
                l_Ball_0.Beam2.Width1 = v50 * 9;
                if v50 < 0.3 then
                    local _ = v50;
                    l_Ball_0.Beam1.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1 - v50), 
                        NumberSequenceKeypoint.new(1, 1 - v50)
                    });
                    l_Ball_0.Beam2.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1 - v50), 
                        NumberSequenceKeypoint.new(1, 1 - v50)
                    });
                elseif v50 < 0.7 then
                    l_Ball_0.Beam1.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.7), 
                        NumberSequenceKeypoint.new(1, 0.7)
                    });
                    l_Ball_0.Beam2.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.7), 
                        NumberSequenceKeypoint.new(1, 0.7)
                    });
                elseif v50 >= 0.7 then
                    local _ = v50;
                    l_Ball_0.Beam1.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, v50), 
                        NumberSequenceKeypoint.new(1, v50)
                    });
                    l_Ball_0.Beam2.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, v50), 
                        NumberSequenceKeypoint.new(1, v50)
                    });
                end;
                v51 = renderStepped:Wait();
            end;
            v26:Stop(0.3);
            l_AFX_0.Charge2.Enabled = false;
            l_AFX_0.Charge3.Enabled = false;
            l_Emitter_0.Enabled = false;
            l_AFX_1.Charge1.Enabled = false;
            l_AFX_1.Charge2.Enabled = false;
            coroutine.wrap(function() --[[ Line: 227 ]]
                -- upvalues: l_Ball_0 (copy)
                for v58 = 1, 45 do
                    l_Ball_0.cast.Volume = 0.5 - 0.5 * (v58 / 45);
                    task.wait(0);
                end;
            end)();
            task.wait(0.6);
            tweenService:Create(l_Ball_0, TweenInfo.new(0.333, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Size = Vector3.new()
            }):Play();
            l_AFX_1.Charge3.Enabled = false;
            l_Ball_0.fire:Play();
            task.wait(0.25);
            l_AFX_1.Plode:Emit(5);
            for _, v60 in ipairs(v28) do
                local l_Size_0 = v60.Size;
                v60.Size = Vector3.new();
                v60.Transparency = 0.5;
                tweenService:Create(v60, TweenInfo.new(0.2), {
                    Size = l_Size_0
                }):Play();
                v60.Plode:Emit(10);
            end;
            for _, v63 in ipairs({
                l_azarctic_0, 
                l_worthy_0, 
                l_mikazombie_0, 
                l_shady_0, 
                l_oredude_0, 
                l_siriologist_0
            }) do
                local l_Neck_0 = v63.Torso.Neck;
                l_Neck_0.C0 = l_Neck_0.C0 * CFrame.Angles(0, 0, v63.Torso.Neck:GetAttribute("NeckAngle"));
                for _, v66 in ipairs(v63:GetChildren()) do
                    if v66:IsA("BasePart") then
                        v66.Anchored = true;
                    end;
                end;
            end;
            task.wait(2);
            v38:Destroy();
        end;
        script.music1:Play();
        local v68 = {};
        local l_Animation_0 = Instance.new("Animation");
        l_Animation_0.AnimationId = "rbxassetid://7611702707";
        for _, v71 in ipairs({
            l_epicGuy_0, 
            l_azarctic_0, 
            l_worthy_0, 
            l_mikazombie_0, 
            l_shady_0, 
            l_oredude_0, 
            l_siriologist_0, 
            l_figure_0
        }) do
            v68[v71] = {};
            local l_Animator_1 = v71:FindFirstChildOfClass("Humanoid"):WaitForChild("Animator");
            l_Animator_1:LoadAnimation(l_Animation_0):Play();
            v68[v71].eat = l_Animator_1:LoadAnimation(script.anims.Eat);
            v68[v71].drink = l_Animator_1:LoadAnimation(script.anims.Drink);
        end;
        task.delay(0.25, function() --[[ Line: 299 ]]
            -- upvalues: v68 (copy), l_azarctic_0 (copy), l_oredude_0 (copy), l_worthy_0 (copy), l_mikazombie_0 (copy), l_siriologist_0 (copy), l_shady_0 (copy)
            task.spawn(function() --[[ Line: 301 ]]
                -- upvalues: v68 (ref), l_azarctic_0 (ref)
                for _ = 1, 3 do
                    v68[l_azarctic_0].eat:Play();
                    task.wait(1.5);
                end;
            end);
            speech(l_oredude_0, "This cake is amazing!");
            task.wait(0.5);
            speech(l_worthy_0, "Happy 10th Anniversary!");
            v68[l_mikazombie_0].drink:Play();
            task.wait(0.5);
            v68[l_oredude_0].eat:Play();
            speech(l_siriologist_0, "What a nice party!");
            task.wait(0.5);
            speech(l_shady_0, "Who are all you people?");
            v68[l_oredude_0].eat:Play();
            task.wait(1);
            speech(l_mikazombie_0, "Cheers!");
            v68[l_worthy_0].drink:Play();
        end);
        tweenCam(script.camPart1.CFrame, script.camPart2.CFrame, 7, "linear");
        camera.CFrame = script.camPart3.CFrame;
        speech(l_epicGuy_0, "Welcome, everyone, to the 10th Anniversary party!");
        task.wait(5);
        local _ = l_epicGuy_0.HumanoidRootPart.CFrame;
        local v75 = CFrame.new(l_epicGuy_0.HumanoidRootPart.Position, script.playerLoc.Position);
        for _ = 1, 30 do
            l_epicGuy_0.HumanoidRootPart.CFrame = l_epicGuy_0.HumanoidRootPart.CFrame:Lerp(v75, 0.1);
            renderStepped:Wait();
        end;
        speech(l_epicGuy_0, player.DisplayName .. ", please take a seat.");
        task.wait(2);
        pcall(function() --[[ Line: 340 ]]
            -- upvalues: l_player_0 (copy)
            l_player_0.Humanoid:MoveTo(script.playerLoc2.Position);
            task.spawn(function() --[[ Line: 342 ]]
                -- upvalues: l_player_0 (ref)
                l_player_0.Humanoid.MoveToFinished:Wait();
                for _ = 1, 30 do
                    l_player_0.HumanoidRootPart.CFrame = l_player_0.HumanoidRootPart.CFrame:Lerp(CFrame.new(l_player_0.HumanoidRootPart.Position, (Vector3.new(script.figureLoc.Position.X, l_player_0.HumanoidRootPart.Position.Y, script.figureLoc.Position.Z))), 0.1);
                    renderStepped:Wait();
                end;
            end);
        end);
        task.wait(1);
        camera.CFrame = script.camPart5.CFrame;
        local v78 = CFrame.new(l_epicGuy_0.HumanoidRootPart.Position, script.figureLoc.Position);
        for _ = 1, 30 do
            l_epicGuy_0.HumanoidRootPart.CFrame = l_epicGuy_0.HumanoidRootPart.CFrame:Lerp(v78, 0.1);
            renderStepped:Wait();
        end;
        tweenService:Create(script.music1, TweenInfo.new(2), {
            Volume = 0
        }):Play();
        v34(l_figureLoc_0.CFrame - Vector3.new(0, 2.5, 0, 0));
        l_figure_0.HumanoidRootPart.CFrame = l_figureLoc_0.CFrame;
        for _, v81 in ipairs({
            l_azarctic_0, 
            l_worthy_0, 
            l_mikazombie_0, 
            l_shady_0, 
            l_oredude_0, 
            l_siriologist_0
        }) do
            local l_Neck_1 = v81.Torso.Neck;
            local v83 = l_Neck_1.C0 * CFrame.Angles(0, 0, -l_Neck_1:GetAttribute("NeckAngle"));
            tweenService:Create(v81.Torso.Neck, TweenInfo.new(0.4), {
                C0 = v83
            }):Play();
        end;
        task.wait(1);
        script.music2:Play();
        speech(l_figure_0, "Muahaahahahahahaa!");
        task.wait(2);
        camera.CFrame = script.camPart6.CFrame;
        task.spawn(function() --[[ Line: 377 ]]
            -- upvalues: l_azarctic_0 (copy), l_mikazombie_0 (copy), l_oredude_0 (copy)
            speech(l_azarctic_0, "Who is that?");
            task.wait(0.1);
            speech(l_mikazombie_0, "Did we have another guest?");
            task.wait(0.1);
            speech(l_oredude_0, "Hello?");
        end);
        task.wait(3);
        tweenCam(script.camPart6.CFrame, script.camPart7.CFrame, 0.4, "linear");
        task.spawn(function() --[[ Line: 388 ]]
            -- upvalues: l_siriologist_0 (copy), l_shady_0 (copy), l_worthy_0 (copy)
            speech(l_siriologist_0, "Not again...");
            task.wait(0.1);
            speech(l_shady_0, "What's going on?");
            task.wait(0.1);
            speech(l_worthy_0, "Now it's a party!");
        end);
        task.wait(3);
        camera.CFrame = script.camPart4.CFrame;
        task.wait(0.25);
        speech(l_figure_0, "Perhaps this will teach you all a lesson!");
        task.wait(2);
        coroutine.wrap(tweenCam)(script.camPart4.CFrame, script.camPart8.CFrame, 5, "inOutSine");
        v67(script.spellLoc.Position);
        camera.CFrame = script.camPart5.CFrame;
        v34(l_figureLoc_0.CFrame - Vector3.new(0, 2.5, 0, 0));
        l_figure_0:Destroy();
        tweenService:Create(script.music2, TweenInfo.new(2), {
            Volume = 0
        }):Play();
        task.wait(2);
        script.music1:Stop();
        script.music2:Stop();
        return true;
    end
};