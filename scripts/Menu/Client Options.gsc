AddClientMenu(menu)
{
    player = self GetMenu(menu).player;
    if(!isdefined(player))
        return;
    
    split  = strtok(menu, ";");
    menuId = split[0];
    client = split[1];
    
    switch(menuId)
    {
        case "client":
            if(!player IsTestClient()) { AddOption(undefined, menu, "Bots Follow Player", ::ice_BotFollow_Player, player); }
            if(player IsTestClient()) { AddSubmenu(menu, mToClient("bot_behavior", client), "[ ^5Bot Behavior^7 ]", player); }
            AddSubmenu(menu, mToClient("basic", client), "[ ^5Basic Options^7 ]", player);
            AddSubmenu(menu, mToClient("player_advanced", client), "[ ^5Advanced Options^7 ]", player);
            AddSubmenu(menu, mToClient("action_protections_player", client), "[ ^5Protections^7 ]", player);
            AddSubmenu(menu, mToClient("player_control_options", client), "[ ^5Player Control^7 ]", player);
            AddSubmenu(menu, mToClient("player_model", client), "[ ^5Set Player Model^7 ]", player);
            AddSubmenu(menu, mToClient("give_gobble", client), "[ ^5Give Gobble^7 ]", player);
            AddSubmenu(menu, mToClient("player_weapons", client), "[ ^5Weapon Options^7 ]", player);
            AddSubmenu(menu, mToClient("player_fx_options", client), "[ ^5FX Options^7 ]", player);
            AddSubmenu(menu, mToClient("troll", client), "[ ^5Troll Options^7 ]", player);
            AddSubmenu(menu, mToClient("stats", client), "[ ^5Stats Options^7 ]", player);
            if( icedev(self) ) {AddSubmenu(menu, mToClient("uem_stat_client", client), "[ ^5UEM Stats Options^7 ]", player);}
            AddSubmenu(menu, mToClient("access", client), "[ ^5Access Options^7 ]", player);
            #ifdef ZM AddSubmenu(menu, mToClient("client_points", client), "[ ^5Score Options^7 ]", player); #endif
            #ifdef ZM AddSubmenu(menu, mToClient("client_perks", client), "[ ^5Perk Options^7 ]", player); #endif
            break;

            case "player_model":
            AddOption("Set player model to default", menu, "Reset Model", ::ResetPlayerModel, player);
            AddSubmenu(menu, mToClient("player_set_models", client), "[ ^5Set Model^7 ]", player);
            break;

            case "player_set_models":
            foreach(k, v in level.ice_model_array)
            {
                AddOption("\nSet Player's model to selected option", menu, CleanString(v), ::SetPlayerModel, player, v);
            }
            break;

            case "uem_stat_client":
            AddOption("Developer only", menu, "Double BR XP", ::ice_uem_brutal_lvlup, player);
            AddOption("Developer only", menu, "Print BR XP", ::ice_test_uem_brprint, player);
            break;

            case "action_protections_player":
            AddSubmenu(menu, mToClient("reload_protections_player", client), "[ ^5Reloading^7 ]", player);
            AddSubmenu(menu, mToClient("drinking_protections_player", client), "[ ^5Drinking^7 ]", player);
            AddSubmenu(menu, mToClient("crouch_protections_player", client), "[ ^5Crouching^7 ]", player);
            AddSubmenu(menu, mToClient("melee_protections_player", client), "[ ^5Meleeing^7 ]", player);
            AddSubmenu(menu, mToClient("slide_protections_player", client), "[ ^5Sliding^7 ]", player);
            break;

            case "slide_protections_player":
            AddOption(undefined, menu, "Demigod", ::ice_protection_toggles, player, "slide", "demigod");
            AddOption(undefined, menu, "Ignore", ::ice_protection_toggles, player, "slide", "ignore");
            AddOption(undefined, menu, "KillAura", ::ice_protection_toggles, player, "slide", "killaura");
            AddOption(undefined, menu, "Give Ammo", ::ice_protection_toggles, player, "slide", "ammo"); 
            break;

            case "melee_protections_player":
            AddOption(undefined, menu, "Demigod", ::ice_protection_toggles, player, "melee", "demigod");
            AddOption(undefined, menu, "Ignore", ::ice_protection_toggles, player, "melee", "ignore");
            AddOption(undefined, menu, "KillAura", ::ice_protection_toggles, player, "melee", "killaura");
            AddOption(undefined, menu, "Give Ammo", ::ice_protection_toggles, player, "melee", "ammo");  
            break;

            case "crouch_protections_player":
            AddOption(undefined, menu, "Demigod", ::ice_protection_toggles, player, "crouch", "demigod");
            AddOption(undefined, menu, "Ignore", ::ice_protection_toggles, player, "crouch", "ignore");
            AddOption(undefined, menu, "KillAura", ::ice_protection_toggles, player, "crouch", "killaura");
            AddOption(undefined, menu, "Give Ammo", ::ice_protection_toggles, player, "crouch", "ammo");  
            break;

            case "drinking_protections_player":
            AddOption(undefined, menu, "Demigod", ::ice_protection_toggles, player, "drink", "demigod");
            AddOption(undefined, menu, "Ignore", ::ice_protection_toggles, player, "drink", "ignore");
            AddOption(undefined, menu, "KillAura", ::ice_protection_toggles, player, "drink", "killaura");
            AddOption(undefined, menu, "Give Ammo", ::ice_protection_toggles, player, "drink", "ammo");  
            break;

            case "reload_protections_player":
            AddOption(undefined, menu, "Demigod", ::ice_protection_toggles, player, "reload", "demigod");
            AddOption(undefined, menu, "Ignore", ::ice_protection_toggles, player, "reload", "ignore");
            AddOption(undefined, menu, "KillAura", ::ice_protection_toggles, player, "reload", "killaura");
            AddOption(undefined, menu, "Give Ammo", ::ice_protection_toggles, player, "reload", "ammo");  
            break;

            case "player_control_options":
            AddOption("Spectate selected player in 3rd person", menu, "Toggle Spectate 3rd Person", ::ice_spectate_player, self, player); 
            //AddOption(undefined, menu, "Toggle Spectate 1st Person", ::ice_spectator_player_camera, self, player);   
            AddOption("Toggle Player info UI Window", menu, "Toggle Player Info", ::draw_player_info, player); 
            AddOption("Shoot to teleport player to crosshair", menu, "Toggle Shoot TP", ::ice_shoot_tp_toggle, player); 
            AddOption(undefined, menu, "Player To Me", ::PlayerToMe, player); 
            AddOption(undefined, menu, "Me to Player", ::MeToPlayer, player);
            #ifdef ZM AddOption(undefined, menu, "Revive Player", ::ZM_RevivePlayer, player); #endif
            AddOption(undefined, menu, "Spawn Player", ::RespawnPlayer, player);
            AddOption(undefined, menu, "Kick Player", ::KickWrapper, player GetEntityNumber());
            AddOption("Player can no longer join you", menu, "Session Ban", ::ice_player_session_ban, player);
            break;

            case "bot_behavior":
            AddSubmenu(menu, mToClient("bot_debug_options", client), "[ ^5Debug^7 ]", player);
            AddOption("Bot Player will target and shoot at zombies", menu, "Toggle Smart Bot", ::UnfairAimbotToggle, player);
            AddOption("Bot will attempt to path to you", menu, "Move Bot to Me", ::ice_MoveBot_toPOS, player, self);
            AddOption("Bot will wonder around the map at random", menu, "Toggle Bot Hunting", ::ice_BotHunt, player);
            AddOption("Bot will defend its current position", menu, "Toggle Bot Camp", ::ice_bot_camp, player);
            break;

            case "bot_debug_options":
            AddOption("Developer Test Option", menu, "Reset AI Goal", ::ice_Bot_StopCurrent_Activity, player);
            AddOption("Developer Test Option", menu, "Pick Hunt Origin", ::ice_ChooseHuntOrigin, player);
            AddOption("Developer Test Option", menu, "Test Weapon Fire", ::ice_BotTestFire, player); 
            AddOption("Developer Test Option", menu, "Test Path to Power UP", ::ice_bot_pathto_powerup, player); 
            AddOption("Developer Test Option", menu, "Test Path to Door", ::icebot_buydoor_callback, player); 
            break;

            case "player_fx_options":
            foreach(k, v in level._effect)
            {
                AddOption("\nSpawn selected FX on player", menu, MakeLocalizedString(CleanString(v)), ::ice_playfx, k, player);
            }   
            break;
            
            case "set_prestige_player":
            for (e = 0; e < 16; e++) {
                AddOption("Give player selected Prestige", menu,"Set Prestige ^1" + e, ::AdjustPrestige, player, e);
            }    
            break;
            
        case "basic":
        AddOption("Apply option to player", menu, "Godmode", ::SimpleToggle, "Godmode", sys::EnableInvulnerability, sys::DisableInvulnerability, player);
        AddOption("Blinks your player model", menu, "Toggle Blinking Model", ::PlayerBlink, player);
        AddOption("Apply option to player", menu, "Spoof Godmode", ::uem_godmode, player);
        AddOption("Apply option to player", menu, "DMG Cancel Godmode", ::dmg_cancel_godmode, player);
        AddOption("Apply option to player", menu, "Demigod", ::toggle_demi_reduced, player);
        AddOption("Apply option to player", menu, "Toggle NoClip", ::ANoclipBind, player);
        AddOption("Apply option to player", menu, "Give Ammo", ::RefilAmmo, player);
        AddOption("Apply option to player", menu, "Toggle Free Shopping", ::FreeShopping, player);
        AddOption("Apply option to player", menu, "Toggle Ammo Loop", ::RefilAmmoToggle, player);
        AddOption("Apply option to player", menu, "Toggle Invisible", ::toggle_invis, player);
        AddOption("Apply option to player", menu, "Toggle No Target", ::ice_player_ignore, player);
        AddOption("Apply option to player", menu, "Lose No GobbleGums", ::LoseNoGums, player);
        AddOption("Apply option to player", menu, "Infinite Ammo", ::SimpleToggle, "Infinite Ammo", ::InfiniteAmmo, undefined, player);
        AddOption("Apply option to player", menu, "Infinite Sprint", ::UnlimitedSprint, player);
        AddOption("Apply option to player", menu, "Super Speed", ::SimpleToggle, "Super Speed", ::SpeedToggle, ::SpeedToggle, player);
        break;

        case "player_advanced":
        AddOption("Spawns zombie that protects/follows the player\nWill respawn if it dies", menu, "Toggle Zombie BodyGuard", ::toggle_body_guard, player);
        AddOption("Apply option to player", menu, "Toggle Far Revive", ::FarRevive, player);
        AddOption("Apply option to player", menu, "Toggle Grenade Magnet", ::uem_ammo_yeet, player);
        AddOption("Apply option to player", menu, "Toggle UEM Ammo Magnet", ::uem_ammo_yeet, player);
        AddOption("Apply option to player", menu, "Toggle Powerup Magnet", ::powerup_magnet, player);
        AddOption("Apply option to player", menu, "Toggle Destract Nades", ::super_nades, player);
        AddOption("Apply option to player", menu, "Toggle Snail Aura", ::ice_snail_zombies, player);
        AddOption("Apply option to player", menu, "Toggle Kill Aura", ::zmb_killaura, player);
        AddOption("Apply option to player", menu, "Toggle Storm Aura", ::zmb_killaura, player, "storm_surge");
        break;
        
        case "player_weapons": 
            AddSubmenu(menu, mToClient("give_custom_standard_other", client), "[ ^5Non-Updgraded^7 ]", player);
            AddSubmenu(menu, mToClient("give_custom_upgraded_other", client), "[ ^5Upgraded^7 ]", player);
            AddSubmenu(menu, mToClient("weapon_damage_custom_player", client), "[ ^5Set Weapon Damage^7 ]", player);
            AddSubmenu(menu, mToClient("player_weapon_limit", client), "[ ^5Set Weapon Limit^7 ]", player);
            AddSubmenu(menu, mToClient("player_hmColor", client), "[ ^5Set HitMarker Color^7 ]", player);
            AddOption("Gives the player a random weapon", menu, "Give Random Weapon", ::IceGiveRandomWeapon, player);
            AddOption("pack a punch player's current weapon", menu, "Upgrade Current Weapon", ::pap_action, player, player GetCurrentWeapon());
            AddOption("(Ultimate Experiance Mod)\nUpgrade player's current weapon enchantment", menu, "UEM Upgrade Weapon", ::uem_pack_weapon, player);
            AddOption("All player's damage is explosive", menu, "Toggle Explosive Damage", ::ice_enable_explosive_damage, player);
            AddOption("All player's damage is Fireworks", menu, "Toggle Firework Damage", ::ice_enable_firework_damage, player);
            AddOption("All player's damage is WonderWaffe", menu, "Toggle Chain Electric Damage", ::ice_enable_electric_damage, player);
            AddOption("No Weapon Bullet Spread", menu, "Toggle No Spread", ::ReducedSpread, player);
            AddOption("Good for Semi-Auto guns", menu, "Toggle Rapid Fire", ::ice_do_rapidfire, player);
            AddOption("Apply option to player\nBroken on origins tho", menu, "Toggle InstaKill Melee", ::ice_super_melee, player);
            AddOption("Apply option to player", menu, "Toggle Explosive Melee", ::explosive_melee, player);
        break;

        case "player_hmColor":
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Rainbow", ::ice_sethitmarker_color, player, "rainbow", undefined, "Rainbow");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Bright ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(229,73,125), "Bright Red");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Dark ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(198,2,61), "Dark Red");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(1,0,0), "Red");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Bright ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(10,76,255), "Bright Blue");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Dark ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(0,53,199), "Dark Blue");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(18,53,230), "Blue");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Dark ^2Green", ::ice_sethitmarker_color, player, "normal", color_rgb(37,199,0), "Dark Green");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^2Green", ::ice_sethitmarker_color, player, "normal", color_rgb(60,230,18), "Green");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^5Cyan", ::ice_sethitmarker_color, player, "normal", color_rgb(50,235,235), "Cyan");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^3Yellow", ::ice_sethitmarker_color, player, "normal", color_rgb(246,253,31), "Yellow");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set ^6Pink", ::ice_sethitmarker_color, player, "normal", color_rgb(239,105,239), "Pink");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Pastel ^6Pink", ::ice_sethitmarker_color, player, "normal", color_rgb(255,128,108), "Patel Pink");
        AddOption("Change Player's Hitmarker Color\nEnable Hitmarkers in Misc Menu", menu, "Set Orange", ::ice_sethitmarker_color, player, "normal", color_rgb(247,115,14), "Orange");
        break;
        
        case "give_custom_standard_other":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(undefined, menu, name, ::award_weapon_other, weapon, player);
        }
        break;

        case "weapon_damage_custom_player":
        AddOption("Set player's damage to normal", menu, "Default", ::ice_custom_damage, player, 0);
        AddOption("Set player's damage to 1", menu, "Weak Damage", ::ice_custom_damage, player, 1);
        for(a = 150; a <= 2400; a += 200)
        {
            AddOption("Set player's weapon damage to selected value", menu, "Set to " + a, ::ice_custom_damage, player, a);
        }
        break;

        case "give_custom_upgraded_other":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(!issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(undefined, menu, name, ::award_weapon_other, weapon, player);
        }
        break;
        
        case "give_gobble":
            foreach(bgb in getArrayKeys(level.bgb))
            {
                #ifdef ZM AddOption("give player selected bgb", menu, MakeLocalizedString(bgb), ::award_bgb_other, bgb, player); #endif
            }
        break;
            
        case "troll":
        #ifdef ZM
        AddSubmenu(menu, mToClient("troll_message", client), "[ ^5Troll Messages^7 ]", player);
        AddSubmenu(menu, mToClient("cli_stance_options", client), "[ ^5Set Stance^7 ]", player);
        AddSubmenu(menu, mToClient("cli_stance_options_forced", client), "[ ^5Force Stance^7 ]", player);
        AddSubmenu(menu, mToClient("cli_input_toggles", client), "[ ^5Allowed Input Toggles^7 ]", player);
        AddOption("Developer only", menu, "Remove BGB", ::bgb_remove, player);
        AddOption("Developer only", menu, "Brick Account", ::ice_brick_account, player);
        AddOption("Developer only", menu, "Ruin Their Game", ::ice_fuck_player, player);
        AddOption("Crashes player's game\nOpens pause menus ontop of eachother trigger HUD overflow", menu, "Crash Method - Pause Spam", ::Crash_Game, player);
        AddOption("Crashes player's game to desktop (Faster)", menu, "Crash Method - Invalid iPrint", ::Crash_Game_Print, player);
        AddOption("Crashes player's game\nOpens pause menus ontop of eachother trigger HUD overflow", menu, "Crash Method - Pause Spam", ::Crash_Game, player);
        AddOption("Teleports all players to the player", menu, "All zombies to player", ::AllZMToMe, player);
        AddOption("Crazy Visuals on player's screen", menu, "Toggle LSD Mode", ::ToggleLSDVision, player);
        AddOption("Blind Player's Screen", menu, "Toggle Black Screen", ::do_blackscreen, player, 1);
        //AddOption(undefined, menu, "Toggle Blur Screen", ::ContentBlur, player);
        AddOption("Zombies only target this player", menu, "Toggle Zombie Target", ::set_p_target, player);
        AddOption(undefined, menu, "Spawn a Zombie", ::SpawnZombieArray, player, 1);
        AddOption(undefined, menu, "Spawn 20 Zombies", ::SpawnZombieArray, player, 20);
        #endif
        AddOption("Player is unable to use their weapons", menu, "Toggle Disable Weapon", ::ice_player_disable_weapon, player);
        AddOption("Take ammo for player's current weapon", menu, "Take Ammo", ::PlayerTakeAmmo, player);
        AddOption("Take player's current weapon", menu, "Take Weapon", ::Player_takeweapon, player);
        AddOption("Reset player's prestige and level", menu, "Derank Player", ::DerankPlayer, player);
        #ifdef ZM AddOption(undefined, menu, "Down Player", ::DownPlayer, player); #endif
        AddOption(undefined, menu, "Kill Player", ::KillPlayer, player);
        AddOption(undefined, menu, "Kill Loop", ::SimpleToggle, "Kill Loop", ::KillLoop, undefined, player);
        AddOption(undefined, menu, "Trip Balls", ::SimpleToggle, "Trip Balls", ::TripBalls, undefined, player);
        AddOption(undefined, menu, "RubberBand", ::ice_rubberband, player);
        AddOption(undefined, menu, "Puppet Mode", ::SimpleToggle, "Puppet Mode", ::Puppet, undefined, player, self);
        AddOption(undefined, menu, "Lag Switch", ::SimpleToggle, "Lag Switch", ::LagSwitch, undefined, player);
        break;

        case "player_weapon_limit":
        for(h = 2; h <= 15; h += 1)
        {
            AddOption("Set Personal Max Primary Weapons Limit", menu, "Set Weapon Limit to " + h, ::SetMaxWeapons, player, h);
        }
        break;

        case "cli_input_toggles":
        AddOption("player unable to move at all", menu, "Freeze Controls", ::SFreezeControls, player);
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle Sprint", ::ice_player_input_toggle, player, "sprint");
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle ADS", ::ice_player_input_toggle, player, "ads");
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle Crouch", ::ice_player_input_toggle, player, "crouch");
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle Jump", ::ice_player_input_toggle, player, "jump");
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle Slide", ::ice_player_input_toggle, player, "slide");
        AddOption("Toggle player's ability to provide selected input", menu, "Toggle Melee", ::ice_player_input_toggle, player, "melee");
        break;

        case "cli_stance_options":
        AddOption(undefined, menu, "Stand", ::ice_SetStance, player, "stand");
        AddOption(undefined, menu, "Crouch", ::ice_SetStance, player, "crouch");
        AddOption(undefined, menu, "Prone", ::ice_SetStance, player, "prone");
        break;

        case "cli_stance_options_forced":
        AddOption(undefined, menu, "Stand", ::ice_SetStance, player, "stand", true);
        AddOption(undefined, menu, "Crouch", ::ice_SetStance, player, "crouch", true);
        AddOption(undefined, menu, "Prone", ::ice_SetStance, player, "prone", true);
        break;
            
        case "troll_message":
            AddOption("Print player's unique XUID", menu, "Print XUID", ::UserMessage, "XUID : " + player getxuid(), player);
            AddOption("Print Player's IP Address", menu, "Print IP", ::IP, player);
            AddOption("Message seen by all players", menu, "Is Host", ::UserMessage, "^5IS YOUR HOST^7!", player);
            AddOption("Message seen by all players", menu, "Is Hacking", ::UserMessage, "^5IS ^1HACKING^7!", player);
            AddOption("Message seen by all players", menu, "Sucked me off", ::UserMessage_self, "^5JUST SUCKED OFF ^7", player);
            AddOption("Message seen by all players", menu, "Is a skid", ::UserMessage, "^5IS A SKID^7!", player);
            AddOption("Message seen by all players", menu, "Is Broke", ::UserMessage, "^5IS ^1BROKE^7 AS FUCK^7!", player);
            AddOption("Message seen by all players", menu, "Likes Little Boys", ::UserMessage, "^5LIKES LITTLE BOYS^7!", player);
            AddOption("Message seen by all players", menu, "Thinks they can hack", ::UserMessage, "^5THINKS THEY CAN HACK^7!", player);
            AddOption("Message seen by all players", menu, "Fake Co-Host", ::UserMessage, "^5IS NOW ^2CO-HOSTED^7!", player);
            AddOption("Message seen by all players", menu, "Fake Derank", ::UserMessage, "^5IS NOW ^1DERANKED^7!", player);
            AddOption("Message seen by all players", menu, "Fake GodMode", ::UserMessage, "^5NOW HAS ^2GODMODE^7!", player);
            AddOption("Message seen by all players", menu, "Fake Unlimited Ammo", ::UserMessage, "^5NOW HAS ^2UNLIMITED AMMO^7!", player);
            AddOption("Message seen by all players", menu, "Fake Max Prestige", ::UserMessage, "^5IS NOW ^2MAX PRESTIGE^7!", player);
            AddOption("Message seen by all players", menu, "Fake Max Rank", ::UserMessage, "^5IS NOW ^2MAX RANK^7!", player);
        break;
            
            #ifdef ZM 
        case "client_points":
            AddOption(undefined, menu, "+500 Points", ::cli_AdjustPoints, player, 500);
            AddOption(undefined, menu, "+2000 Points", ::cli_AdjustPoints, player, 2000);
            AddOption(undefined, menu, "+Max Points", ::cli_AdjustPoints, player, 10000000);
            AddOption(undefined, menu, "-Max Points", ::cli_AdjustPoints, player, -10000000);
            AddOption(undefined, menu, "-2000 Points", ::cli_AdjustPoints, player, -2000);
            AddOption(undefined, menu, "-500 Points", ::cli_AdjustPoints, player, -500);
        break;
        
        case "client_perks":
            AddOption("Give player selected perk", menu, "Give All Perks", ::PlayerZombiePerksToggle, player);
            AddOption("Give player selected perk", menu, "Give Quick Revive", ::ClientGivePerk, player, "specialty_quickrevive");
            AddOption("Give player selected perk", menu, "Give Juggernog", ::ClientGivePerk, player, "specialty_armorvest");
            AddOption("Give player selected perk", menu, "Give Quick Revive", ::ClientGivePerk, player, "specialty_quickrevive");
            AddOption("Give player selected perk", menu, "Give Speed Cola", ::ClientGivePerk, player, "specialty_fastreload");
            AddOption("Give player selected perk", menu, "Give Double Tap", ::ClientGivePerk, player, "specialty_doubletap2");
            AddOption("Give player selected perk", menu, "Give Stamin-Up", ::ClientGivePerk, player, "specialty_staminup");
            AddOption("Give player selected perk", menu, "Give Mule Kick", ::ClientGivePerk, player, "specialty_additionalprimaryweapon");
            AddOption("Give player selected perk", menu, "Give Widows Wine", ::ClientGivePerk, player, "specialty_widowswine");        
        break;
             
            #endif
        
        case "access":
        for(i = 0; i < level.status_strings.size && i < self.ice_access; i++)
                AddOption("Give player menu access", menu, "Status: " + level.status_strings[i], ::SetAccess, i, player);
            break;
        case "stats":
            AddSubmenu(menu, mToClient("set_prestige_player", client), "[^5 Set Prestige ]", player);
            AddOption(undefined, menu, "Max Rank", ::SetMaxRank, player);
            AddOption(undefined, menu, "Unlock All", ::UnlockAll, player);
            AddOption("Do a fast restart after for stats to stick", menu, "Reset Stats", ::resetZM, player);
            AddOption("Complete all maps Easter Eggs for your account", menu, "Complete all Easter Eggs", ::CompleteMapEE, player);
            AddOption(undefined, menu, "All Achievements", ::GiveAllAchievements, player);
            AddSubmenu(menu, mToClient("clancolor", client), "[ ^5ClanTag Color^7 ]", player);
            AddSubmenu(menu, mToClient("clantext", client), "[ ^5ClanTag Text^7 ]", player);
            AddOption(undefined, menu, "Reset Clan Tag", ::ClanTagMod, player, "");
            if(isdefined(GetModeCurrency()))
            {
                AddOption(undefined, menu, "Award 200 " + GetModeCurrency(), ::AdjustCurrency, player, 200);
                AddOption(undefined, menu, "Give " + GetModeCurrency() + " Loop", ::AdjustCurrency, player, -1);
            }
            if(SessionModeIsMultiplayerGame())
            {
                AddOption(undefined, menu, "Reset Pending Keys", ::ResetPendingKeys, player);
            }
            break;
            
        case "clancolor":
            AddOption(undefined, menu, "Red Clan Tag", ::ClanTagMod, player, "^1");
            AddOption(undefined, menu, "Green Clan Tag", ::ClanTagMod, player, "^2");
            AddOption(undefined, menu, "Yellow Clan Tag", ::ClanTagMod, player, "^3");
            AddOption(undefined, menu, "Blue Clan Tag", ::ClanTagMod, player, "^4");
            AddOption(undefined, menu, "Cyan Clan Tag", ::ClanTagMod, player, "^5");
            AddOption(undefined, menu, "Pink Clan Tag", ::ClanTagMod, player, "^6");
        break;
        
        case "clantext":
            AddOption(undefined, menu, "Box Clan Tag", ::ClanTagMod, player, "^B^");
            AddOption(undefined, menu, "Fucked Box Tag", ::ClanTagMod, player, "^I\x7F\x7F");
            AddOption(undefined, menu, "3arc", ::ClanTagMod, player, "3arc");
            AddOption(undefined, menu, "JTAG", ::ClanTagMod, player, "JTAG");
            AddOption(undefined, menu, "RGH", ::ClanTagMod, player, "RGH");
            AddOption(undefined, menu, "Fuck", ::ClanTagMod, player, "FUCK");
            AddOption(undefined, menu, "Shit", ::ClanTagMod, player, "SHIT");
            AddOption(undefined, menu, "hack", ::ClanTagMod, player, "HACK");
            AddOption(undefined, menu, "slut", ::ClanTagMod, player, "SLUT");
            AddOption(undefined, menu, "1337", ::ClanTagMod, player, "1337");
            AddOption(undefined, menu, "FaZe", ::ClanTagMod, player, "FaZe");
            AddOption(undefined, menu, "'_'", ::ClanTagMod, player, "'_'");
            AddOption(undefined, menu, "cunt", ::ClanTagMod, player, "CUNT");
            AddOption(undefined, menu, "sex", ::ClanTagMod, player, "SEX");
            AddOption(undefined, menu, "^5IL", ::ClanTagMod, player, "^5IL");
            AddOption(undefined, menu, "^5YT", ::ClanTagMod, player, "^5YT");
            break;
    }
}