local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v2 = Color3.new(l_BackgroundColor3_0.r * 0.75, l_BackgroundColor3_0.g * 0.75, l_BackgroundColor3_0.b * 0.75);
local _ = game.Players.LocalPlayer;
local _ = l_Parent_0.Name;
eggdesc = l_Parent_0:WaitForChild("eggdesc");
mark = l_Parent_0:WaitForChild("mark");
check = l_Parent_0:WaitForChild("check");
viewframe = l_Parent_0:WaitForChild("viewframe");
eggpart = viewframe:WaitForChild("egg");
eggmesh = eggpart:WaitForChild("Mesh");
l_Parent_0.MouseEnter:connect(function() --[[ Line: 14 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v2
    }):Play();
    game:GetService("TweenService"):Create(viewframe, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, 1)
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v5) --[[ Line: 19 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    if v5.UserInputType == Enum.UserInputType.Touch and v5.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v2
        }):Play();
        game:GetService("TweenService"):Create(viewframe, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 1)
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 26 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
    game:GetService("TweenService"):Create(viewframe, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(0.9, 0.9)
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v6) --[[ Line: 31 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v6.UserInputType == Enum.UserInputType.MouseButton1 or v6.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
        game:GetService("TweenService"):Create(viewframe, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.9, 0.9)
        }):Play();
    end;
end);
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 38 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = mark.Visible and "???" or l_Parent_0.Name;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = mark.Visible and "" or eggdesc.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    if check.Visible then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Found";
    elseif mark.Visible then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Unknown";
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Not found";
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.viewframe.ImageColor3 = mark.Visible and Color3.new(0, 0, 0) or Color3.new(1, 1, 1);
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.viewframe.mark.Visible = mark.Visible;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.viewframe.check.Visible = check.Visible;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.viewframe.egg.Mesh:Destroy();
    eggmesh:Clone().Parent = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.viewframe.egg;
end);