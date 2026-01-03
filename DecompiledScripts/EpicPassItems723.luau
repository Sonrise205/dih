abs = math.abs;
module = {};
module.randomSortOffset = 62;
module.timeOffset = 0;
module.rotationTimeStart = 1683158400;
module.seasonLength = 4838400;
module.seasonCountdownLength = 1209600;
module.getSeasonData = function(_, v1, v2) --[[ Line: 15 ]] --[[ Name: getSeasonData ]]
    local v3 = 0;
    local v4 = 0;
    local v5 = nil;
    local v6 = nil;
    local v7 = v2 or os.time() + module.timeOffset;
    local v8 = os.date("!*t", v7);
    local v9 = {
        os.time({
            day = 1, 
            month = 3, 
            year = v8.year, 
            hour = 0, 
            min = 0, 
            sec = 0
        }), 
        os.time({
            day = 1, 
            month = 6, 
            year = v8.year, 
            hour = 0, 
            min = 0, 
            sec = 0
        }), 
        os.time({
            day = 1, 
            month = 9, 
            year = v8.year, 
            hour = 0, 
            min = 0, 
            sec = 0
        }), 
        os.time({
            day = 1, 
            month = 12, 
            year = v8.year, 
            hour = 0, 
            min = 0, 
            sec = 0
        })
    };
    for v10, v11 in next, v9 do
        local v12 = os.time({
            day = 1, 
            month = ((v10 - 2) % 4 + 1) * 3, 
            year = v8.year - (v10 == 1 and 1 or 0), 
            hour = 0, 
            min = 0, 
            sec = 0
        });
        local v13 = os.time({
            day = 1, 
            month = (v10 % 4 + 1) * 3, 
            year = v8.year + (v10 == 4 and 1 or 0), 
            hour = 0, 
            min = 0, 
            sec = 0
        });
        if v11 <= v7 and v7 < v13 then
            v3 = v11;
            v4 = v13;
            break;
        elseif v12 <= v7 and v7 < v11 then
            v3 = v12;
            v4 = v11;
            break;
        end;
    end;
    local v14 = os.date("!*t", v3);
    v5 = tostring(v14.year) .. tostring(v14.month);
    v14 = os.date("!*t", v4);
    v6 = tostring(v14.year) .. tostring(v14.month);
    if not v1 then
        return {
            currentSeasonStart = v3, 
            currentSeasonId = v5, 
            nextSeasonStart = v4, 
            nextSeasonId = v6
        };
    else
        v1.currentSeasonStart = v3;
        v1.currentSeasonId = v5;
        v1.nextSeasonStart = v4;
        v1.nextSeasonId = v6;
        return;
    end;
