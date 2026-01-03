http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
qid = "obseruvos";
return {
    Server = function(_, v1, v2) --[[ Line: 6 ]] --[[ Name: Server ]]
        local _ = v1.Parent.Parent;
        local v4 = http:JSONDecode(v2.Value);
        if v4[qid][1] == 8 and v4[qid][2] == 0 then
            local v5 = v4[qid];
            v5[2] = v5[2] + 1;
            v2.Value = http:JSONEncode(v4);
        end;
    end, 
    Client = function(_, v7, _) --[[ Line: 14 ]] --[[ Name: Client ]]
        v7.Enabled = false;
        workspace.Lobby.QuestStuff.NPCs["Odd Old Man"].PrimaryPart.CFrame = workspace.Lobby.QuestStuff.Sets.OOMLoc.CFrame;
        local l_Parent_1 = v7.Parent.Parent;
        coroutine.wrap(function() --[[ Line: 19 ]]
            -- upvalues: l_Parent_1 (copy)
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://7091681359";
            l_Sound_0.Volume = 1.5;
            l_Sound_0.Parent = l_Parent_1.button;
            l_Sound_0:Play();
            task.wait(5);
            l_Sound_0:Destroy();
        end)();
        task.wait(0.15);
        local l_Sound_1 = Instance.new("Sound");
        l_Sound_1.SoundId = "rbxassetid://7094487131";
        l_Sound_1.Volume = 0;
        l_Sound_1.RollOffMaxDistance = 50;
        l_Sound_1.RollOffMode = Enum.RollOffMode.Linear;
        l_Sound_1.Looped = true;
        l_Sound_1.Parent = l_Parent_1.door;
        l_Sound_1:Play();
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.2
        }):Play();
        tweenservice:Create(l_Parent_1.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_1.door.CFrame * CFrame.new(0, -0.3, 0)
        }):Play();
        task.wait(0.7);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(1);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.3
        }):Play();
        tweenservice:Create(l_Parent_1.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_1.door.CFrame * CFrame.new(0, 0, -9)
        }):Play();
        task.wait(5);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(5);
        l_Sound_1:Stop();
        l_Sound_1:Destroy();
    end
};