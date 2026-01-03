http = game:GetService("HttpService");
qid = "2bil";
return {
    Server = function(_, v1, v2) --[[ Line: 5 ]] --[[ Name: Server ]]
        local l_Parent_0 = v1.Parent.Parent;
        local v4 = http:JSONDecode(v2.Value);
        local v5 = http:JSONDecode(v4[qid][3]);
        if not v5[l_Parent_0.Name] then
            local v6 = v4[qid];
            v6[2] = v6[2] + 1;
            v5[l_Parent_0.Name] = true;
            v4[qid][3] = http:JSONEncode(v5);
            v2.Value = http:JSONEncode(v4);
        end;
    end, 
    Client = function(_, v8, _) --[[ Line: 16 ]] --[[ Name: Client ]]
        local l_Parent_1 = v8.Parent.Parent;
        local v11 = game.ReplicatedStorage.questStuff.QuestList[qid].stuff.balloon:Clone();
        local l_bloon_0 = v11.bloon;
        local l_Part_0 = v11.Part;
        local l_Ballast_0 = l_Parent_1:WaitForChild("Ballast");
        local l_RopeConstraint_0 = l_Ballast_0:WaitForChild("RopeConstraint");
        l_bloon_0.CFrame = l_Ballast_0.CFrame * CFrame.Angles((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5) + Vector3.new(0, 10, 0, 0);
        l_RopeConstraint_0.Attachment1 = l_bloon_0.Bot;
        l_RopeConstraint_0.Visible = true;
        l_bloon_0.AlignPosition.Attachment1 = l_Ballast_0.TargetA;
        l_bloon_0.AlignOrientation.Attachment1 = l_Ballast_0.TargetA;
        l_bloon_0.Transparency = 0;
        l_bloon_0.CanCollide = true;
        l_bloon_0.Anchored = false;
        l_Part_0.face1.Transparency = 0.75;
        l_Part_0.face2.Transparency = 0.75;
        v11.Parent = l_Parent_1;
        l_Ballast_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
        local l_ffx_0 = l_Ballast_0:FindFirstChild("ffx");
        if l_ffx_0 then
            l_ffx_0:Destroy();
        end;
        l_bloon_0.Attachment.PE:Emit(10);
        l_bloon_0.Attachment.ParticleEmitter:Emit(40);
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = "rbxassetid://14196960646";
        l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
        l_Sound_0.Volume = 1;
        l_Sound_0.Playing = true;
        l_Sound_0.Parent = l_Parent_1.PrimaryPart;
        local l_Sound_1 = Instance.new("Sound");
        l_Sound_1.SoundId = "rbxassetid://14196960454";
        l_Sound_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
        l_Sound_1.Playing = true;
        l_Sound_1.Parent = l_Parent_1.PrimaryPart;
    end
};