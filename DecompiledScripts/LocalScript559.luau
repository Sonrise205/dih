gui = script.Parent.Parent;
ms = gui.Frame.Module3D;
tp = game.ReplicatedStorage.partystuff.talkers.TypicalType;
obj = ms:Attach3D(gui.Frame["3D"], tp);
obj:SetCFrame(CFrame.Angles(0, -2.530727415391778, 0), CFrame.new());
obj:SetActive(true);