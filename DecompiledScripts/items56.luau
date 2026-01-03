inventory = require(game.ReplicatedStorage.Inventory);
Items = {
    {
        "Baubillionaire", 
        1000
    }
};
return {
    getNextItem = function(_, v1) --[[ Line: 8 ]] --[[ Name: getNextItem ]]
        return Items[v1 + 1];
    end
};