http = game:GetService("HttpService");
ids = {
    pedestala = 1, 
    pedestalb = 2, 
    pedestalc = 3, 
    pedestald = 4
};
spawnPos = script.Parent:WaitForChild("spawnPos").Position;
qid = "obseruvos";
return {
    Server = function(v0, v1, v2) --[[ Line: 13 ]] --[[ Name: Server ]]
        local l_Parent_0 = v1.Parent.Parent;
        local v4 = http:JSONDecode(v2.Value);
        local v5 = http:JSONDecode(v4[qid][3]);
        if v4[qid][1] == 7 and v4[qid][2] < 5 and v5[ids[l_Parent_0.Name]] and not v5[ids[l_Parent_0.Name]].Completed then
            local v6 = v4[qid];
            v6[2] = v6[2] + 1;
            v5[ids[l_Parent_0.Name]].Completed = true;
            v4[qid][3] = http:JSONEncode(v5);
            v2.Value = http:JSONEncode(v4);
        end;
        if v4[qid][1] == 7 and v4[qid][2] < 5 then
            local v7 = 0;
            for _, v9 in next, ids do
                if v5[v9].Completed then
                    v7 = v7 + 1;
                end;
            end;
            if v7 == 4 then
                task.delay(9, function() --[[ Line: 31 ]]
                    -- upvalues: v0 (copy)
                    game.ServerStorage.SpawnItem:Fire(v0.Name, "Lair Key", "checklist", "small", {
                        position = spawnPos + Vector3.new(math.random(-100, 100) / 1000, 0, math.random(-100, 100) / 1000), 
                        attachment = nil, 
                        requirements = {
                            qid = qid, 
                            step = 7, 
                            max = 5, 
                            iid = 5
                        }, 
                        endpos = spawnPos, 
                        oneatatime = true
                    });
                end);
            end;
        end;
    end, 
    Client = function(_, v11, v12) --[[ Line: 37 ]] --[[ Name: Client ]]
        local l_min_0 = math.min;
        local l_Parent_1 = v11.Parent.Parent;
        local l_PrimaryPart_0 = l_Parent_1.PrimaryPart;
        l_PrimaryPart_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
        local l_Value_0 = l_PrimaryPart_0.model.Value;
        if l_Value_0:IsA("Model") then
            for _, v18 in next, l_Value_0:GetChildren() do
                v18.Transparency = 0;
            end;
        else
            l_Value_0.Transparency = 0;
        end;
        l_PrimaryPart_0.filled.Value = true;
        task.spawn(function() --[[ Line: 52 ]]
            -- upvalues: l_PrimaryPart_0 (copy), l_Parent_1 (copy)
            l_PrimaryPart_0.Attachment.PE:Emit(10);
            l_PrimaryPart_0.Attachment.ParticleEmitter:Emit(40);
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://14196960646";
            l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
            l_Sound_0.Volume = 1;
            l_Sound_0.Playing = true;
            l_Sound_0.Parent = l_Parent_1.PrimaryPart;
        end);
        local v20 = http:JSONDecode(v12.Value);
        local _ = http:JSONDecode(v20[qid][3]);
        if v20[qid][1] == 7 and v20[qid][2] < 5 then
            local v22 = 0;
            for v23, _ in next, ids do
                if l_Parent_1.Parent[v23].PrimaryPart.filled.Value then
                    v22 = v22 + 1;
                end;
            end;
            if v22 == 4 then
                local l_Attachment_0 = l_Parent_1.Parent.spawnPos.Attachment;
                for v26, _ in next, ids do
                    l_Parent_1.Parent[v26].PrimaryPart.Attachment.Rays.Enabled = true;
                end;
                task.wait(3);
                l_Attachment_0.Rays.Enabled = true;
                l_Attachment_0.Fire.Enabled = true;
                for v28, _ in next, ids do
                    l_Parent_1.Parent[v28].PrimaryPart.Attachment.Beam.Enabled = true;
                end;
                l_Attachment_0.hum:Play();
                l_Attachment_0.laser.PlaybackSpeed = 15;
                local v30 = 0;
                local v31 = 0;
                while v30 < 1 do
                    v30 = l_min_0(1, v30 + v31 / 3);
                    l_Attachment_0.Fire.Rate = v30 * 200;
                    l_Attachment_0.laser.PlaybackSpeed = v30 * 5 + 15;
                    for v32, _ in next, ids do
                        local l_Value_1 = l_Parent_1.Parent[v32].PrimaryPart.model.Value;
                        if l_Value_1:IsA("Model") then
                            for _, v36 in next, l_Value_1:GetChildren() do
                                v36.Transparency = v32;
                            end;
                        else
                            l_Value_1.Transparency = v32;
                        end;
                    end;
                    v31 = task.wait(0);
                end;
                for v37, _ in next, ids do
                    local v39 = l_Parent_1.Parent[v37];
                    local l_Attachment_1 = v39.PrimaryPart.Attachment;
                    l_Attachment_1.Beam.Enabled = false;
                    l_Attachment_1.Rays.Enabled = false;
                    local l_Value_2 = v39.PrimaryPart.model.Value;
                    if l_Value_2:IsA("Model") then
                        for _, v43 in next, l_Value_2:GetChildren() do
                            v43.Transparency = 1;
                        end;
                    else
                        l_Value_2.Transparency = 1;
                    end;
                end;
                task.wait(3);
                l_Attachment_0.laser:Stop();
                l_Attachment_0.hum:Stop();
                l_Attachment_0.Rays.Enabled = false;
                l_Attachment_0.Fire.Enabled = false;
            end;
        end;
    end
};