end;
module.seasonSerials = {
    ["3"] = "Spring", 
    ["6"] = "Summer", 
    ["9"] = "Autumn", 
    ["12"] = "Winter"
};
module.dailyChallenges = {
    {
        "EPC1", 
        "Finish a match of Epic Party with at least 10 rounds", 
        nil, 
        1, 
        nil, 
        3
    }, 
    {
        "EPC2", 
        "Use 5 items in a single match of Epic Party", 
        nil, 
        5, 
        nil, 
        3
    }, 
    {
        "EPC3", 
        "Trigger a '?' space in Epic Party", 
        "Land on 5 Red spaces in Epic Party", 
        1, 
        5, 
        3
    }, 
    {
        "EPC4", 
        "Receive a spell from the Typical Hills wizard in Epic Party", 
        nil, 
        1, 
        nil, 
        3
    }, 
    {
        "EPC5", 
        "Earn 100 tokens in Epic Party", 
        nil, 
        100, 
        nil, 
        3
    }, 
    {
        "EPC6", 
        "Travel 100 spaces in Epic Party", 
        nil, 
        100, 
        nil, 
        3
    }, 
    {
        "EPC7", 
        "Earn a bonus crystal in Epic Party", 
        nil, 
        1, 
        nil, 
        3
    }, 
    {
        "CC1", 
        "Earn 50 coins", 
        nil, 
        50, 
        nil, 
        1
    }, 
    {
        "CC2", 
        "Earn 100 coins", 
        nil, 
        100, 
        nil, 
        2
    }, 
    {
        "CC3", 
        "Earn 150 coins", 
        nil, 
        150, 
        nil, 
        3
    }, 
    {
        "CC4", 
        "Earn 200 coins", 
        nil, 
        200, 
        nil, 
        3
    }, 
    {
        "WC1", 
        "Win 5 minigames", 
        nil, 
        5, 
        nil, 
        1
    }, 
    {
        "WC2", 
        "Win 10 minigames", 
        nil, 
        10, 
        nil, 
        2
    }, 
    {
        "WC3", 
        "Win 15 minigames", 
        nil, 
        15, 
        nil, 
        3
    }, 
    {
        "PC1", 
        "playminigame", 
        nil, 
        1, 
        nil, 
        2
    }, 
    {
        "PC2", 
        "winminigame", 
        nil, 
        1, 
        nil, 
        3
    }, 
    {
        "W2C1", 
        "Win 3 Luck minigames", 
        nil, 
        3, 
        nil, 
        2
    }, 
    {
        "W2C2", 
        "Win 3 Versus minigames", 
        nil, 
        3, 
        nil, 
        2
    }, 
    {
        "W2C3", 
        "Win 5 Racing minigames", 
        nil, 
        5, 
        nil, 
        2
    }, 
    {
        "W2C4", 
        "Win 5 Team minigames", 
        nil, 
        5, 
        nil, 
        2
    }, 
    {
        "W2C5", 
        "Win 3 Controller minigames", 
        nil, 
        3, 
        nil, 
        2
    }, 
    {
        "SC2", 
        "Play on a Large server for 15 minutes", 
        "Play on a Pro server for 15 minutes", 
        15, 
        15, 
        2
    }, 
    {
        "SC3", 
        "Play for a total of 15 minutes", 
        nil, 
        15, 
        nil, 
        2
    }, 
    {
        "SC4", 
        "Play for a total of 25 minutes", 
        nil, 
        25, 
        nil, 
        3
    }, 
    {
        "KC1", 
        "Kill 2 players in a row", 
        "Kill 4 players", 
        2, 
        4, 
        1
    }, 
    {
        "KC2", 
        "Kill 3 players in a row", 
        "Kill 8 players", 
        3, 
        8, 
        2
    }, 
    {
        "KC3", 
        "Kill 4 players in a row", 
        "Kill 12 players", 
        4, 
        12, 
        3
    }, 
    {
        "KC4", 
        "Kill 3 players in Castle Clash", 
        "Win Castle Clash", 
        3, 
        1, 
        3
    }, 
    {
        "KC5", 
        "Kill 3 players in Gear Battle", 
        "Win Gear Battle", 
        3, 
        1, 
        3
    }
};
module.weeklyChallenges = {
    {
        "EPC1", 
        "Come 1st in a match of Epic Party with at least 10 rounds", 
        "Play 3 matches of Epic Party with at least 10 rounds", 
        1, 
        3, 
        6
    }, 
    {
        "EPC2", 
        "Buy and use the Spatial Teleporter in Epic Party", 
        nil, 
        1, 
        nil, 
        6
    }, 
    {
        "EPC3", 
        "Travel 500 spaces in Epic Party", 
        nil, 
        500, 
        nil, 
        6
    }, 
    {
        "EPC4", 
        "Earn 500 tokens in Epic Party", 
        nil, 
        500, 
        nil, 
        6
    }, 
    {
        "EPC5", 
        "Receive an item from a miner in Epic Party", 
        "Receive an item from the Guard Captain in Epic Party", 
        1, 
        1, 
        6
    }, 
    {
        "EPC6", 
        "Steal 30 tokens from players in Epic Party", 
        nil, 
        30, 
        nil, 
        6
    }, 
    {
        "EPC7", 
        "Earn 2 bonus crystals in a single match of Epic Party", 
        "Earn 4 bonus crystals in Epic Party", 
        2, 
        4, 
        6
    }, 
    {
        "CC1", 
        "Earn 600 coins", 
        nil, 
        600, 
        nil, 
        5
    }, 
    {
        "CC2", 
        "Earn 900 coins", 
        nil, 
        900, 
        nil, 
        6
    }, 
    {
        "CC3", 
        "Earn 1200 coins", 
        nil, 
        1200, 
        nil, 
        7
    }, 
    {
        "WC1", 
        "Win 25 minigames", 
        nil, 
        25, 
        nil, 
        5
    }, 
    {
        "WC2", 
        "Win 30 minigames", 
        nil, 
        30, 
        nil, 
        6
    }, 
    {
        "WC3", 
        "Win 35 minigames", 
        nil, 
        35, 
        nil, 
        7
    }, 
    {
        "WC4", 
        "Play 50 minigames", 
        nil, 
        50, 
        nil, 
        5
    }, 
    {
        "WC5", 
        "Play 60 minigames", 
        nil, 
        60, 
        nil, 
        6
    }, 
    {
        "WC6", 
        "Play 70 minigames", 
        nil, 
        70, 
        nil, 
        7
    }, 
    {
        "W2C1", 
        "Win 10 Luck minigames", 
        nil, 
        10, 
        nil, 
        6
    }, 
    {
        "W2C2", 
        "Win 10 Versus minigames", 
        nil, 
        10, 
        nil, 
        6
    }, 
    {
        "W2C3", 
        "Win 15 Racing minigames", 
        nil, 
        15, 
        nil, 
        6
    }, 
    {
        "W2C4", 
        "Win 15 Team minigames", 
        nil, 
        15, 
        nil, 
        6
    }, 
    {
        "W2C5", 
        "Win 10 Controller minigames", 
        nil, 
        10, 
        nil, 
        6
    }, 
    {
        "SC2", 
        "Play on a Large server for 45 minutes", 
        "Play on a Pro server for 45 minutes", 
        45, 
        45, 
        5
    }, 
    {
        "SC3", 
        "Play for a total of 45 minutes", 
        nil, 
        45, 
        nil, 
        5
    }, 
    {
        "SC4", 
        "Play for a total of 60 minutes", 
        nil, 
        60, 
        nil, 
        6
    }, 
    {
        "KC1", 
        "Kill 6 players in a row", 
        "Kill 20 players", 
        6, 
        20, 
        5
    }, 
    {
        "KC2", 
        "Kill 7 players in a row", 
        "Kill 25 players", 
        7, 
        25, 
        6
    }, 
    {
        "KC3", 
        "Kill 8 players in a row", 
        "Kill 30 players", 
        8, 
        30, 
        7
    }, 
    {
        "KC6", 
        "Kill 5 players with the Rocket Launcher in Brickbattle", 
        "Kill 5 players with the Sword in Brickbattle", 
        5, 
        5, 
        5
    }
};
module.RewardsCycle = {
    Summer = {
        Fixed = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Red Balloon", 
                "Common"
            }, 
            C = {
                "Charismatic", 
                "Uncommon"
            }, 
            D = {
                "Threatening Goose", 
                "Rare"
            }, 
            E = {
                "Zero Gravity Ragdoll", 
                "Legendary"
            }
        }, 
        Cumulative = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Paint Grenade", 
                "Uncommon"
            }, 
            C = {
                "Coins_200", 
                "Common"
            }, 
            D = {
                "13th Seasoneer", 
                "Rare"
            }, 
            E = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            F = {
                "Mystic Cloud", 
                "Rare"
            }, 
            G = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            H = {
                "Sergio the Seahorse", 
                "Legendary"
            }
        }, 
        Rotation = {
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Wisps", 
                "Common"
            }, 
            {
                "Aura", 
                "Common"
            }, 
            {
                "Neon Laser Launcher", 
                "Rare"
            }, 
            {
                "Director's Clapboard", 
                "Common"
            }, 
            {
                "Frying Pan", 
                "Common"
            }, 
            {
                "Stick Friend", 
                "Uncommon"
            }, 
            {
                "Cheeky", 
                "Uncommon"
            }, 
            {
                "Mythical", 
                "Rare"
            }, 
            {
                "The Fiery Sun", 
                "Rare"
            }, 
            {
                "Police Badge", 
                "Common"
            }, 
            {
                "Ollie Octopus", 
                "Rare"
            }, 
            {
                "Star Buddy", 
                "Legendary"
            }
        }, 
        Leaderboards = {
            Top5Weekly = {
                "Radiant Butterfly", 
                "Legendary"
            }, 
            Top5Alltime = {
                "Stunning Award", 
                "Legendary"
            }, 
            Top50Weekly = {
                "Lightning Cloud", 
                "Rare"
            }, 
            Top50Alltime = {
                "Solar System", 
                "Rare"
            }, 
            Top100Weekly = {
                "Virtuoso", 
                "Uncommon"
            }, 
            Top100Alltime = {
                "Elemental", 
                "Uncommon"
            }, 
            Gold = "1st Place Trophy", 
            Silver = "2nd Place Trophy", 
            Bronze = "3rd Place Trophy"
        }
    }, 
    Autumn = {
        Fixed = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Ham Bone", 
                "Uncommon"
            }, 
            C = {
                "Zany Trail", 
                "Uncommon"
            }, 
            D = {
                "Audacious", 
                "Rare"
            }, 
            E = {
                "Airborne Bear", 
                "Legendary"
            }
        }, 
        Cumulative = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "The Yellow Strange", 
                "Uncommon"
            }, 
            C = {
                "Coins_200", 
                "Common"
            }, 
            D = {
                "14th Seasoneer", 
                "Rare"
            }, 
            E = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            F = {
                "Skele-tar", 
                "Rare"
            }, 
            G = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            H = {
                "Big Turkey", 
                "Legendary"
            }
        }, 
        Rotation = {
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Gourd Friend", 
                "Uncommon"
            }, 
            {
                "Pinecone Turkey", 
                "Rare"
            }, 
            {
                "Ghost Potion", 
                "Legendary"
            }, 
            {
                "Carnagecopia", 
                "Rare"
            }, 
            {
                "Leafy", 
                "Rare"
            }, 
            {
                "bearface", 
                "Common"
            }, 
            {
                "uhhactually", 
                "Uncommon"
            }, 
            {
                "Auspicious", 
                "Uncommon"
            }, 
            {
                "Leafy Ring", 
                "Uncommon"
            }, 
            {
                "Leafy Trail", 
                "Uncommon"
            }, 
            {
                "Autumn Ritual", 
                "Rare"
            }, 
            {
                "Fall", 
                "Common"
            }
        }, 
        Leaderboards = {
            Top5Weekly = {
                "Autumn Spirit", 
                "Legendary"
            }, 
            Top5Alltime = {
                "Dragonic Award", 
                "Legendary"
            }, 
            Top50Weekly = {
                "Wrathful Eye", 
                "Rare"
            }, 
            Top50Alltime = {
                "Cosmology", 
                "Rare"
            }, 
            Top100Weekly = {
                "Benevolent", 
                "Uncommon"
            }, 
            Top100Alltime = {
                "Malignant", 
                "Uncommon"
            }, 
            Gold = "1st Place Trophy", 
            Silver = "2nd Place Trophy", 
            Bronze = "3rd Place Trophy"
        }
    }, 
    Winter = {
        Fixed = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Cozy", 
                "Uncommon"
            }, 
            C = {
                "Annoying Elf", 
                "Uncommon"
            }, 
            D = {
                "Aurora Borealis", 
                "Rare"
            }, 
            E = {
                "Ice Dragon", 
                "Legendary"
            }
        }, 
        Cumulative = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Korblox Ice Claws", 
                "Uncommon"
            }, 
            C = {
                "Coins_200", 
                "Common"
            }, 
            D = {
                "15th Seasoneer", 
                "Rare"
            }, 
            E = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            F = {
                "Snowball Launcher", 
                "Rare"
            }, 
            G = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            H = {
                "Puffin", 
                "Legendary"
            }
        }, 
        Rotation = {
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Skating Penguin", 
                "Uncommon"
            }, 
            {
                "Penguin Enemy", 
                "Uncommon"
            }, 
            {
                "Winter Fairy", 
                "Rare"
            }, 
            {
                "Spell Book of Ice Cold Revenge", 
                "Legendary"
            }, 
            {
                "Staff of Neverending Frost", 
                "Rare"
            }, 
            {
                "Ice Bucket", 
                "Common"
            }, 
            {
                "Snowflake", 
                "Rare"
            }, 
            {
                "Hyperborean", 
                "Uncommon"
            }, 
            {
                "Frigid", 
                "Common"
            }, 
            {
                "Crystalized", 
                "Rare"
            }, 
            {
                "Snow Trail", 
                "Uncommon"
            }, 
            {
                "Ice Shards", 
                "Common"
            }
        }, 
        Leaderboards = {
            Top5Weekly = {
                "Mr. Yeti", 
                "Legendary"
            }, 
            Top5Alltime = {
                "Chocolate Award", 
                "Legendary"
            }, 
            Top50Weekly = {
                "Aurora Sphere", 
                "Rare"
            }, 
            Top50Alltime = {
                "Evolving", 
                "Rare"
            }, 
            Top100Weekly = {
                "Magnificent", 
                "Uncommon"
            }, 
            Top100Alltime = {
                "Omnipotent", 
                "Uncommon"
            }, 
            Gold = "1st Place Trophy", 
            Silver = "2nd Place Trophy", 
            Bronze = "3rd Place Trophy"
        }
    }, 
    Spring = {
        Fixed = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Natural", 
                "Common"
            }, 
            C = {
                "Vitality", 
                "Uncommon"
            }, 
            D = {
                "Steampunk Falcon", 
                "Rare"
            }, 
            E = {
                "Flatten", 
                "Legendary"
            }
        }, 
        Cumulative = {
            A = {
                "Minigame Choice", 
                "Common"
            }, 
            B = {
                "Flower Crossbow", 
                "Uncommon"
            }, 
            C = {
                "Coins_200", 
                "Common"
            }, 
            D = {
                "12th Seasoneer", 
                "Rare"
            }, 
            E = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            F = {
                "Fireflies", 
                "Rare"
            }, 
            G = {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            H = {
                "Octavius the Octopus", 
                "Legendary"
            }
        }, 
        Rotation = {
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice", 
                "Common"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Minigame Choice x2", 
                "Uncommon"
            }, 
            {
                "Kiwi", 
                "Uncommon"
            }, 
            {
                "Plant Puppy", 
                "Uncommon"
            }, 
            {
                "Spring Fairy", 
                "Rare"
            }, 
            {
                "Vine Staff", 
                "Legendary"
            }, 
            {
                "Earth Horn", 
                "Rare"
            }, 
            {
                "Mined", 
                "Legendary"
            }, 
            {
                "Fragrant", 
                "Rare"
            }, 
            {
                "Bloomer", 
                "Uncommon"
            }, 
            {
                "Imbecile", 
                "Common"
            }, 
            {
                "Flower Ring", 
                "Rare"
            }, 
            {
                "Protected", 
                "Uncommon"
            }, 
            {
                "Confused", 
                "Common"
            }
        }, 
        Leaderboards = {
            Top5Weekly = {
                "Chef Shrimp", 
                "Legendary"
            }, 
            Top5Alltime = {
                "Epic Duck Award", 
                "Legendary"
            }, 
            Top50Weekly = {
                "Requiem", 
                "Rare"
            }, 
            Top50Alltime = {
                "Plasmatic", 
                "Rare"
            }, 
            Top100Weekly = {
                "Diabolical", 
                "Uncommon"
            }, 
            Top100Alltime = {
                "Exalted", 
                "Uncommon"
            }, 
            Gold = "1st Place Trophy", 
            Silver = "2nd Place Trophy", 
            Bronze = "3rd Place Trophy"
        }
    }
};
return module;