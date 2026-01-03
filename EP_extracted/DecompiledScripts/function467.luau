http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
qid = "obseruvos";
return {
    Server = function(_, v1, v2) --[[ Line: 6 ]] --[[ Name: Server ]]
        local _ = v1.Parent.Parent;
        local v4 = http:JSONDecode(v2.Value);
        if v4[qid][1] == 10 and v4[qid][2] == 3 then
            local v5 = v4[qid];
            v5[2] = v5[2] + 1;
            v2.Value = http:JSONEncode(v4);
        end;
    end, 
    Client = function(_, v7, _) --[[ Line: 14 ]] --[[ Name: Client ]]
        v7.Enabled = false;
        local l_Parent_1 = v7.Parent.Parent.Parent;
        l_Parent_1.Model.Handle.Sound:Play();
        l_Parent_1.Model.Handle.Transparency = 1;
        l_Parent_1.Model.Handle.RightGripAttachment.Aura.Enabled = false;
        for _, v11 in next, l_Parent_1:GetChildren() do
            if v11.Name == "Node" then
                for _, v13 in next, v11:GetChildren() do
                    if v13.Name == "Beam" or v13.Name == "BeamWide" then
                        v13.Enabled = false;
                    elseif v13.Name == "Attachment" then
                        for _, v15 in next, v13:GetChildren() do
                            v15.Enabled = false;
                        end;
                    end;
                end;
            end;
        end;
    end
};