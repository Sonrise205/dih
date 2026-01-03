local l_UserInputService_0 = game:GetService("UserInputService");
return {
    GetImageLabel = function(_, v2, _, _) --[[ Line: 5 ]] --[[ Name: GetImageLabel ]]
        -- upvalues: l_UserInputService_0 (copy)
        local l_ImageLabel_0 = Instance.new("ImageLabel");
        l_ImageLabel_0.BackgroundTransparency = 1;
        l_ImageLabel_0.BorderSizePixel = 1;
        l_ImageLabel_0.Image = l_UserInputService_0:GetImageForKeyCode(v2);
        l_ImageLabel_0.SizeConstraint = Enum.SizeConstraint.RelativeXX;
        l_ImageLabel_0.Size = UDim2.new(1, 0, 1, 0);
        return l_ImageLabel_0;
    end, 
    GetImageButton = function(_, v7, _, _) --[[ Line: 15 ]] --[[ Name: GetImageButton ]]
        -- upvalues: l_UserInputService_0 (copy)
        local l_ImageButton_0 = Instance.new("ImageButton");
        l_ImageButton_0.BackgroundTransparency = 1;
        l_ImageButton_0.BorderSizePixel = 1;
        l_ImageButton_0.Image = l_UserInputService_0:GetImageForKeyCode(v7);
        l_ImageButton_0.SizeConstraint = Enum.SizeConstraint.RelativeXX;
        l_ImageButton_0.Size = UDim2.new(1, 0, 1, 0);
        return l_ImageButton_0;
    end
};