local l_Parent_0 = script.Parent;
local l_l_Parent_0_FirstChild_0 = l_Parent_0:FindFirstChild("Progress", true);
local l_l_Parent_0_FirstChild_1 = l_Parent_0:FindFirstChild("Container", true);
l_l_Parent_0_FirstChild_1:GetPropertyChangedSignal("AbsoluteSize"):connect(function() --[[ Line: 4 ]] --[[ Name: ResizeProgress ]]
    -- upvalues: l_l_Parent_0_FirstChild_0 (copy), l_l_Parent_0_FirstChild_1 (copy)
    l_l_Parent_0_FirstChild_0.Size = UDim2.new(0, l_l_Parent_0_FirstChild_1.AbsoluteSize.X, 0, l_l_Parent_0_FirstChild_1.AbsoluteSize.Y);
end);
l_l_Parent_0_FirstChild_0.Size = UDim2.new(0, l_l_Parent_0_FirstChild_1.AbsoluteSize.X, 0, l_l_Parent_0_FirstChild_1.AbsoluteSize.Y);