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
        local l_PrimaryPart_0 = l_Parent_1.PrimaryPart;
        l_PrimaryPart_0.afx.smoke.Enabled = false;
        l_PrimaryPart_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
        local l_ffx_0 = l_PrimaryPart_0:FindFirstChild("ffx");
        if l_ffx_0 then
            l_ffx_0:Destroy();
        end;
        l_PrimaryPart_0.afx.PE:Emit(10);
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = "rbxassetid://14196960130";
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