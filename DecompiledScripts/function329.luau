http = game:GetService("HttpService");
rs = game:GetService("RunService");
step = rs.RenderStepped;
easing = require(game.ReplicatedStorage:WaitForChild("Easing"));
inOutQuad = easing.inOutQuad;
ids = {
    pedestala = 1, 
    pedestalb = 2, 
    pedestalc = 3
};
qid = "obseruvos";
return {
    Server = function(_, v1, v2) --[[ Line: 16 ]] --[[ Name: Server ]]
        local l_Parent_0 = v1.Parent.Parent;
        local v4 = http:JSONDecode(v2.Value);
        local v5 = http:JSONDecode(v4[qid][3]);
        if v4[qid][1] == 10 and v4[qid][2] < 4 and v5[ids[l_Parent_0.Name]] and not v5[ids[l_Parent_0.Name]].Completed then
            local v6 = v4[qid];
            v6[2] = v6[2] + 1;
            v5[ids[l_Parent_0.Name]].Completed = true;
            v4[qid][3] = http:JSONEncode(v5);
            v2.Value = http:JSONEncode(v4);
        end;
        if v4[qid][1] == 10 and v4[qid][2] < 4 then
            local v7 = 0;
            for _, v9 in next, ids do
                if v5[v9].Completed then
                    v7 = v7 + 1;
                end;
            end;
            if v7 == 3 then

            end;
        end;
    end, 
    Client = function(_, v11, v12) --[[ Line: 40 ]] --[[ Name: Client ]]
        local l_Parent_1 = v11.Parent.Parent;
        local l_PrimaryPart_0 = l_Parent_1.PrimaryPart;
        l_PrimaryPart_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
        local l_model_0 = l_Parent_1.model;
        if l_model_0:IsA("Model") then
            for _, v17 in next, l_model_0:GetChildren() do
                v17.Transparency = 0;
            end;
        else
            l_model_0.Transparency = 0;
        end;
        l_PrimaryPart_0.filled.Value = true;
        l_Parent_1.line.Color = Color3.new(0.3, 1, 0.3);
        task.spawn(function() --[[ Line: 55 ]]
            -- upvalues: l_model_0 (copy)
            l_model_0.PrimaryPart.Attachment.PE:Emit(10);
            l_model_0.PrimaryPart.Attachment.ParticleEmitter:Emit(40);
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://14196960646";
            l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
            l_Sound_0.Volume = 1;
            l_Sound_0.Playing = true;
            l_Sound_0.Parent = l_model_0.PrimaryPart;
        end);
        local v19 = http:JSONDecode(v12.Value);
        local _ = http:JSONDecode(v19[qid][3]);
        if v19[qid][1] == 10 and v19[qid][2] < 4 then
            local v21 = 0;
            for v22, _ in next, ids do
                if l_Parent_1.Parent[v22].PrimaryPart.filled.Value then
                    v21 = v21 + 1;
                end;
            end;
            if v21 == 3 then
                local l_min_0 = math.min;
                local l_device_0 = workspace.Lobby.secretLair.case.device;
                local l_Union2_0 = l_device_0.Union2;
                local l_CFrame_0 = l_Union2_0.CFrame;
                local l_dome2_0 = l_device_0.dome2;
                local v29 = l_Union2_0.CFrame:ToObjectSpace(l_dome2_0.CFrame);
                local v30 = l_CFrame_0 * CFrame.Angles(0, -3.141592653589793, 0);
                local v31 = 0;
                local v32 = 0;
                while v32 < 1 do
                    v32 = l_min_0(1, v32 + v31 / 6);
                    l_Union2_0.CFrame = l_CFrame_0:Lerp(v30, inOutQuad(v32, 0, 1, 1));
                    l_dome2_0.CFrame = l_Union2_0.CFrame * v29;
                    v31 = step:Wait();
                end;
                l_device_0.Model.Handle.promptInteract.Enabled = true;
            end;
        end;
    end
};