http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
return {
    Title = "", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 15 ]] --[[ Name: StartingFunc ]]

    end, 
    Items = {
        itemname = "imageid"
    }, 
    Steps = {
        {
            npc = "name", 
            data = "Item,name,3", 
            reward = "points,100", 
            dialogue = {
                start = {
                    "Wanna do this thing?"
                }, 
                mid = {
                    "You are meant to be doing this thing."
                }, 
                finish = {
                    "Well done!"
                }
            }, 
            trigger = function(v0) --[[ Line: 38 ]] --[[ Name: trigger ]]
                if v0 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "name", 
            data = "WinMinigameOfMap,Colossal Assault,Obseruvos,1", 
            reward = "gear,Walking Stick", 
            dialogue = {
                start = {
                    "Wanna do this thing?"
                }, 
                mid = {
                    "You are meant to be doing this thing."
                }, 
                finish = {
                    "Well done!"
                }, 
                trigger = function(v1) --[[ Line: 61 ]] --[[ Name: trigger ]]
                    if v1 then
                        return;
                    else
                        return;
                    end;
                end
            }
        }
    }
};