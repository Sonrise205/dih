http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
return {
    Server = function(_, _, _) --[[ Line: 5 ]] --[[ Name: Server ]]

    end, 
    Client = function(_, v4, _) --[[ Line: 8 ]] --[[ Name: Client ]]
        v4.Enabled = false;
        local l_Parent_0 = v4.Parent.Parent;
        coroutine.wrap(function() --[[ Line: 11 ]]
            -- upvalues: l_Parent_0 (copy)
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://7091681359";
            l_Sound_0.Volume = 1.5;
            l_Sound_0.Parent = l_Parent_0.button;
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
        l_Sound_1.Parent = l_Parent_0.door;
        l_Sound_1:Play();
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.2
        }):Play();
        tweenservice:Create(l_Parent_0.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_0.door.CFrame * CFrame.new(0, 0, 0.3)
        }):Play();
        task.wait(0.7);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(1);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.3
        }):Play();
        tweenservice:Create(l_Parent_0.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_0.door.CFrame * CFrame.new(7.2, 0, 0)
        }):Play();
        task.wait(5);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(5);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.3
        }):Play();
        tweenservice:Create(l_Parent_0.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_0.door.CFrame * CFrame.new(-7.2, 0, 0)
        }):Play();
        task.wait(5);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(1);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.2
        }):Play();
        tweenservice:Create(l_Parent_0.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
            CFrame = l_Parent_0.door.CFrame * CFrame.new(0, 0, -0.3)
        }):Play();
        task.wait(0.7);
        tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        task.wait(0.2);
        l_Sound_1:Stop();
        l_Sound_1:Destroy();
        v4.Enabled = true;
    end
};