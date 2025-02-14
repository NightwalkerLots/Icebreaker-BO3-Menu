precache_personal() {
    if(!isdefined(self.submenu) || self.submenu == "none")
       return;
        
    menuId = self GetMenu().i;
    switch(menuId) {

        case "personal":
        AddSubmenu(menuId, "quickmods", "[ ^5Quick Mods^7 ]");
        AddSubmenu(menuId, "basicpersonal", "[ ^5Basic Options^7 ]");
        AddSubmenu(menuId, "advanced_personal", "[ ^5Advanced Options^7 ]");
        AddSubmenu(menuId, "action_protections", "[ ^5Protections^7 ]");
        AddSubmenu(menuId, "anti_detect_personal", "[ ^5Anti-Detections^7 ]");
        AddSubmenu(menuId, "set_health", "[ ^5Set Max Health^7 ]");
        AddSubmenu(menuId, "teleport", "[ ^5Teleport^7 ]", undefined, 2);
        AddSubmenu(menuId, "fovpersonal", "[ ^5FOV Options^7 ]", undefined, 4);
        AddSubmenu(menuId, "statspersonal", "[ ^5Stats Options^7 ]");
        AddSubmenu(menuId, "self_set_model", "[ ^5Set Player Model^7 ]");
        AddSubmenu(menuId, "aimbot", "[ ^5Aimbot Options^7 ]");
        #ifdef ZM AddSubmenu(menuId, "give_points", "[ ^5Score Options^7 ]"); #endif
        #ifdef ZM AddSubmenu(menuId, "perks", "[ ^5Perk Options^7 ]", undefined, 2); #endif
        #ifdef ZM AddSubmenu(menuId, "give_gums", "[ ^5Give Gobblegum^7 ]"); #endif
        AddSubmenu(menuId, "dev_startups", "[ ^5Dev Starter Packs^7 ]");
        break;

        case "quickmods":
        AddSubmenu(menuId, "quick_pos", "[ ^5Quick Mods Position^7 ]");
        AddOption("Toggles basic mods like \nGodmode, Unlimited Ammo, Sprint, ect..", menuId, "Quick Mods Toggle", ::quick_default_toggle);
        AddOption("Toggles UI window for Self Mod Info", menuId, "Quick Mods UI Toggle", ::toggle_quick_ui);
        AddOption("Toggles mods saved from Basic Menu", menuId, "Custom Quick Mods Toggle", ::do_quick_toggles);
        AddOption("Saves all mods Currently Enabled in Basic Menu", menuId, "Save Quick Mods", ::get_quick_toggles);
        AddOption("Reset all saved custom mods", menuId, "Reset Quick Mods", ::reset_quick_mods);
        break;

        case "advanced_personal":
        AddOption("Respawn with stuff you had before you died", menuId, "Toggle Tombstone", ::toggle_tombstone);
        AddOption("Blinks your player model", menuId, "Toggle Blinking Model", ::PlayerBlink, self);
        AddOption("AutoKill Zombies close to you", menuId, "Toggle Kill Aura", ::zmb_killaura, self);
        AddOption("AutoKill Zombies close to you", menuId, "Toggle Storm Aura", ::zmb_killaura, self, "storm_surge");
        AddOption("SlowDown Zombies Close to you", menuId, "Toggle Snail Aura", ::ice_snail_zombies, self);
        AddOption("Walk into zombies to send\nthem flying. Map must have shield on it", menuId, "Toggle Untouchable", ::Do_ZombYeet, self);
        break;
        
        case "basicpersonal":
        AddSubmenu(menuId, "godmode_methods", "[ ^5Godmode Methods^7 ]");
        AddOption("Put yourself into laststand", menuId, "Down Self", ::DownPlayer, self, false);
        AddOption("On by default", menuId, "Lose No GobbleGums", ::LoseNoGums);
        AddOption("hides your player model", menuId, "Toggle Invisible", ::toggle_invis, self);
        AddOption(undefined, menuId, "Infinite Ammo", ::toggle_unlimited_ammo);
        AddOption("Refill Ammo for Current Weapon", menuId, "Refil Ammo", ::RefilAmmo, self);
        AddOption("Refill Ammo every few seconds", menuId, "Refil Ammo Toggle", ::RefilAmmoToggle, self);
        AddOption("Applies to all players, beware", menuId, "Infinite Sprint", ::UnlimitedSprint);
        #ifdef ZM AddOption("Free shit", menuId, "Free Shopping", ::FreeShopping); #endif
        AddOption(undefined, menuId, "No Clip", ::toggle_noclip);
        AddOption("Max FOV", menuId, "Pro Mod", ::promod, self);
        //#ifdef MP AddOption(undefined, menuId, "Infinite Specialist", ::SimpleToggle, "Infinite Specialist", ::InfiniteHeroPower);
        //AddOption(undefined, menuId, "Infinite Scorestreaks", ::SimpleToggle, "Infinite Scorestreaks", ::ScoreStreaksForever);#endif
        AddOption("Fast asf boi", menuId, "Super Speed", ::toggle_superspeed);
        AddOption(undefined, menuId, "Third Person", ::toggle_thirdperson);
        #ifdef ZM AddOption("Zombies ignore you", menuId, "No Target", ::NoTarget); #endif
        break;

        case "self_set_model":
        AddOption("Set player model to default", menuId, "Reset Model", ::ResetPlayerModel);
        AddSubmenu(menuId, "self_set_models", "[ ^5Models^7 ]");
        break;

        case "self_set_models":
        foreach(k, v in level.ice_model_array)
        {
            AddOption("\nSet your player model to selected option", menuId, CleanString(v), ::SetPlayerModel, self, v);
        }
        break;

        case "godmode_methods":
        AddOption("Regular/Common Godmode Method", menuId, "Godmode Invulnerable", ::godmode_toggle);
        AddOption("Will Spoof to full health but still take damage", menuId, "Godmode Health Spoof", ::uem_godmode);
        AddOption("Stops the Player Damage Function \nfrom Executing Completely", menuId, "Godmode DMG Cancel", ::dmg_cancel_godmode);
        AddOption("Gives 200+ Health than normal", menuId, "Demi God - Health", ::toggle_demi);
        AddOption("Overides Damage Taken to always be 15", menuId, "Demi God - Reduced DMG", ::toggle_demi_reduced);
        break;
        
        case "fovpersonal":
        for(a = 70; a <= 120; a += 10)
        {
            string = (a == 70 ? "Reset FOV" : ("Set FOV to " + a));
            AddOption("Set Field of view to value", menuId, string, ::do_dvar_slider, "cg_fov_default", 0, a, self);
        }
        break;
        
        case "statspersonal":
        AddSubmenu(menuId, "clan_tag_options_personal", "[ ^5ClanTag Options^7 ]");
        AddSubmenu(menuId, "set_prestige", "[^5 Set Prestige ]");
        AddSubmenu(menuId, "set_rank", "[^5 Set Rank ]");
        AddSubmenu(menuId, "set_liquid_offset", "[^5 Liquid Options ]");
        AddSubmenu(menuId, "self_max_stats", "[^5 Set Max Stats ]");
        AddOption("Automated Script to Mod Your Account", menuId, "Full Account Recovery", ::ice_Acc_Recovery_pt1, self);
        AddOption(undefined, menuId, "Complete Daily Challenges", ::CompleteDaily);
        AddOption("Do a fast restart after for stats to stick", menuId, "Reset Stats", ::resetZM, self);
        AddOption("Do a fast restart after for stats to stick", menuId, "Max Stats", ::ice_SetAllMaxStats, self);
        AddOption("Do a fast restart after for stats to stick", menuId, "Max Rank", ::SelfSetMaxRank, self);
        AddOption("Do a fast restart after for stats to stick", menuId, "Unlock All", ::SelfUnlockAll, self);
        AddOption("All Steam Achievements", menuId, "All Achievements", ::SelfGiveAllAchievements, self);
        AddOption("Allow to steal emblems from others as your own", menuId, "Enable Emblem Stealing", ::media);
        AddOption("Complete all maps Easter Eggs for your account", menuId, "Complete all Easter Eggs", ::CompleteMapEE);
        if(isdefined(GetModeCurrency()))
        {
            AddOption(undefined, menuId, "Award 200 " + GetModeCurrency(), ::AdjustCurrency, self, 200);
            AddOption("Auto gives 200 liquid at a time", menuId, "Give " + GetModeCurrency() + " Loop", ::AdjustCurrency, self, -1);
        }
        break;

        case "set_rank":
        for (e = 0; e < 1010; e+= 10)
            AddOption(undefined, menuId,"Set Rank ^1" + e, ::SetPlayerRank, e, self);
        break;

        case "set_prestige":
        for (e = 0; e < 16; e++)
            AddOption(undefined, menuId,"Set Prestige ^1" + e, ::AdjustPrestige, self, e);
        break;

        case "anti_detect_personal":
        AddOption(undefined, menuId, "?? What is this ??", ::Anti_Detections, self);
        AddOption("Prevents Notarget being turned off", menuId, "NoTarget Protection", ::Anti_Detections, self, 1);
        AddOption("Prevents Godmode being turned off", menuId, "Godmode Protection", ::Anti_Detections, self, 2);
        break;
        
        case "clan_tag_options_personal":
        AddSubmenu(menuId, "clancolorpersonal", "[ ^5ClanTag Color^7 ]");
        AddSubmenu(menuId, "clantextpersonal", "[ ^5ClanTag Text^7 ]");
        AddSubmenu(menuId, "clan_tag_youtube", "[ ^5ClanTag Youtube^7 ]");
        AddSubmenu(menuId, "clan_tag_Infinity_Loader", "[ ^5ClanTag Icebreaker^7 ]");
        break;
        
        case "set_liquid_offset":
        AddSubmenu(menuId, "set_liquid_chance", "[^5 Liquid Drop Chance ]");
        AddSubmenu(menuId, "set_liquid_amount", "[^5 Liquid Drop Amount ]");
        break;
        
        case "hurt_protections":
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "get hurt", "killaura");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "get hurt", "ww");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "get hurt", "ammo");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "get hurt", "ignore");
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "get hurt", "demigod");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "get hurt", "electric");
        break;

        case "slide_protections":
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "slide", "demigod");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "slide", "ignore");
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "slide", "killaura");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "slide", "ww");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "slide", "ammo");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "slide", "electric");
        break;

        case "melee_protections":
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "melee", "demigod");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "melee", "ignore");
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "melee", "killaura");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "melee", "ammo");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "melee", "ww");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "melee", "electric");
        break;

        case "crouch_protections":
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "crouch", "demigod");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "crouch", "ignore");
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "crouch", "killaura");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "crouch", "ammo");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "crouch", "ww");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "crouch", "electric");
        break;

        case "drinking_protections":
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "drink", "demigod");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "drink", "ignore");
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "drink", "killaura");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "drink", "ammo");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "drink", "ww");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "drink", "electric");
        break;

        case "reload_protections":
        AddOption(undefined, menuId, "Demigod", ::ice_protection_toggles, self, "reload", "demigod");
        AddOption(undefined, menuId, "Ignore", ::ice_protection_toggles, self, "reload", "ignore");
        AddOption(undefined, menuId, "KillAura", ::ice_protection_toggles, self, "reload", "killaura");
        AddOption(undefined, menuId, "Give Ammo", ::ice_protection_toggles, self, "reload", "ammo");
        AddOption(undefined, menuId, "Widows Wine", ::ice_protection_toggles, self, "reload", "ww");
        AddOption(undefined, menuId, "Electric", ::ice_protection_toggles, self, "reload", "electric");
        break;

        case "set_health":
        for(h = 100; h <= 2000; h += 100)
        {
            opname = (h == 100 ?  "Reset Health" : "Set Health to " + h);
            AddOption("Set Health to value", menuId, opname, ::do_sethealth, h);
        }
        break;

        case "teleport":
        AddSubmenu(menuId, "teleport_locations", "[ ^5Teleport Options^7 ]", undefined ,3);
        AddOption(undefined, menuId, "Sky Teleport Toggle", ::SkyTeleport);
        AddOption(undefined, menuId, "Save Location", ::SaveLoad, false);
        AddOption(undefined, menuId, "Load Location", ::SaveLoad, true);
        AddOption(undefined, menuId, "Teleport Gun", ::SimpleToggle, "Teleport Gun", ::TeleportGun);
        break;
    
        case "teleport_locations":
        foreach(k, v in level._teleto)
        {
            AddOption("Teleport to given location", menuId, k, ::ice_SetOrigin, self, v.origin);
        }
        break;

        case "aimbot":
        AddOption("Aim to use, shoots closest zombie through walls", menuId, "Unfair Aimbot", ::UnfairAimbotToggle, self);
        AddOption("Shoots closest zombie through walls", menuId, "Silent Aimbot", ::SilentAimbot, self);
        AddOption("Shoots closest zombie through walls", menuId, "Silent Aimbot Legit", ::SilentLegitAimbot, self);
        AddOption("Unfair Aimbot no longer goes through\n walls. Turn Visual Check on.", menuId, "Toggle Aimbot's MagicBullet", ::aimbot_magicbullet_toggle, self);
        AddOption("Unfair Aimbot will Auto Aim \nto closest visible zombie", menuId, "Toggle Aimbot's Visual Check", ::aimbot_visualcheck_toggle, self);
        AddOption("Grenade flys to zombies", menuId, "Grenade Aimbot", ::SimpleToggle, "Grenade Aimbot", ::GrenadeAimbot);
        AddOption("RPG, WonderWaffe, Launcher, Ect...", menuId, "Projectile Aimbot", ::SimpleToggle, "Projectile Aimbot", ::ProjectileAimbot);
        break;
        
        case "give_points":
        #ifdef ZM
            AddOption("Give youself amount in points", menuId, "Give 100 Points", ::AdjustPoints, 100);
            AddOption("Give youself amount in points", menuId, "Give 1000 Points", ::AdjustPoints, 1000);
            AddOption("Give youself amount in points", menuId, "Give 10000 Points", ::AdjustPoints, 10000);
            AddOption("Give youself amount in points", menuId, "Give 100000 Points", ::AdjustPoints, 100000);
            AddOption("Give youself amount in points", menuId, "Give 1000000 Points", ::AdjustPoints, 1000000);
            AddOption("Give youself amount in points", menuId, "Give Max Points", ::AdjustPoints, 10000000);
            AddOption("Give youself amount in points", menuId, "Take Max Points", ::AdjustPoints, -10000000);
            AddOption("Give youself amount in points", menuId, "Take 1000000 Points", ::AdjustPoints, -1000000);
            AddOption("Give youself amount in points", menuId, "Take 100000 Points", ::AdjustPoints, -100000);
            AddOption("Give youself amount in points", menuId, "Take 10000 Points", ::AdjustPoints, -10000);
            AddOption("Give youself amount in points", menuId, "Take 1000 Points", ::AdjustPoints, -1000);
            AddOption("Give youself amount in points", menuId, "Take 100 Points", ::AdjustPoints, -100);
        #endif
        break;

        #ifdef ZM
            case "perks":
            AddOption("Give yourself all perks on the map", menuId, "Give all Perks", ::SimpleToggle, "Zombie Perks", ::ZombiePerksToggle, ::ZombiePerksToggle); 
            AddOption("Keep perks after being revived", menuId, "Perks While Downed", ::SimpleToggle, "Perks While Downed", ::PerksDownedToggle, ::PerksDownedToggle); 
            AddOption("No fuckin clue", menuId, "Super Perks", ::SimpleToggle, "Magic Perks", ::AllMagicPerksToggle, ::AllMagicPerksToggle);
            AddOption("Summons perk machines in a circle around you", menuId, "Summon Perk Machines", ::SummonPerks);
            AddOption("Drains ammo from Reserve", menuId, "Bottomless Clip", ::GivePerkOther, "specialty_ammodrainsfromstockfirst");
            AddOption(undefined, menuId, "Flack Jacket", ::GivePerkOther, "specialty_flakjacket");
            AddOption(undefined, menuId, "Fast Weapon Switch", ::GivePerkOther, "specialty_fastweaponswitch");
            AddOption(undefined, menuId, "Extra Ammo", ::GivePerkOther, "specialty_extraammo");
            AddOption("Give youself perk", menuId, "Juggernog", ::GivePerk, "specialty_armorvest");
            AddOption("Give youself perk", menuId, "Quick Revive", ::GivePerk, "specialty_quickrevive");
            AddOption("Give youself perk", menuId, "Speed Cola", ::GivePerk, "specialty_fastreload");
            AddOption("Give youself perk", menuId, "Juggernog", ::GivePerk, "specialty_armorvest");
            AddOption("Give youself perk", menuId, "Double Tap", ::GivePerk, "specialty_doubletap2");
            AddOption("Give youself perk", menuId, "Stamin-Up", ::GivePerk, "specialty_staminup");
            AddOption("Give youself perk", menuId, "Deadshot Daiquiri", ::GivePerk, "specialty_deadshot");
            AddOption("Give youself perk", menuId, "Mule Kick", ::GivePerk, "specialty_additionalprimaryweapon");
            AddOption("Give youself perk", menuId, "Eletric Cherry", ::GivePerk, "specialty_electriccherry");
            AddOption("Give youself perk", menuId, "Widows Wine", ::GivePerk, "specialty_widowswine");
            break;
        #endif
        
        case "give_gums":
        foreach(bgb in getArrayKeys(level.bgb))
        {  
            AddOption("Give yourself selected GobbleGum", menuId, MakeLocalizedString( GobblegumName(level.bgb[bgb].name) ), ::award_bgb, bgb);
        }
        break;

        case "dev_startups":
        AddOption("Enables mods the Developer likes to use each match", menuId, "Pub Startup", ::do_starter_pack);
        AddOption("Enables custom startup for Flaky", menuId, "Flaky's Startup", ::do_flaky_starter);
        break;

        case "action_protections":
        AddSubmenu(menuId, "reload_protections", "[ ^5Reloading^7 ]");
        AddSubmenu(menuId, "drinking_protections", "[ ^5Drinking Perk^7 ]");
        AddSubmenu(menuId, "crouch_protections", "[ ^5Crouching^7 ]");
        AddSubmenu(menuId, "melee_protections", "[ ^5Meleeing^7 ]");
        AddSubmenu(menuId, "slide_protections", "[ ^5Sliding^7 ]");
        AddSubmenu(menuId, "hurt_protections", "[ ^5Getting Hurt^7 ]");
        AddOption("Delets spam entities before \nthey crash your game", menuId, "G_Spawn Error Protection", ::GEntityProtection);
        break;
        
        case "self_max_stats":
        AddOption("Set Stat to Given Value", menuId, "Kills +2147483647", ::SetCustomStatsZm,"kills", 2147483483 );
        AddOption("Set Stat to Given Value", menuId, "Headshots +2147483647", ::SetCustomStatsZm,"headshots", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Downs +2147483647", ::SetCustomStatsZm,"downs", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Downs +2147483647", ::SetCustomStatsZm,"total_downs", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Deaths +2147483647", ::SetCustomStatsZm,"deaths", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Revives +2147483647", ::SetCustomStatsZm,"revives", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Rounds +2147483647", ::SetCustomStatsZm,"rounds", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Rounds Survived +2147483647", ::SetCustomStatsZm,"total_rounds_survived", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Points +2147483647", ::SetCustomStatsZm,"total_points", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Melee Kills +2147483647", ::SetCustomStatsZm,"melee_kills", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Perks Drank +2147483647", ::SetCustomStatsZm,"perks_drank", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Bublegum Chewed +2147483647", ::SetCustomStatsZm,"bgbs_chewed", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Grenade Kills +2147483647", ::SetCustomStatsZm,"grenade_kills", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Doors Opened +2147483647", ::SetCustomStatsZm,"doors_purchased", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Magicbox Uses +2147483647", ::SetCustomStatsZm,"use_magicbox", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "pack A Punched Used +2147483647", ::SetCustomStatsZm,"use_pap", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Power Turned On +2147483647", ::SetCustomStatsZm,"power_turnedon", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Buildable Build +2147483647", ::SetCustomStatsZm,"buildables_built", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Shots +2147483647", ::SetCustomStatsZm,"total_shots", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Hits +2147483647", ::SetCustomStatsZm,"hits", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Misses +2147483647", ::SetCustomStatsZm,"misses", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Distance Traveled +2147483647", ::SetCustomStatsZm,"distance_traveled", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Games Played +2147483647", ::SetCustomStatsZm,"total_games_played", 2147483483);
        AddOption("Set Stat to Given Value", menuId, "Total Time Played +2147483647", ::SetCustomStatsZm,"time_played_total", 2147483483);
        break;

    }
}