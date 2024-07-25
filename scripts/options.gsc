precacheoptions()
{
    AddMenu("none", "main", "^5ICEBREAKER V4");
    
    if(!isdefined(self.submenu) || self.submenu == "none")
        return;
        
    menuId = self GetMenu().i;
    thread precacheoptions2();
    thread precacheoptions3();
    switch(menuId)
    {
        case "main":
        AddOption(menuId, "^5 Move While Open", ::MoveWithMenu);
        AddSubmenu(menuId, "personal", "[ ^5Personal Options^7 ]", undefined, 1);
        AddSubmenu(menuId, "weapons", "[ ^5Weapons Menu^7 ]", undefined, 1);
        AddSubmenu(menuId, "messages", "[ ^5Message Menu^7 ]", undefined, 3);
        AddSubmenu(menuId, "zombies", "[ ^5Zombie Options^7 ]", undefined, 2); 
        AddSubmenu(menuId, "power_ups_personal", "[ ^5PowerUp Options^7 ]", undefined, 2);
        AddSubmenu(menuId, "misc", "[ ^5Misc Options^7 ]", undefined, 3);
        AddSubmenu(menuId, "map_options", "[ ^5Map Options^7 ]", undefined, 3);
        AddSubmenu(menuId, "menu_options", "[ ^5Menu Options^7 ]", undefined, 1);
        AddSubmenu(menuId, "hostmenu", "[ ^5Host Menu^7 ]", undefined, 4);
        break;

        case "personal":
        AddSubmenu(menuId, "quickmods", "[ ^5Quick Mods^7 ]");
        AddSubmenu(menuId, "basicpersonal", "[ ^5Basic Options^7 ]");
        AddSubmenu(menuId, "action_protections", "[ ^5Protections^7 ]");
        AddSubmenu(menuId, "anti_detect_personal", "[ ^5Anti-Detections^7 ]");
        AddSubmenu(menuId, "set_health", "[ ^5Set Max Health^7 ]");
        AddSubmenu(menuId, "teleport", "[ ^5Teleport^7 ]", undefined, 2);
        AddSubmenu(menuId, "fovpersonal", "[ ^5FOV Options^7 ]", undefined, 4);
        AddSubmenu(menuId, "statspersonal", "[ ^5Stats Options^7 ]");
        AddSubmenu(menuId, "aimbot", "[ ^5Aimbot Options^7 ]");
        #ifdef ZM AddSubmenu(menuId, "give_points", "[ ^5Score Options^7 ]"); #endif
        #ifdef ZM AddSubmenu(menuId, "perks", "[ ^5Perk Options^7 ]", undefined, 2); #endif
        #ifdef ZM AddSubmenu(menuId, "give_gums", "[ ^5Give Gobblegum^7 ]"); #endif
        AddSubmenu(menuId, "dev_startups", "[ ^5Dev Starter Packs^7 ]");
        break;

        case "dev_startups":
        AddOption(menuId, "Pub Startup", ::do_starter_pack);
        break;

        case "set_points_mult":
        AddOption(menuId, "Reset Points Mult", ::Do_PointsMult, 2);
        for(h = 50; h <= 2000; h += 50)
        {
            AddOption(menuId, "Set Point Multiplier to " + h, ::Do_PointsMult, 1, h);
        }
        break;

        case "set_health":
        for(h = 100; h <= 2000; h += 100)
        {
            opname = (h == 100 ?  "Reset Health" : "Set Health to " + h);
            AddOption(menuId, opname, ::do_sethealth, h);
        }
        break;
        
        case "map_options":
        if(level.script == "zm_zod") { AddSubmenu(menuId, "soe_options", "[ ^5Shadows of Evil^7 ]", undefined, 3); }
        if(level.script == "zm_tomb") { AddSubmenu(menuId, "origins_options", "[ ^5Origins^7 ]", undefined, 3); }
        if(level.script == "zm_moon") { AddSubmenu(menuId, "moon_options", "[ ^5Moon^7 ]", undefined, 3); }
        if(level.script == "zm_cosmodrome") { AddSubmenu(menuId, "cosmodrome_options", "[ ^5Acsension^7 ]", undefined, 3); }
        if(level.script == "zm_asylum") { AddSubmenu(menuId, "zm_asylum_options", "[ ^5Verruckt^7 ]", undefined, 3); }
        if(level.script == "zm_theater") { AddSubmenu(menuId, "zm_theater_options", "[ ^5Kino Der Toten^7 ]", undefined, 3); }
        if(level.script == "zm_irondragon") { AddSubmenu(menuId, "zm_castle_options", "[ ^5Iron Dragon^7 ]", undefined, 3); }
        if(level.script == "zm_castle") { AddSubmenu(menuId, "zm_castle_options", "[ ^5Der Eisendrache^7 ]", undefined, 3); }
        AddSubmenu(menuId, "map_change", "[ ^5Change Map^7 ]", undefined, 4); 
        AddSubmenu(menuId, "map_tweaks", "[ ^5Tweakables^7 ]", undefined, 3); 
        AddSubmenu(menuId, "map_freestuff", "[ ^5Free Buys^7 ]", undefined, 3); 
        AddSubmenu(menuId, "map_progress", "[ ^5Map Progress^7 ]", undefined, 3);
        AddSubmenu(menuId, "map_special_rounds", "[ ^5Toggle Special Rounds^7 ]", undefined, 3); 
        AddSubmenu(menuId, "dog_rounds", "[ ^5Dog Round Options^7 ]", undefined, 3); 
        AddSubmenu(menuId, "mystery_box", "[ ^5Mystery Box Options^7 ]", undefined, 3);
        AddOption(menuId, "Delete All Window Barriers", ::ice_del_all_zbarriers);
        AddOption(menuId, "Print Origin", ::print_origin, self);
        AddOption(menuId, "Print Level", ::Print_level);
        AddOption(menuId, "Toggle Fog", ::FogSlide);
        AddOption(menuId, "Toggle Sky Rotation", ::rotsky);
        break;

        case "map_freestuff":
        AddOption(menuId, "Make Everything Free", ::ice_map_unlock_and_free);
        AddOption(menuId, "Free bgb Machine", ::ice_free_bgb_machine);
        AddOption(menuId, "Free MysteryBox", ::ChangeBoxPrice, 0);
        AddOption(menuId, "Free Pack-a-Punch", ::pap_settings, 1, 0);
        AddOption(menuId, "Free Traps", ::free_traps);
        AddOption(menuId, "Free AutoTurret Traps", ::ice_free_autoturret_traps);
        AddOption(menuId, "Free WonderFiz", ::ice_free_random_perk_machine, 0);
        AddOption(menuId, "Toggle Free Wall Buys", ::free_wallbuys);
        AddOption(menuId, "Toggle Free Perks", ::free_perk_machines);
        break;

        case "map_tweaks":
        AddSubmenu(menuId, "set_points_mult", "[ ^5Set Points Multiplier^7 ]", undefined, 2);
        AddSubmenu(menuId, "dvar_player_lastStandBleedoutTime", "[ ^5LastStand BleedoutTime^7 ]", undefined, 2);
        AddSubmenu(menuId, "dvar_purchase_perks", "[ ^5Set Perk Limit^7 ]", undefined, 2);
        AddSubmenu(menuId, "pap_options_timeout", "[ ^5PAP Time to Grab^7 ]", undefined, 3); 
        AddSubmenu(menuId, "debris_price", "[ ^5Set Door Prices^7 ]", undefined, 3); 
        AddSubmenu(menuId, "pap_set_price", "[ ^5Set PAP Price^7 ]", undefined, 3); 
        AddSubmenu(menuId, "wonderfiz_set_price", "[ ^5Set WonderFiz Price^7 ]", undefined, 3); 
        AddSubmenu(menuId, "teleporter_cost", "[ ^5Set Teleporter Price^7 ]", undefined, 3); 
        break;

        case "dog_rounds":
        AddOption(menuId, "Auto-Skip Dog Rounds", ::ice_skip_dogs);
        AddOption(menuId, "Trigger Dog Round", ::ice_trigger_dog_round);
        AddOption(menuId, "Print Next Dog Round", ::ice_print_next_doground);
        break;

        case "map_special_rounds":
        AddOption(menuId, "Toggle Wasp Rounds (SOE)", ::disable_special_round, "wasp");
        AddOption(menuId, "Toggle Raps Rounds (SOE)", ::disable_special_round, "raps");
        AddOption(menuId, "Toggle Dog Rounds (Theater)", ::disable_special_round, "dog");
        AddOption(menuId, "Toggle Monkey Rounds (Ascension)", ::disable_special_round, "monkey");
        AddOption(menuId, "Toggle Panzer Rounds (Origins)", ::disable_special_round, "mechz");
        AddOption(menuId, "Toggle Astro Rounds", ::disable_special_round, "mechz");
        AddOption(menuId, "Toggle Sentinel Rounds (Gorod Krovi)", ::disable_special_round, "sentinel");
        AddOption(menuId, "Toggle Mangler Rounds", ::disable_special_round, "mangler");
        break;

        case "map_progress":
        AddOption(menuId, "Link Teleporter", ::theater_link_tp);
        AddOption(menuId, "Give all Buildables", ::giveallbuildable);
        AddOption(menuId, "Collect All Parts", ::CollectParts);
        AddOption(menuId, "Open All Doors", ::OpenTheDoors);
        AddOption(menuId, "Open All Debris", ::OpenAllDebris);
        AddOption(menuId, "Turn On Power", ::AllPower);
        AddOption(menuId,"Enable Solo Easter Egg", ::SoloEE, self);
        break;
        
        case "pap_options_timeout":
        for(h = 0; h <= 300; h += 10)
        {
            AddOption(menuId, "Set to " + h, ::pap_settings, 3, h);
        }
        break;
        
        case "origins_options":
        AddSubmenu(menuId, "origin_perk_tp", "[ ^5TP to Perks^7 ]", undefined, 3);
        AddSubmenu(menuId, "origin_staffs_", "[ ^5Give Staffs^7 ]", undefined, 3);
        AddSubmenu(menuId, "origin_staffs_upgraded", "[ ^5Give Staffs Upgraded^7 ]", undefined, 3);
        AddSubmenu(menuId, "origin_ee_steps", "[ ^5EE Steps^7 ]", undefined, 3);
        AddSubmenu(menuId, "origin_crystals", "[ ^5Give Crystals^7 ]", undefined, 3);
        AddSubmenu(menuId, "tomb_sounds", "[ ^5Play Sounds^7 ]", undefined, 3);
        AddSubmenu(menuId, "tomb_wheather", "[ ^5Set Weather^7 ]", undefined, 3);
        AddOption(menuId, "Give Maxis Drone", ::givewonder, "equip_dieseldrone");
        AddOption(menuId, "Toggle No Mud Slow", ::do_no_mud_slow);
        AddOption(menuId, "Turn On Generators", ::tomb_all_gen_on);
        AddOption(menuId, "Give Shovel", ::give_shovel_player, 0, self);
        AddOption(menuId, "One Inch Punch", ::givewonderNoTake, "one_inch_punch_upgraded");
        break;

        case "tomb_wheather":
        AddOption(menuId, "Set Snow", ::tomb_set_weather, "snow");
        AddOption(menuId, "Set Rain", ::tomb_set_weather, "rain");
        AddOption(menuId, "Set Clear", ::tomb_set_weather, "clear");
        break;

        case "origin_perk_tp":
        AddOption(menuId, "Juggernog", ::ice_SetOrigin, self, (2329.12, -144.6, 139.5)); //
        AddOption(menuId, "Quick Revive", ::ice_SetOrigin, self, (2360.13, 5008.34, -303.8)); //
        AddOption(menuId, "Mule Kick", ::ice_SetOrigin, self, (-2.8, -426, -493.9)); //
        AddOption(menuId, "Speed Cola", ::ice_SetOrigin, self, (883.6, 3217.6, -170.7)); //
        AddOption(menuId, "Stamin-Up", ::ice_SetOrigin, self, (-2437.53, 49, 233.5)); //
        break;

        case "origin_crystals":
        AddOption(menuId, "Fire Crystal", ::tomb_pickup_crystal, "Fire");
        AddOption(menuId, "Air Crystal", ::tomb_pickup_crystal, "Air");
        AddOption(menuId, "Lightning Crystal", ::tomb_pickup_crystal, "Lightning");
        AddOption(menuId, "Ice Crystal", ::tomb_pickup_crystal, "Water");
        break;

        case "blackjack":
        AddOption(menuId, "Open Game", ::BlackJack, 0, 0);
        AddOption(menuId, "Close Game", ::BlackJack, 1, 0);
        AddOption(menuId, "Cash Out", ::BlackJack, 6, 0);
        AddOption(menuId, "Start Game", ::BlackJack, 3, 0);
        AddOption(menuId, "Hit", ::BlackJack, 4, 0);
        AddOption(menuId, "Stand", ::BlackJack, 5, 0);
        AddOption(menuId, "Surrender", ::BlackJack, 4, 1);
        AddOption(menuId, "Double Down", ::BlackJack, 4, 2);
        AddSubmenu(menuId, "blackjack_pos", "[ ^5Change Position^7 ]");
        AddSubmenu(menuId, "blackjack_betval", "[ ^5Change Bet Amount^7 ]");
        AddSubmenu(menuId, "blackjack_debug", "[ ^5BlackJack Debug^7 ]");
        break;

        case "blackjack_debug":
        AddOption(menuId, "Debug RestartGame", ::BlackJack, 9, 0);
        AddOption(menuId, "Add Bet val to Money", ::BlackJack, 9, 1);
        AddOption(menuId, "Add 1000 to Money", ::BlackJack, 9, 5);
        AddOption(menuId, "Unset BankRupt", ::BlackJack, 9, 2);
        AddOption(menuId, "Debug Win", ::BlackJack, 9, 3);
        AddOption(menuId, "Debug Lose", ::BlackJack, 9, 4);
        break;

        case "blackjack_pos":
        AddOption(menuId, "Move Right", ::BlackJack, 7, 0);
        AddOption(menuId, "Move Left", ::BlackJack, 7, 1);
        AddOption(menuId, "Move Up", ::BlackJack, 7, 2);
        AddOption(menuId, "Move Down", ::BlackJack, 7, 3);
        break;

        case "blackjack_betval":
        for(b = 0; b <= 2000; b += 100)
        {
            int = (b == 0 ? 50 : b);
            AddOption(menuId, "Bet " + int, ::BlackJack, 2, b);
        }
        break;

        case "mini_games":
        AddSubmenu(menuId, "blackjack", "[ ^5BlackJack Mini Game^7 ]");
        AddSubmenu(menuId, "dice_roll", "[ ^5Dice Mini Game^7 ]");
        AddOption(menuId, "Start Gun Game", ::gungame_init);
        break;
        
        case "menu_options":
        AddSubmenu(menuId, "edit_keybinds", "[ ^5Edit Quick Binds^7 ]");
        AddSubmenu(menuId, "mini_games", "[ ^5Mini Games^7 ]");
        AddSubmenu(menuId, "draw_crosshair", "[ ^5Custom Crosshair^7 ]");
        AddSubmenu(menuId, "menu_color", "[ ^5Menu Color^7 ]");
        AddSubmenu(menuId, "menu_alpha", "[ ^5Menu Alpha^7 ]");
        AddSubmenu(menuId, "menu_pos", "[ ^5Menu Position^7 ]");
        AddSubmenu(menuId, "background_color", "[ ^5Background Color^7 ]");
        AddSubmenu(menuId, "background_alpha", "[ ^5Background Alpha^7 ]");
        AddSubmenu(menuId, "save_menu_config", "[ ^5Save Menu States^7 ]");
        AddSubmenu(menuId, "menu_when_open", "[ ^5When-Open Options^7 ]");
        AddOption(menuId, "Toggle Quick Binds", ::toggle_bind_listener);
        AddOption(menuId, "Toggle LUI Alerts", ::do_lui_toggle);
        AddOption(menuId, "Toggle Invert Scrolling", ::SetMenuInverted);
        AddOption(menuId, "Toggle Event Notifications", ::ToggleHostNotivs);
        AddOption(menuId, "Toggle DoF Info", ::DoFInfo);
        break;

        case "menu_when_open":
        AddOption(menuId, "HealthSpoof when-open Toggle", ::Toggle_Menu_HealthSpoof);
        AddOption(menuId, "NoTarget when-open Toggle", ::Menu_Notarget);
        AddOption(menuId, "Freeze Controls when-open Toggle", ::Menu_Freeze_Controls);
        AddOption(menuId, "Toggle Minimize Menu", ::Toggle_Minimization);
        AddOption(menuId, "Menu Instructions/Tips Toggle", ::Menu_Instructions);
        AddOption(menuId, "UI Hide when-open Toggle", ::Menu_Hide_UI);
        break;
        
        case "draw_crosshair":
        AddOption(menuId, "Toggle Crosshair", ::crosshair, 1, 0);
        AddSubmenu(menuId, "crosshair_color", "[ ^5Crosshair Color^7 ]");
        AddSubmenu(menuId, "crosshair_length", "[ ^5Crosshair Size^7 ]");
        break;
        
        case "crosshair_length":
        AddOption(menuId, "Length ++", ::crosshair, 3, 0);
        AddOption(menuId, "Length --", ::crosshair, 3, 1);
        AddOption(menuId, "Thickness ++", ::crosshair, 4, 0);
        AddOption(menuId, "Thickness --", ::crosshair, 4, 1);
        break;

        case "menu_alpha":
        AddOption(menuId, "Reset Alpha", ::SetMenuAlpha, 0);
        AddOption(menuId, "Alpha ++", ::SetMenuAlpha, 1);
        AddOption(menuId, "Alpha --", ::SetMenuAlpha, 2);
        break;

        case "background_alpha":
        AddOption(menuId, "Reset Alpha", ::SetBackGroundAlpha, 2, 0);
        AddOption(menuId, "Alpha ++", ::SetBackGroundAlpha, 0, 0);
        AddOption(menuId, "Alpha --", ::SetBackGroundAlpha, 1, 0);
        break; 

        case "quick_pos":
        AddOption(menuId, "Reset Position", ::MoveQuickOffset, 0);
        AddOption(menuId, "Move Left", ::MoveQuickOffset, 1);
        AddOption(menuId, "Move Right", ::MoveQuickOffset, 2);
        AddOption(menuId, "Move Up", ::MoveQuickOffset, 3);
        AddOption(menuId, "Move Down", ::MoveQuickOffset, 4);
        break;

        case "menu_pos":
        AddOption(menuId, "Reset Position", ::MoveMenuOffset, 0);
        AddOption(menuId, "Move Left", ::MoveMenuOffset, 1);
        AddOption(menuId, "Move Right", ::MoveMenuOffset, 2);
        AddOption(menuId, "Move Up", ::MoveMenuOffset, 3);
        AddOption(menuId, "Move Down", ::MoveMenuOffset, 4);
        break;

        case "quickmods":
        AddSubmenu(menuId, "quick_pos", "[ ^5Quick Mods Position^7 ]");
        AddOption(menuId, "Quick Mods Toggle", ::quick_default_toggle);
        AddOption(menuId, "Quick Mods UI Toggle", ::toggle_quick_ui);
        AddOption(menuId, "Custom Quick Mods Toggle", ::do_quick_toggles);
        AddOption(menuId, "Save Quick Mods", ::get_quick_toggles);
        AddOption(menuId, "Reset Quick Mods", ::reset_quick_mods);
        break;
        
        case "basicpersonal":
        AddSubmenu(menuId, "godmode_methods", "[ ^5Godmode Methods^7 ]");
        AddOption(menuId, "Down Self", ::DownPlayer, self, false);
        AddOption(menuId, "Toggle Tombstone", ::toggle_tombstone);
        AddOption(menuId, "Lose No GobbleGums", ::LoseNoGums);
        AddOption(menuId, "Toggle Invisible", ::toggle_invis, self);
        AddOption(menuId, "Toggle Kill Aura", ::zmb_killaura, self);
        AddOption(menuId, "Toggle Snail Aura", ::ice_snail_zombies, self);
        AddOption(menuId, "Toggle Untouchable", ::Do_ZombYeet, self);
        AddOption(menuId, "Infinite Ammo", ::toggle_unlimited_ammo);
        AddOption(menuId, "Refil Ammo", ::RefilAmmo, self);
        AddOption(menuId, "Refil Ammo Toggle", ::RefilAmmoToggle, self);
        AddOption(menuId, "Infinite Sprint", ::UnlimitedSprint);
        #ifdef ZM AddOption(menuId, "Free Shopping", ::FreeShopping); #endif
        AddOption(menuId, "No Clip", ::toggle_noclip);
        AddOption(menuId, "Pro Mod", ::promod, self);
        #ifdef MP AddOption(menuId, "Infinite Specialist", serious::SimpleToggle, "Infinite Specialist", serious::InfiniteHeroPower);
        AddOption(menuId, "Infinite Scorestreaks", serious::SimpleToggle, "Infinite Scorestreaks", serious::ScoreStreaksForever);#endif
        AddOption(menuId, "Super Speed", ::toggle_superspeed);
        AddOption(menuId, "Third Person", ::toggle_thirdperson);
        #ifdef ZM AddOption(menuId, "No Target", ::NoTarget); #endif
        break;

        case "godmode_methods":
        AddOption(menuId, "Godmode Invulnerable", ::godmode_toggle);
        AddOption(menuId, "Godmode Health Spoof", ::uem_godmode);
        AddOption(menuId, "Godmode DMG Cancel", ::dmg_cancel_godmode);
        AddOption(menuId, "Demi God - Health", ::toggle_demi);
        AddOption(menuId, "Demi God - Reduced DMG", ::toggle_demi_reduced);
        break;
        
        case "fovpersonal":
        for(a = 70; a <= 120; a += 10)
        {
            string = (a == 70 ? "Reset FOV" : ("Set FOV to " + a));
            AddOption(menuId, string, ::do_dvar_slider, "cg_fov_default", 0, a, self);
        }
        break;
        
        case "clan_tag_options_personal":
        AddSubmenu(menuId, "clancolorpersonal", "[ ^5ClanTag Color^7 ]");
        AddSubmenu(menuId, "clantextpersonal", "[ ^5ClanTag Text^7 ]");
        AddSubmenu(menuId, "clan_tag_youtube", "[ ^5ClanTag Youtube^7 ]");
        AddSubmenu(menuId, "clan_tag_Infinity_Loader", "[ ^5ClanTag Icebreaker^7 ]");
        break;
        
        case "statspersonal":
        AddSubmenu(menuId, "clan_tag_options_personal", "[ ^5ClanTag Options^7 ]");
        AddSubmenu(menuId, "set_prestige", "[^5 Set Prestige ]");
        AddSubmenu(menuId, "set_liquid_offset", "[^5 Liquid Options ]");
        AddSubmenu(menuId, "self_max_stats", "[^5 Set Max Stats ]");
        AddOption(menuId, "Complete Daily Challenges", ::CompleteDaily);
        AddOption(menuId, "Max Stats", ::ice_SetAllMaxStats, self);
        AddOption(menuId, "Max Rank", ::SelfSetMaxRank, self);
        AddOption(menuId, "Unlock All", ::SelfUnlockAll, self);
        AddOption(menuId, "All Achievements", ::SelfGiveAllAchievements, self);
        if(isdefined(GetModeCurrency()))
        {
            AddOption(menuId, "Award 200 " + GetModeCurrency(), ::AdjustCurrency, self, 200);
            AddOption(menuId, "Give " + GetModeCurrency() + " Loop", serious::AdjustCurrency, self, -1);
        }
        if(SessionModeIsMultiplayerGame())
        {
            AddOption(menuId, "Reset Pending Keys", serious::ResetPendingKeys, player);
        }
        break;
        
        case "set_liquid_offset":
        AddSubmenu(menuId, "set_liquid_chance", "[^5 Liquid Drop Chance ]");
        AddSubmenu(menuId, "set_liquid_amount", "[^5 Liquid Drop Amount ]");
        break;
        
        case "set_liquid_chance":
        AddOption(menuId,"Reset Liquid Drop Chance", ::Set_Liquid_offset, 1, -1);
        AddOption(menuId,"Set Liquid Drop Chance ^1100", ::Set_Liquid_offset, 1, 0);
        AddOption(menuId,"Set Liquid Drop Chance ^150", ::Set_Liquid_offset, 1, 1);
        AddOption(menuId,"Set Liquid Drop Chance ^133", ::Set_Liquid_offset, 1, 3);
        AddOption(menuId,"Set Liquid Drop Chance ^125", ::Set_Liquid_offset, 1, 4);
        AddOption(menuId,"Set Liquid Drop Chance ^120", ::Set_Liquid_offset, 1, 5);
        AddOption(menuId,"Set Liquid Drop Chance ^116", ::Set_Liquid_offset, 1, 6);
        AddOption(menuId,"Set Liquid Drop Chance ^114", ::Set_Liquid_offset, 1, 7);
        AddOption(menuId,"Set Liquid Drop Chance ^112", ::Set_Liquid_offset, 1, 8);
        AddOption(menuId,"Set Liquid Drop Chance ^111", ::Set_Liquid_offset, 1, 9);
        AddOption(menuId,"Set Liquid Drop Chance ^110", ::Set_Liquid_offset, 1, 10);
        AddOption(menuId,"Set Liquid Drop Chance ^16", ::Set_Liquid_offset, 1, 15);
        AddOption(menuId,"Set Liquid Drop Chance ^15", ::Set_Liquid_offset, 1, 20);
        AddOption(menuId,"Set Liquid Drop Chance ^14", ::Set_Liquid_offset, 1, 25);
        AddOption(menuId,"Set Liquid Drop Chance ^13", ::Set_Liquid_offset, 1, 35);
        break;
        
        case "set_liquid_amount":
        AddOption(menuId,"Reset Liquid Drop Amount", ::Set_Liquid_offset, 0, -1);
        for (e = 0; e < 251; e++)
        AddOption(menuId,"Set Liquid Drop Amount to ^1" + e, ::Set_Liquid_offset, 0, e);
        break;
        
        case "set_prestige":
        for (e = 0; e < 16; e++)
            AddOption(menuId,"Set Prestige ^1" + e, ::AdjustPrestige, self, e);
        break;
        
        case "clan_tag_youtube":
        AddOption(menuId, "YT", serious::ClanTagMod, self, "YT");
        AddOption(menuId, "^1YT", serious::ClanTagMod, self, "^1YT");
        AddOption(menuId, "^2YT", serious::ClanTagMod, self, "^2YT");
        AddOption(menuId, "^3YT", serious::ClanTagMod, self, "^3YT");
        AddOption(menuId, "^4YT", serious::ClanTagMod, self, "^4YT");
        AddOption(menuId, "^5YT", serious::ClanTagMod, self, "^5YT");
        AddOption(menuId, "^0YT", serious::ClanTagMod, self, "^0YT");
        break;
    
        case "clan_tag_Infinity_Loader":
        AddOption(menuId, "IL", serious::ClanTagMod, self, "iB");
        AddOption(menuId, "^1IL", serious::ClanTagMod, self, "^1iB");
        AddOption(menuId, "^2IL", serious::ClanTagMod, self, "^2iB");
        AddOption(menuId, "^3IL", serious::ClanTagMod, self, "^3iB");
        AddOption(menuId, "^4IL", serious::ClanTagMod, self, "^4iB");
        AddOption(menuId, "^5IL", serious::ClanTagMod, self, "^5iB");
        AddOption(menuId, "^6IL", serious::ClanTagMod, self, "^6iB");
        AddOption(menuId, "^0IL", serious::ClanTagMod, self, "^0iB");
        break;
        
        case "clancolorpersonal":
        AddOption(menuId, "^1Red^7 Clan Tag", serious::ClanTagMod, self, "^1");
        AddOption(menuId, "^2Green^7 Clan Tag", serious::ClanTagMod, self, "^2");
        AddOption(menuId, "^3Yellow^7 Clan Tag", serious::ClanTagMod, self, "^3");
        AddOption(menuId, "^4Blue^7 Clan Tag", serious::ClanTagMod, self, "^4");
        AddOption(menuId, "^5Cyan^7 Clan Tag", serious::ClanTagMod, self, "^5");
        AddOption(menuId, "^6Pink^7 Clan Tag", serious::ClanTagMod, self, "^6");
        AddOption(menuId, "^0Black^7 Clan Tag", serious::ClanTagMod, self, "^0");
        break;
        
        case "clantextpersonal":
        AddOption(menuId, "Box Clan Tag", serious::ClanTagMod, self, "^B^");
        AddOption(menuId, "Fucked Box Tag", serious::ClanTagMod, self, "^I\x7F\x7F");
        AddOption(menuId, "3arc", serious::ClanTagMod, self, "3arc");
        AddOption(menuId, "JTAG", serious::ClanTagMod, self, "JTAG");
        AddOption(menuId, "MODZ", serious::ClanTagMod, self, "MODZ");
        AddOption(menuId, "RGH", serious::ClanTagMod, self, "RGH");
        AddOption(menuId, "Fuck", serious::ClanTagMod, self, "FUCK");
        AddOption(menuId, "Shit", serious::ClanTagMod, self, "SHIT");
        AddOption(menuId, "hack", serious::ClanTagMod, self, "HACK");
        AddOption(menuId, "slut", serious::ClanTagMod, self, "SLUT");
        AddOption(menuId, "1337", serious::ClanTagMod, self, "1337");
        AddOption(menuId, "FaZe", serious::ClanTagMod, self, "FaZe");
        AddOption(menuId, "'_'", serious::ClanTagMod,  self, "'_'");
        AddOption(menuId, "cunt", serious::ClanTagMod, self, "CUNT");
        AddOption(menuId, "sex", serious::ClanTagMod, self, "SEX");
        break;

        
        case "aimbot":
        AddOption(menuId, "Unfair Aimbot", ::UnfairAimbotToggle, self);
        AddOption(menuId, "Silent Aimbot", ::SilentAimbot, self);
        AddOption(menuId, "Silent Aimbot Legit", ::SilentLegitAimbot, self);
        AddOption(menuId, "Toggle Aimbot's MagicBullet", ::aimbot_magicbullet_toggle, self);
        AddOption(menuId, "Toggle Aimbot's Visual Check", ::aimbot_visualcheck_toggle, self);
        AddOption(menuId, "Grenade Aimbot", serious::SimpleToggle, "Grenade Aimbot", serious::GrenadeAimbot);
        AddOption(menuId, "Projectile Aimbot", serious::SimpleToggle, "Projectile Aimbot", serious::ProjectileAimbot);
        break;
        
        case "dvar_options":
        AddOption(menuId, "Reset All Dvars", ::resetDvars);
        AddOption(menuId, "Reset All Options/Dvars", ::resetOptions);
        AddOption(menuId, "Test Save 3", ::do_dvar_slider, "ice_int", 0, 3);
        AddOption(menuId, "Test Get 3", ::do_dvar_slider, "ice_int", 2);
        AddOption(menuId, "ui_enabled", ::UISlide);
        AddOption(menuId, "ignoreme++", ::IgnoreMeMore);
        AddOption(menuId, "ignoreme--", ::IgnoreMeLess);
        AddOption(menuId, "r_showTris", ::TrisLineSlide);
        AddSubmenu(menuId, "dvar_riotshield_fling_damage_shield", "[ ^5riotshield_fling_damage_shield^7 ]");
        AddSubmenu(menuId, "dvar_timescale", "[ ^5timescale^7 ]");
        AddSubmenu(menuId, "dvar_player_backSpeedScale", "[ ^5player_backSpeedScale^7 ]");
        AddSubmenu(menuId, "dvar_bg_gravity", "[ ^5bg_gravity^7 ]");
        AddSubmenu(menuId, "dvar_speed", "[ ^5SetMoveSpeedScale^7 ]");
        AddSubmenu(menuId, "dvar_perk_weapRateMultiplier", "[ ^5perk_weapRateMultiplier^7 ]");
        AddSubmenu(menuId, "dvar_perk_weapReloadMultiplier", "[ ^5perk_weapReloadMultiplier^7 ]");
        AddSubmenu(menuId, "dvar_perk_bulletDamageSlide", "[ ^5perk_bulletDamageSlide^7 ]");
        AddSubmenu(menuId, "cg_fov_default_thirdperson", "[ ^5cg_fov_default_thirdperson^7 ]");
        AddSubmenu(menuId, "cg_thirdPersonRange", "[ ^5cg_thirdPersonRange^7 ]");
        break;
        
        case "power_ups_personal": 
        AddSubmenu(menuId, "powerup_chance", "[ ^5Set Drop Chance^7 ]");
        AddSubmenu(menuId, "give_power_up", "[ ^5Drop PowerUp^7 ]");
        AddSubmenu(menuId, "give_infinite_power_up", "[ ^5Infinite PowerUps^7 ]");
        AddSubmenu(menuId, "powerup_filter_options", "[ ^5Powerup Magnet Filter^7 ]");
        AddOption(menuId, "Powerup Magnet", ::powerup_magnet);
        AddOption(menuId, "Shoot Powerups", serious::SimpleToggle, "Shoot Powerups", serious::PowerupBullets);
        AddOption(menuId, "Rain Powerups", serious::SimpleToggle, "Rain Powerups", serious::RainPowerups);
        AddOption(menuId, "PowerUps No Despawn", serious::SimpleToggle, "Infinite Powerup Duration", serious::InfinitePowerupToggle, serious::InfinitePowerupToggle);
        break;
        
        case "trigger_gobbles":
        AddOption(menuId, "Reign Drops", ::PO_Trigger, 1);
        AddOption(menuId, "Profit Sharing", ::PO_Trigger, 2);
        AddOption(menuId, "Newtonian Negation", ::PO_Trigger, 3);
        AddOption(menuId, "Stock Option", ::PO_Trigger, 4);
        AddOption(menuId, "Slaughter Slide", ::PO_Trigger, 5);
        AddOption(menuId, "Tone Death", ::PO_Trigger, 6);
        AddOption(menuId, "Phoenix Up", ::PO_Trigger, 7);
        AddOption(menuId, "Head Drama", ::ice_spoof_headdrama, self);
        break;
        
        case "give_infinite_power_up":
        AddOption(menuId, "InstaKill Toggle", ::OneShotKillZombie, self);
        AddOption(menuId, "DoublePoints Toggle", ::PermDoublePoints, self);
        AddOption(menuId, "Fire Sale Toggle", ::PermFireSale, self);
        AddOption(menuId, "Nuke Toggle", ::PermNuke, self);
        AddOption(menuId, "Carpenter Toggle", ::PermCarpenter, self);
        AddOption(menuId, "Mini Gun Toggle", ::Unlimited_minigun, self);
        break;
    
        case "give_power_up": 
        a_keys = GetArrayKeys(level.zombie_powerup_array);
        for(i = 0; i < a_keys.size; i++)
        {
            AddOption(menuID, "Give "+level.zombie_powerup_array[i], ::SummonPowerUp, level.zombie_powerup_array[i]);
        }
        break;

        case "powerup_filter_options":
        a_keys = GetArrayKeys(level.zombie_powerup_array);
        for(i = 0; i < a_keys.size; i++)
        {
            AddOption(menuID, "Filter "+level.zombie_powerup_array[i], ::powerup_filter, level.zombie_powerup_array[i]);
        }
        break;
        
        case "give_points":
        #ifdef ZM
            AddOption(menuId, "Give 100 Points", serious::AdjustPoints, 100);
            AddOption(menuId, "Give 1000 Points", serious::AdjustPoints, 1000);
            AddOption(menuId, "Give 10000 Points", serious::AdjustPoints, 10000);
            AddOption(menuId, "Give 100000 Points", serious::AdjustPoints, 100000);
            AddOption(menuId, "Give 1000000 Points", serious::AdjustPoints, 1000000);
            AddOption(menuId, "Give Max Points", serious::AdjustPoints, 10000000);
            AddOption(menuId, "Take Max Points", serious::AdjustPoints, -10000000);
            AddOption(menuId, "Take 1000000 Points", serious::AdjustPoints, -1000000);
            AddOption(menuId, "Take 100000 Points", serious::AdjustPoints, -100000);
            AddOption(menuId, "Take 10000 Points", serious::AdjustPoints, -10000);
            AddOption(menuId, "Take 1000 Points", serious::AdjustPoints, -1000);
            AddOption(menuId, "Take 100 Points", serious::AdjustPoints, -100);
        #endif
        break;
    
        case "mystery_box":
        #ifdef ZM
        AddSubmenu(menuId, "box_price", "[ ^5Box Price^7 ]", 3);
        AddOption(menuId, "Disable Teddy Bear Pick", ::disable_joker);
        AddOption(menuId, "Trigger Box Migration", ::move_magic_box);
        AddOption(menuId, "Toggle Box TP to You", ::teleport_box);
        AddOption(menuId, "Toggle Show All Boxes", ::AllBoxStates);
        #endif
        break;
        
        case "box_price":
        #ifdef ZM
            AddOption(menuId, "Free Box", ::ChangeBoxPrice, 0);
            AddOption(menuId, "Reset Box", ::ChangeBoxPrice, 950);
            AddOption(menuId, "Box Price 50", ::ChangeBoxPrice, 50);
            AddOption(menuId, "Box Price 100", ::ChangeBoxPrice, 100);
            AddOption(menuId, "Box Price 500", ::ChangeBoxPrice, 500);
            AddOption(menuId, "Box Price 1000", ::ChangeBoxPrice, 1000);
            AddOption(menuId, "Box Price 2000", ::ChangeBoxPrice, 2000);
            AddOption(menuId, "Box Price 5000", ::ChangeBoxPrice, 5000);
            AddOption(menuId, "Box Price 10000", ::ChangeBoxPrice, 10000);
            AddOption(menuId, "Box Price 10000000", ::ChangeBoxPrice, 10000000);
        #endif
        break;
        
        case "message_custome":
        AddOption(menuId, "Toggle UI Message", ::toggle_ui_message);
        AddOption(menuId, "Toggle Rainbow", ::toggle_ui_rainbow);
        AddOption(menuId, "Reset Message", ::Do_CustomMessage_UI, 1);
        AddOption(menuId, "Add Space", ::Do_CustomMessage_UI, 0, " ");
        AddOption(menuId, "BackSpace", ::Do_CustomMessage_UI, 2);
        AddSubmenu(menuId, "add_message_letter", "[ ^5Add Letters^7 ]");
        break;
        
        case "all_players":
        AddSubmenu(menuId, "all_player_basic", "[ ^5Basic Options^7 ]");
        #ifdef ZM AddSubmenu(menuId, "all_player_weapon", "[ ^5Weapon Options^7 ]"); #endif
        AddSubmenu(menuId, "all_player_troll", "[ ^5Troll Options^7 ]");
        AddSubmenu(menuId, "all_player_access", "[ ^5Access Options^7 ]");
        #ifdef ZM AddSubmenu(menuId, "all_score", "[ ^5Score Options^7 ]"); 
        AddSubmenu(menuId, "all_player_perks", "[ ^5Perk Options^7 ]"); #endif
        AddSubmenu(menuId, "all_player_stats", "[ ^5Stat Options^7 ]");
        AddOption(menuId, "Summon All Players", ::AllToMe);
        #ifdef ZM AddOption(menuId, "Revive All Players", ::ReviveAll);
        AddOption(menuId, "Auto-Revive Players", serious::SimpleToggle, "Auto-Revive Players", serious::ToggleAutoRes); #endif
        AddOption(menuId, "Respawn All Players", ::RespawnAll);
        break;
        
        case "set_prestige_all":
        for (e = 0; e < 16; e++) {
            AddOption(menuId,"Set Prestige ^1" + e, ::AdjustPrestigeAll, player, e);
        }    
        break;
        
        case "all_player_basic":
        AddOption(menuId, "Toggle Godmode", ::AllGodMode);
        AddOption(menuId, "Toggle Zombies ignore", ::AllPlayersIgnore);
        AddOption(menuId, "Toggle Untouchable", ::Do_ZombYeet, player, 1);
        AddOption(menuId, "Toggle Demigod", ::player_demigod, player, 1);
        AddOption(menuId, "Toggle Unlimited Ammo", ::AllInfiniteAmmo);
        AddOption(menuId, "Toggle Unlimited Grenades", ::PermGrenadeAll);
        AddOption(menuId, "Toggle Unlimited Sprint", ::AllUnlimitedSprint);
        AddOption(menuId, "Toggle SuperSpeed", ::AllSpeedToggle);
        #ifdef ZM AddOption(menuId, "Toggle No Target", ::AllInvisibleToggle); #endif
        break;
        
        case "all_player_weapon":
        #ifdef ZM
        AddOption(menuId, "Upgrade Current Weapon", ::pap_action, player, player GetCurrentWeapon());
        AddOption(menuId, "Toggle Unlimited Gadget", ::AllUnlimitedSword);   
        AddOption(menuId, "Give Shovel (origins)", ::give_shovel_player, 1, player);     
        AddOption(menuId, "Ray Gun", ::allgivewonder, "ray_gun");
        AddOption(menuId, "Ray gun MK2", ::allgivewonder, "ray_gun_upgraded");
        AddOption(menuId, "Death Machine", ::allgivewonder, "minigun");
        AddOption(menuId, "Interdimensional Gun", ::allgivewonder, "idgun");
        AddOption(menuId, "Wunderwaffe DG-3 JZ", ::allgivewonder, "tesla_gun_upgraded");
        AddOption(menuId, "Wunderwaffe DG-2", ::allgivewonder, "tesla_gun");
        AddOption(menuId, "Thundergun", ::allgivewonder, "thundergun");
        AddOption(menuId, "Rocket Shield", ::allgivewonder, "zod_riotshield");
        AddOption(menuId, "Rocket Shield mk2", ::allgivewonder, "zod_riotshield_upgraded");
        AddOption(menuId, "Beast Grapple & Shock", ::allgivewonder, "zombie_beast_grapple_dwr");
        #endif
        break;
        
        case "all_player_troll":
        AddOption(menuId, "Give all blackscreen", ::do_blackscreen, player, 2);
        AddOption(menuId, "Take all blackscreen", ::do_blackscreen, player, 0);
        AddOption(menuId, "Take Ammo", ::AllTakeAmmo);
        AddOption(menuId, "Derank All", ::DerankAll);
        AddOption(menuId, "Kill All Players", ::KillAllPlayers);
        #ifdef ZM AddOption(menuId, "Down All Players", ::AllDownPlayer);
        AddOption(menuId, "Kill Loop", ::SimpleToggle, "All Kill Loop", ::AllKillLoop); #endif
        AddOption(menuId, "Freeze All Players", ::AllFreeze);
        #ifdef ZM AddOption(menuId, "Take All Points", ::AllGivePoints, -10000000); #endif
        break;
        
        case "all_player_stats":
        AddSubmenu(menuId, "set_prestige_all", "[^5 Set All Prestige ]", player);
        AddOption(menuId, "Max Rank", ::AllSetMaxRank, player);
        AddOption(menuId, "Unlock All", ::AllUnlockAll, player);
        AddOption(menuId, "All Achievements", ::AllGiveAllAchievements, player);
        if(isdefined(GetModeCurrency()))
        {
            AddOption(menuId, "Award 200 " + GetModeCurrency(), ::AllAdjustCurrency, self, 200);
            AddOption(menuId, "Give " + GetModeCurrency() + " Loop", ::AllAdjustCurrency, self, -1);
        }
        break;
        
        case "all_player_access":
        AddOption(menuId, "Unverify All", ::UnverifyAll);
        AddOption(menuId, "Verify All", ::VerifyAll);
        AddOption(menuId, "Admin All", ::AdminAll);
        AddOption(menuId, "Co-Host All", ::CoHostAll);
        break;
        
        case "all_player_perks":
        #ifdef ZM
        AddOption(menuId, "Everyone All Perks", ::SimpleToggle, "Everyone All Perks", ::GiveEveryonePerks);
        AddOption(menuId, "Perks While Down", ::SimpleToggle, "All Perks While Downed", ::AllPerksDownedToggle); 
        AddOption(menuId, "Juggernog", ::AllGivePerk, "specialty_armorvest");   
        AddOption(menuId, "Quick Revive", ::AllGivePerk, "specialty_quickrevive");
        AddOption(menuId, "Speed Cola", ::AllGivePerk, "specialty_fastreload");
        AddOption(menuId, "Juggernog", ::AllGivePerk, "specialty_armorvest");
        AddOption(menuId, "Double Tap", ::AllGivePerk, "specialty_doubletap2");
        AddOption(menuId, "Stamin-Up", ::AllGivePerk, "specialty_staminup");
        AddOption(menuId, "Deadshot Daiquiri", ::AllGivePerk, "specialty_deadshot");
        AddOption(menuId, "Mule Kick", ::AllGivePerk, "specialty_additionalprimaryweapon");
        AddOption(menuId, "Eletric Cherry", ::AllGivePerk, "specialty_electriccherry");
        AddOption(menuId, "Widows Wine", ::AllGivePerk, "specialty_widowswine");  
        #endif      
        break;
        
        case "all_score":
        #ifdef ZM
        AddOption(menuId, "Give All 100 Points", ::AllGivePoints, 100);
        AddOption(menuId, "Give All 1000 Points", ::AllGivePoints, 1000);
        AddOption(menuId, "Give All 10000 Points", ::AllGivePoints, 10000);
        AddOption(menuId, "Give All 100000 Points", ::AllGivePoints, 100000);
        AddOption(menuId, "Give All 1000000 Points", ::AllGivePoints, 1000000);
        AddOption(menuId, "Give All Max Points", ::AllGivePoints, 10000000);
        #endif
        break;

        case "weapons":
        AddSubmenu(menuId, "give_weapons", "[ ^5Give Guns^7 ]");
        AddSubmenu(menuId, "drop_weap", "[ ^5Drop Guns^7 ]");
        AddSubmenu(menuId, "weap_edit", "[ ^5Edit Current Weapon^7 ]");
        AddSubmenu(menuId, "nades", "[ ^5Give Grenades^7 ]");
        AddSubmenu(menuId, "weap_projectile", "[ ^5Projectile Menu^7 ]");
        AddSubmenu(menuId, "wonder_toggles", "[ ^5Wonder Toggles^7 ]");
        AddSubmenu(menuId, "dvar_player_clipSizeMultiplier", "[ ^5Clip Size Multiplier^7 ]");
        AddSubmenu(menuId, "weapon_damage_custom_self", "[ ^5Set Weapon Damage^7 ]");
        AddSubmenu(menuId, "weapon_damage_mult_global", "[ ^5Set Weapon Damage Multiplier^7 ]");
        AddSubmenu(menuId, "dmg_overides", "[ ^5Fun Damage Overides^7 ]");
        AddSubmenu(menuId, "weapon_adv_scripts", "[ ^5Fun Weapon Scripts^7 ]");
        AddSubmenu(menuId, "weap_debug", "[ ^5Weapon Debug Options^7 ]");
        break;

        case "weapon_adv_scripts":
        AddOption(menuId, "Toggle Unbreakable Shield", ::ice_unbreakable_shield, self);
        AddOption(menuId, "Toggle No Spread", ::ReducedSpread, self);
        AddOption(menuId, "Toggle Rapid Fire", ::ice_do_rapidfire, self);
        AddOption(menuId, "Toggle Destract Grenades", ::super_nades, self);
        AddOption(menuId, "Toggle Magnet Nades", ::magnet_nade, self);
        AddOption(menuId, "^4D^6i^2s^5c^1o^7 Camo Toggle", ::StartCamoDisco);
        break;

        case "weap_edit":
        AddSubmenu(menuId, "give_aat", "[ ^5Set AAT^7 ]");
        AddSubmenu(menuId, "give_Attachments_Self", "[ ^5Give Attachments^7 ]");
        AddSubmenu(menuId, "give_camo", "[ ^5Give Camo^7 ]");
        AddOption(menuId, "UEM Upgrade Weapon", ::uem_pack_weapon, self);
        #ifdef ZM AddOption(menuId, "Upgrade Current Weapon", ::pap_action, self, self GetCurrentWeapon()); #endif
        break;

        case "weap_debug":
        AddOption(menuId, "Print Current Weapon", ::Print_Current_Weapon);
        AddOption(menuId, "Print Current Tactical", ::Print_Current_Tactical);
        AddOption(menuId, "Print Supported Attachments", ::Print_Supported_Attachments);
        break;

        case "dmg_overides":
        if(level.script == "zm_cosmodrome" || level.script == "zm_moon") AddOption(menuId, "Toggle BlackHole Bullets", ::ice_spawn_blackhole);
        AddOption(menuId, "Toggle InstaKill Melee", ::ice_super_melee, self);
        AddOption(menuId, "Toggle Explosive Melee", ::explosive_melee);
        AddOption(menuId, "Toggle Chain Electric Damage", ::ice_enable_electric_damage, self);
        AddOption(menuId, "Toggle Explosive Damage", ::ice_enable_explosive_damage, self);
        AddOption(menuId, "Toggle FireWork Damage", ::ice_enable_firework_damage, self);
        break;

        case "give_Attachments_Self":
        AddOption(menuId, "Give Dev's Loadout", ::DoDevLoadOut, self);
        AddOption(menuId, "Give All Attachments", ::ice_give_all_attachments, self);
        AddSubmenu(menuId, "give_sights_self", "[ ^5Give Sights^7 ]");
        AddOption(menuId, "Silencer", ::Add_Weapon_Attachment, self, "suppressed");
        AddOption(menuId, "High Caliber", ::Add_Weapon_Attachment, self, "damage");
        AddOption(menuId, "Extended Barrel", ::Add_Weapon_Attachment, self, "extbarrel");
        AddOption(menuId, "Extended Clip", ::Add_Weapon_Attachment, self, "extclip");
        AddOption(menuId, "Fast Mag", ::Add_Weapon_Attachment, self, "fastreload");
        AddOption(menuId, "Rapid Fire", ::Add_Weapon_Attachment, self, "rf");
        AddOption(menuId, "FMJ", ::Add_Weapon_Attachment, self, "fmj");
        AddOption(menuId, "Grip", ::Add_Weapon_Attachment, self, "grip");
        AddOption(menuId, "Laser Sight", ::Add_Weapon_Attachment, self, "steadyaim");
        AddOption(menuId, "Quick Draw", ::Add_Weapon_Attachment, self, "quickdraw");
        //AddOption(menuId, "Dual Wield", ::Add_Weapon_Attachment, self, "dw");
        AddOption(menuId, "Kill Counter", ::Add_Weapon_Attachment, self, "gmod7");
        break;

        case "give_sights_self":
        AddOption(menuId, "Elo Sight", ::Add_Weapon_Attachment, self, "reddot");
        AddOption(menuId, "Reflex Sight", ::Add_Weapon_Attachment, self, "reflex");
        AddOption(menuId, "Acog Sight", ::Add_Weapon_Attachment, self, "acog");
        AddOption(menuId, "Dual Optic", ::Add_Weapon_Attachment, self, "dualoptic");
        AddOption(menuId, "NightVision Optic", ::Add_Weapon_Attachment, self, "ir");
        AddOption(menuId, "Holo Sight", ::Add_Weapon_Attachment, self, "holo");
        break;

        case "wonder_toggles":
        #ifdef ZM AddOption(menuId, "Toggle Unlimited Gadget", ::UnlimitedSword); #endif
        #ifdef ZM AddOption(menuId, "Toggle Unlimited Sheild", ::UnlimitedSheild); #endif
        #ifdef ZM AddOption(menuId, "Toggle Perm MiniGun", ::Unlimited_minigun); #endif
        #ifdef ZM AddOption(menuId, "Toggle Perm MiniGun", ::Unlimited_minigun); #endif
        break;

        case "drop_weap":
        AddOption(menuId, "Drop Current Weapon", serious::DropWeaponWrapper);
        AddOption(menuId, "Drop All Your Weapons", serious::DropAllWeps);
        AddOption(menuId, "Drop All The Weapons", serious::DropAllTheWeps);
        break;

        case "give_custom_weapons":
        AddSubmenu(menuId, "give_custom_standard", "[ ^5Non-Upgraded Weapons^7 ]");
        AddSubmenu(menuId, "give_custom_upgraded", "[ ^5Upgraded Weapons^7 ]");
        break;

        case "give_custom_standard":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(menuId, name, serious::award_weapon, weapon);
        }
        break;

        case "give_custom_upgraded":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(!issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(menuId, name, serious::award_weapon, weapon);
        }
        break;
        
        case "give_camo":
        foreach(k, v in level._camos_)
        {
            AddOption(menuId, k, ::GiveCamo, v);
        }
        break;
        
        case "give_aat":
        AddSubmenu(menuId, "give_options", "[ ^5AAT Options^7 ]");
        #ifdef ZM
            foreach(aat in getArrayKeys(level.AAT))
                AddOption(menuId, "Give " + MakeLocalizedString(aat), serious::AwardAAT, aat);
        #endif
        break;
    
        case "misc":
        #ifdef ZM
        AddSubmenu(menuId, "firework_turrets", "[ ^5Spawn Turrets^7 ]");
        AddSubmenu(menuId, "place_ka_beacon", "[ ^5Spawn KillAura Beacon^7 ]");
        AddSubmenu(menuId, "fx_options", "[ ^5FX Options^7 ]");
        AddSubmenu(menuId, "vision_options", "[ ^5Vision Options^7 ]");
        AddSubmenu(menuId, "misc_fun", "[ ^5Fun Options^7 ]", undefined, 4);
        AddSubmenu(menuId, "trigger_gobbles", "[ ^5Trigger GobbleGums^7 ]");
        AddSubmenu(menuId, "w_pos_options", "[ ^5Weapon Position^7 ]");
        AddSubmenu(menuId, "uem_options", "[ ^5UEM Options^7 ]");
        AddSubmenu(menuId, "ice_hm_options", "[ ^5HitMarker Color^7 ]");
        AddOption(menuId, "Toggle Hit Markers", ::ice_do_hitmarkers);
        AddOption(menuId, "Toggle Far Revive", ::FarRevive);
        #endif
        break;

        case "zombie_set_model":
        foreach(k, v in level.ice_model_array)
        {
            AddOption(menuId, v, ::ice_SetZombieModel, v);
        }
        break;

        case "beacon_set_model":
        foreach(k, v in level.ice_model_array)
        {
            AddOption(menuId, v, ::ice_set_beacon_model, v);
        }
        break;

        case "firework_turrets":
        AddOption(menuId, "Spawn RayGun Turret", ::ice_toggle_fireworks_turret, self);
        AddOption(menuId, "Spawn MiniGun Turret", ::ice_toggle_fireworks_turret, self, "minigun");
        AddOption(menuId, "Spawn Normal Turret", ::ice_toggle_fireworks_turret, self, self GetCurrentWeapon().rootweapon.name );
        break;

        case "misc_fun":
        AddSubmenu(menuId, "misc_mwave", "[ ^5Spawn Mexican Wave^7 ]");
        AddOption(menuId, "Flyable UFO", ::flyableUfo);
        AddOption(menuId, "Toggle Shoot TP", ::ice_shoot_tp_toggle, self);
        AddOption(menuId, "Toggle Spectate Grenades", ::spec_nade);
        AddOption(menuId, "Exo Jump Toggle", ::ExoJump);
        AddOption(menuId, "Explode", ::ww_explode);
        AddOption(menuId, "Tris Lines Toggle", ::TrisLineSlide);
        AddOption(menuId, "Knuckle Crack", ::KnuckleCrack);  
        AddOption(menuId, "Forge Tool", serious::SimpleToggle, "Forge Tool", serious::ForgeTool);
        AddOption(menuId, "Clone Yourself", serious::Cloner, false);
        AddOption(menuId, "Clone, but Dead", serious::Cloner, true);
        break;

        case "misc_mwave":
        for(i = 1; i < 11; i++)
        {
            AddOption(menuID, "Spawn ^1" + i, ::spawn_mexican_wave, i);
        }
        break;

        case "w_pos_options":
        AddSubmenu(menuId, "dvar_gun_y", "[ ^5cg_gun_y^7 ]");
        AddSubmenu(menuId, "dvar_gun_z", "[ ^5cg_gun_z^7 ]");
        AddSubmenu(menuId, "dvar_gun_x", "[ ^5cg_gun_x^7 ]");
        AddOption(menuId, "Lower Hand", ::Lowerhand);
        AddOption(menuId, "Left Handed", ::lefthand);
        AddOption(menuId, "Hide Weapon", ::hideweapon);
        break;
        
        case "give_gums":
        foreach(bgb in getArrayKeys(level.bgb))
        {  
            AddOption(menuId, MakeLocalizedString( GobblegumName(level.bgb[bgb].name) ), serious::award_bgb, bgb);
        }
        break;
        
        case "clients":
        for(i = 0; i < 18; i++)
        {
            player = level.players[i];
            if(isdefined(player))
                AddSubmenu(menuId, mToClient("client", i), player.name, player);
            else
                ClearOption(menuId, i);
        }
        break;
        
        case "hostmenu":
        AddSubmenu(menuId, "clients", "[ ^5Client Options^7 ]", 4);
        AddSubmenu(menuId, "all_players", "[ ^5All Client Options^7 ]", undefined, 4);
        AddSubmenu(menuId, "lobby_options", "[ ^5Lobby Options^7 ]", 4);
        AddSubmenu(menuId, "server_options", "[ ^5Server Options^7 ]", 4);
        AddSubmenu(menuId, "play_music", "[ ^5Music Options^7 ]");
        AddSubmenu(menuId, "play_sounds", "[ ^5Sound Options^7 ]");
        AddSubmenu(menuId, "dvar_options", "[ ^5Dvar Options^7 ]", undefined, 2);
        #ifdef ZM AddSubmenu(menuId, "set_rounds", "[ ^5Round Options^7 ]"); #endif
        AddSubmenu(menuId, "debug_ice_funcs", "[ ^5Debug Options^7 ]", 4);
        break;
        
        case "lobby_options":
            //AddOption(menuId, "Troll Early Leavers", ::toggle_leave_punish);
            AddOption(menuId, "Toggle Player Names", ::Playername);
            AddOption(menuId, "Add Bot", serious::ice_add_bot_player);
            AddOption(menuId, "Remove all Bots", ::zbot_remove);
            AddOption(menuId, "Trampoline Mode", serious::SimpleToggle, "Trampoline Mode", serious::ToggleBHop);
            AddOption(menuId, "Moon Jump", ::ToggleLowGrav);
            #ifdef ZM AddOption(menuId, "Toggle ModdedLobby", ::ModdedLobby, 0); #endif
        break;
        
        case "server_options":
        AddOption(menuId, "Pause Server", ::ice_pauseworld); 
        AddOption(menuId, "Slow Motion Server", ::ice_toggle_slowmo); 
        AddOption(menuId, "Anti-Quit", serious::SimpleToggle, "Anti-Quit", serious::ToggleAntiquit, serious::ToggleAntiquit);
        #ifndef SP AddOption(menuId, "End Game", serious::EndTheGame); #endif
        #ifdef ZM AddOption(menuId, "Force Host", serious::SimpleToggle, "Force Host", serious::ForceHostToggle, serious::ForceHostToggle); #endif
        AddOption(menuId, "Fast Restart", sys::map_restart, 0);
        AddOption(menuId, "Kill Server", sys::ExitLevel, 0);
        break;
        
        
        #ifdef ZM
        case "set_rounds":
        AddOption(menuId, "Current Round + 1", serious::AdjustRounds, 1);
        AddOption(menuId, "Current Round + 5", serious::AdjustRounds, 5);
        AddOption(menuId, "Current Round + 10", serious::AdjustRounds, 10);
        AddOption(menuId, "Current Round + 100", serious::AdjustRounds, 100);
        AddOption(menuId, "Current Round + 1000", serious::AdjustRounds, 1000);
        AddOption(menuId, "Max Round Number", serious::AdjustRounds, 0x7FFFFFFF - level.round_number);
        AddOption(menuId, "Min Round Number", serious::AdjustRounds, 0xFFFFFFFF - level.round_number);
        AddOption(menuId, "Current Round - 1000", serious::AdjustRounds, -1000);
        AddOption(menuId, "Current Round - 100", serious::AdjustRounds, -100);
        AddOption(menuId, "Current Round - 10", serious::AdjustRounds, -10);
        AddOption(menuId, "Current Round - 5", serious::AdjustRounds, -5);
        AddOption(menuId, "Current Round - 1", serious::AdjustRounds, -1);
        break;
        #endif
        case "play_music":
        foreach(k, v in level._cmusic)
        {
            AddOption(menuId, MakeLocalizedString(v), serious::PlayLobbyMusic, k);
        }
        break;

        case "teleport":
        AddSubmenu(menuId, "teleport_locations", "[ ^5Teleport Options^7 ]", undefined ,3);
        AddOption(menuId, "Sky Teleport Toggle", ::SkyTeleport);
        AddOption(menuId, "Save Location", serious::SaveLoad, false);
        AddOption(menuId, "Load Location", serious::SaveLoad, true);
        AddOption(menuId, "Teleport Gun", serious::SimpleToggle, "Teleport Gun", serious::TeleportGun);
        break;
    
        case "teleport_locations":
        foreach(k, v in level._teleto)
        {
            AddOption(menuId, k, sys::SetOrigin, v.origin);
        }
        break;

        #ifdef ZM
        case "zombies":
            AddSubmenu(menuId, "spawn_zombie", "[ ^5Spawn Options^7 ]", undefined ,3);
            AddSubmenu(menuId, "control_zombies", "[ ^5Control Options^7 ]", undefined ,3);
            AddSubmenu(menuId, "fun_zombie", "[ ^5Fun Options^7 ]", undefined, 3);
            AddSubmenu(menuId, "zombie_set_model", "[ ^5Model Options^7 ]", undefined, 3);
            AddSubmenu(menuId, "cham_zombie", "[ ^5Cham Options^7 ]", undefined ,2);
            AddSubmenu(menuId, "zombie_health", "[ ^5Set Zombie Health^7 ]", undefined, 3);
            AddSubmenu(menuId, "zombie_speed", "[ ^5Set Zombie Speed^7 ]", undefined ,3);
            AddSubmenu(menuId, "turned_zombie", "[ ^5Turned Zombies^7 ]", undefined ,3);
            AddOption(menuId, "Toggle Zombie BodyGuard", ::toggle_body_guard);
            AddOption(menuId, "Toggle Zombie Count Bind", ::toggle_zc_bind);
            AddOption(menuId, "Toggle Endless Zombies", ::toggle_unlimited_round);
        break;
        
        case "cham_zombie":
        AddOption(menuId, "Set Default", ::ZombieChams, 100);
        AddOption(menuId, "Set Orange", ::ZombieChams, 1);
        AddOption(menuId, "Set Green", ::ZombieChams, 2);
        AddOption(menuId, "Set Purple", ::ZombieChams, 3);
        AddOption(menuId, "Set Blue", ::ZombieChams, 4);
        AddOption(menuId, "Set Rainbow", ::ZombieChams, 5);
        break;
        
        case "turned_zombie":
        AddOption(menuId, "Turn All Zombies", ::makeallturned);
        for (e = 1; e < 21; e++) {
            AddOption(menuId,"Turn " + e + " Zombies", ::makeallturned, e);
        } 
        break;

        case "uem_xp_mult_options":
        AddOption(menuId, "Disable XP Mult", ::ice_custom_uem_xp_mult, undefined, 0, 0);
        for (e = 1; e < 11; e++) {
            AddOption(menuId,"Set to " + e, ::ice_custom_uem_xp_mult, undefined, 0, e);
        } 
        break;
        
        case "zombie_speed":
            AddOption(menuId, "Reset", ::do_zombiespeed, 5);
            AddOption(menuId, "Toggle Walkers", ::do_zombiespeed, 0);
            AddOption(menuId, "Toggle Runners", ::do_zombiespeed, 1);
        break;
    
        case "pod_options":
        AddOption(menuId,"SetPods Stage 0", ::allpodstostate, self, 0);
        AddOption(menuId,"Set Pods Stage 1", ::allpodstostate, self, 1);
        AddOption(menuId,"Set Pods Stage 2", ::allpodstostate, self, 2);
        AddOption(menuId,"Set Pods Stage 3", ::allpodstostate, self, 3);
        break;
    
        case "soe_options":
        AddSubmenu(menuId, "give_sword", "[ ^5Give Swords^7 ]");
        AddSubmenu(menuId, "soe_ee_steps", "[ ^5Easter Egg Steps^7 ]", undefined ,3);
        AddSubmenu(menuId, "set_soe_beam", "[ ^5Keeper Beam States^7 ]", undefined ,3);
        AddSubmenu(menuId, "pod_options", "[ ^5Pod Options^7 ]", undefined, 3);
        AddSubmenu(menuId, "zod_sounds", "[ ^5Play Sounds^7 ]", undefined, 3);
        AddSubmenu(menuId, "zod_progress", "[ ^5Progress Options^7 ]", undefined, 3);
        AddOption(menuId, "Show Wall Code", ::SOEShowCode); 
        AddOption(menuId, "Toggle EE Portal", ::toggle_soe_ee_portal); 
        AddOption(menuId, "Give Fumigator", ::FumigatorGive, self);   
        AddOption(menuId, "No Curse Sleep", ::zod_nocursesleep, self);
        AddOption(menuId, "Infinite Beast Form", ::InfiniteBeast, self);
        AddOption(menuId, "Enter Beast Form", ::BeastMode_SOE, self);
        break;

        case "soe_ee_steps":
        AddOption(menuId,"Pack a Punch - 1st", ::soe_ee_pap, self);
        AddOption(menuId,"Eggs - 2nd", ::soe_ee_eggs, self);
        AddOption(menuId,"Swords - 3rd", ::soe_ee_swords, self);
        AddOption(menuId,"Big Worm - 4th", ::complete_super_worm, self);
        AddOption(menuId,"^7< ^2COMPLETE FULL SOE EE ^7>", ::do_soe_complete_ee, self);
        break;

        case "set_soe_beam":
        for(s = 0; s <= 2; s += 1)
        {
            AddOption(menuId, "Set state " + s, ::set_soe_beam, s);
        }
        break;
    
        case "spawn_zombie":
        for(s = 10; s <= 40; s += 5)
        {
            AddOption(menuId, "Spawn " + s + " Zombies", serious::SpawnZombieArray, self, s);
        }
        break;
    
        case "control_zombies":
        AddOption(menuId, "Freeze All", serious::SimpleToggle, "Freeze AI", serious::AIToggle, serious::AIToggle);
        AddOption(menuId, "Make all Harmless", ::ai_disable_melee);
        AddOption(menuId, "Zap All Zombies", ::Electricute_All_Zombies);
        AddOption(menuId, "Kill All Zombies", serious::KillAllZombies);
        AddOption(menuId, "OneShot Zombies", ::OneShotKillZombie);
        AddOption(menuId, "Set Custom Spawn", ::BugFix_ZombBar);
        AddOption(menuId, "No Zombie Spawns", serious::SimpleToggle, "No Zombie Spawns", serious::ToggleZombSpawns, serious::ToggleZombSpawns);
        AddOption(menuId, "All to Crosshair", serious::AllZMToCrosshair);
        AddOption(menuId, "All to Me", serious::AllZMToMe);
        break;
    
        case "fun_zombie":
        AddOption(menuId, "Spawn Boss Zombie", ::SpawnBossZomb);
        AddOption(menuId, "Make all Webbed", ::ww_allzombies, 1);
        AddOption(menuId, "Make all Crawlers", ::do_missing_legs);
        AddOption(menuId, "HeadShots Only", ::headshotsOnly);
        AddOption(menuId, "Toggle ForceField", ::realForceField);
        AddOption(menuId, "Stack Zombies", serious::ZStack);
        AddOption(menuId, "Zombie Super Melee", ::all_SM_toggle);
        AddOption(menuId, "Zombie Terrorists", serious::ToggleZMExploders);
        AddOption(menuId, "Spooky Zombies", serious::ToggleZMSpooky);
        AddOption(menuId, "Headless Zombies", ::HeadLess);
        AddOption(menuId, "Floating Zombies", ::FloatingZombies);
        break;
        
        #endif
        default:
            if(IsSubStr(menuId, ";"))
                AddClientMenu(menuId);
            break;
    }
}
precacheoptions2() {
    if(!isdefined(self.submenu) || self.submenu == "none")
        return;
        
    menuId = self GetMenu().i;
    switch(menuId)
    {
        case "moon_options":
        AddSubmenu(menuId, "moon_guns", "[ ^5Moon Weapons^7 ]", undefined ,3);
        AddSubmenu(menuId, "moon_digger", "[ ^5Digger Options^7 ]", undefined ,3);
        AddOption(menuId, "Remove NML TP Gate", ::moon_remove_tp_gate);
        AddOption(menuId, "Complete Easter Egg", ::ice_moon_complete_sq);
        AddOption(menuId, "Toggle Moon Suffication", ::moon_disable_suffication);
        AddOption(menuId, "Disable Perk Stealing", ::ice_moon_nolostperk);
        AddOption(menuId, "Give Gasmask", ::ice_moon_gasmask_emulate);
        AddOption(menuId, "Give Hacking Tool", ::ice_moon_hacker_device);
        break;

        case "zm_theater_options":
        AddSubmenu(menuId, "theater_perks_tp", "[ ^5TP to Perks^7 ]", undefined ,3);
        AddSubmenu(menuId, "theater_rooms_tp", "[ ^5Teleporter Rooms^7 ]", undefined ,3);
        AddSubmenu(menuId, "theater_reels", "[ ^5Set Theater Screen^7 ]", undefined ,3);
        AddOption(menuId, "TP to PAP Machine", ::ice_SetOrigin, self, ( -8.44981, -247.10, 320.13 ) );
        AddOption(menuId, "Link Teleporter", ::theater_link_tp);
        AddOption(menuId, "Complete DoorKnock", ::CompleteDoorKnockingCombination);
        AddOption(menuId, "Complete Meteor EE", ::CompleteMeteorEE);
        break;

        case "theater_reels":
        AddOption(menuId, "Set ps1", ::Theater_SetMovieReel, 1);
        AddOption(menuId, "Set ps2", ::Theater_SetMovieReel, 2);
        AddOption(menuId, "Set ps3", ::Theater_SetMovieReel, 3);
        AddOption(menuId, "Show PAP Cam", ::Theater_ShowPAPCam, 1);
        AddOption(menuId, "Hide PAP Cam", ::Theater_ShowPAPCam, 0);
        break;

        case "theater_rooms_tp":
        AddOption(menuId, "Sammantha TeddyBear Room", ::ice_SetOrigin, self, ( -2628.9, -1142, 60.7 ) );
        AddOption(menuId, "Sammantha Regular Room", ::ice_SetOrigin, self, ( -2665.6, 196.4, 52.4 ) );
        AddOption(menuId, "Five Office Room", ::ice_SetOrigin, self, ( 1359.3, 2443.9, -367.9 ) );
        AddOption(menuId, "Interrogation Room", ::ice_SetOrigin, self, ( 1878.5, -2346.7, 136.4 ) );
        break;

        case "theater_perks_tp":
        AddOption(menuId, "WonderFiz", ::ice_SetOrigin, self, ( -351.9, 1792.4, -15.1 ));
        AddOption(menuId, "Juggernog", ::ice_SetOrigin, self, ( -327.7, -431.1, 0.2 ));
        AddOption(menuId, "Mule Kick", ::ice_SetOrigin, self, ( 1230.3, -369.6, 320.2 ));
        AddOption(menuId, "Speed Cola", ::ice_SetOrigin, self, ( 1267.4, 218.2, -15.7 ));
        AddOption(menuId, "Double Tap", ::ice_SetOrigin, self, ( -1668, -392.1, 0.2 ));
        AddOption(menuId, "Quick Revive", ::ice_SetOrigin, self, ( 457.8, -1258.1, 80.2 ));
        break;

        #ifdef ZM
            case "perks":
            AddOption(menuId, "Give all Perks", serious::SimpleToggle, "Zombie Perks", serious::ZombiePerksToggle, serious::ZombiePerksToggle); 
            AddOption(menuId, "Perks While Downed", serious::SimpleToggle, "Perks While Downed", serious::PerksDownedToggle, serious::PerksDownedToggle); 
            AddOption(menuId, "Super Perks", serious::SimpleToggle, "Magic Perks", serious::AllMagicPerksToggle, serious::AllMagicPerksToggle);
            AddOption(menuId, "Summon Perk Machines", serious::SummonPerks);
            AddOption(menuId, "Bottomless Clip", ::GivePerkOther, "specialty_ammodrainsfromstockfirst");
            AddOption(menuId, "Flack Jacket", ::GivePerkOther, "specialty_flakjacket");
            AddOption(menuId, "Fast Weapon Switch", ::GivePerkOther, "specialty_fastweaponswitch");
            AddOption(menuId, "Extra Ammo", ::GivePerkOther, "specialty_extraammo");
            AddOption(menuId, "Juggernog", serious::GivePerk, "specialty_armorvest");
            AddOption(menuId, "Quick Revive", serious::GivePerk, "specialty_quickrevive");
            AddOption(menuId, "Speed Cola", serious::GivePerk, "specialty_fastreload");
            AddOption(menuId, "Juggernog", serious::GivePerk, "specialty_armorvest");
            AddOption(menuId, "Double Tap", serious::GivePerk, "specialty_doubletap2");
            AddOption(menuId, "Stamin-Up", serious::GivePerk, "specialty_staminup");
            AddOption(menuId, "Deadshot Daiquiri", serious::GivePerk, "specialty_deadshot");
            AddOption(menuId, "Mule Kick", serious::GivePerk, "specialty_additionalprimaryweapon");
            AddOption(menuId, "Eletric Cherry", serious::GivePerk, "specialty_electriccherry");
            AddOption(menuId, "Widows Wine", serious::GivePerk, "specialty_widowswine");
            break;
        #endif

        case "map_change":
        AddOption(menuId, "Shadows of Evil", ::ice_change_map, "zm_zod");
        AddOption(menuId, "Nacht der Untoten", ::ice_change_map, "zm_prototype");
        AddOption(menuId, "Verruckt", ::ice_change_map, "zm_asylum");
        AddOption(menuId, "Shi no Numa", ::ice_change_map, "zm_sumpf");
        AddOption(menuId, "Kino Der Toten", ::ice_change_map, "zm_theater");
        AddOption(menuId, "Shangri-la", ::ice_change_map, "zm_temple");
        AddOption(menuId, "Ascension", ::ice_change_map, "zm_cosmodrome");
        AddOption(menuId, "Moon", ::ice_change_map, "zm_moon");
        AddOption(menuId, "Origins", ::ice_change_map, "zm_tomb");
        AddOption(menuId, "The Giant", ::ice_change_map, "zm_factory");
        AddOption(menuId, "Der Eisendrache", ::ice_change_map, "zm_castle");
        AddOption(menuId, "Zetsubou No Shima", ::ice_change_map, "zm_island");
        AddOption(menuId, "Gorod Krovi", ::ice_change_map, "zm_stalingrad");
        AddOption(menuId, "Revelations", ::ice_change_map, "zm_genesis");
        break;

        case "zm_castle_options":
        AddSubmenu(menuId, "bow_submenus", "[ ^5Bow Options^7 ]", undefined ,3);
        AddOption(menuId, "Feed Dragons", ::FeedDragons);
        AddOption(menuId, "Toggle Low Gravity", ::ice_castle_lowgrav);
        break;

        case "bow_submenus":
        AddSubmenu(menuId, "bow_spawns", "[ ^5Spawn Bows^7 ]", undefined ,3);
        AddSubmenu(menuId, "bow_steps_sub", "[ ^5Bow Steps^7 ]", undefined ,3);
        break;

        case "bow_steps_sub":
        AddSubmenu(menuId, "wolf_bow_steps", "[ ^5Wolf Bow^7 ]", undefined ,3);
        break;

        case "wolf_bow_steps":
        AddOption(menuId, "All Wolf Paintings", ::wolf_painting_func);
        AddOption(menuId, "Shrine Flag Shot", ::wolf_shrine_func);
        AddOption(menuId, "Wolf Escort", ::Ice_WolfEscortWolf);
        AddOption(menuId, "Forge Arrow", ::Ice_WolfForgeArrow);
        AddOption(menuId, "Build Bow", ::Ice_WolfBuildBow);
        break;

        case "bow_spawns":
        AddOption(menuId, "Elemental Bow", ::givewonder, "elemental_bow");
        AddOption(menuId, "Wolf Bow", ::givewonder, "elemental_bow_wolf_howl");
        AddOption(menuId, "Lightning Bow", ::givewonder, "elemental_bow_storm");
        AddOption(menuId, "Fire Bow", ::givewonder, "elemental_bow_rune_prison");
        AddOption(menuId, "Void Bow", ::givewonder, "elemental_bow_demongate");
        break;

        case "zm_asylum_options":
        AddSubmenu(menuId, "zm_asylum_perk_tp", "[ ^5Tp to Perks^7 ]", undefined ,3);
        break;

        case "menu_color": 
        AddOption(menuId, "Reset Color", ::ResetMenuColor, color(0x17eaf8));
        AddOption(menuId, "Rainbow Menu", ::toggle_rainbow_menu);
        AddOption(menuId, "^1RED", ::SetMenuColor, color(0xe32b1e), "red");
        AddOption(menuId, "^1DARK RED", ::SetMenuColor, color(0x820b03), "dark_red");
        AddOption(menuId, "^2GREEN", ::SetMenuColor, color(0x2bde21), "green");
        AddOption(menuId, "^2DARK GREEN", ::SetMenuColor, color(0x006e26), "dark_green");
        AddOption(menuId, "^3YELLOW", ::SetMenuColor, color(0xf7ed20), "yellow");
        AddOption(menuId, "^3DARK YELLOW", ::SetMenuColor, color(0x999411), "dark_yellow");
        AddOption(menuId, "^4BLUE", ::SetMenuColor, color(0x204bf7), "blue");
        AddOption(menuId, "^4DARK BLUE", ::SetMenuColor, color(0x020e75), "dark_blue");
        AddOption(menuId, "^5CYAN", ::SetMenuColor, color(0x45c0f5), "cyan");
        AddOption(menuId, "^5DARK CYAN", ::SetMenuColor, color(0x058781), "dark_cyan");
        AddOption(menuId, "^6PINK", ::SetMenuColor, color(0xf545f2), "pink");
        AddOption(menuId, "^6DARK PINK", ::SetMenuColor, color(0x870573), "dark_pink");
        AddOption(menuId, "^6HOT PINK", ::SetMenuColor, color(0xff00bb), "hot_pink");
        AddOption(menuId, "^0BLACK", ::SetMenuColor, color(0x000000), "black");
        AddOption(menuId, "^7WHITE", ::SetMenuColor, color(0xfcf2fb), "white");
        AddOption(menuId, "GREY", ::SetMenuColor, color(0x8c818b), "grey");
        break;
        
        case "crosshair_color": 
        AddOption(menuId, "Reset Color", ::crosshair, 2, color(0x17eaf8));
        AddOption(menuId, "^1RED", ::crosshair, 2, color(0xe32b1e));
        AddOption(menuId, "^1DARK RED", ::crosshair, 2, color(0x820b03));
        AddOption(menuId, "^2GREEN", ::crosshair, 2, color(0x2bde21));
        AddOption(menuId, "^2DARK GREEN", ::crosshair, 2, color(0x006e26));
        AddOption(menuId, "^3YELLOW", ::crosshair, 2, color(0xf7ed20));
        AddOption(menuId, "^3DARK YELLOW", ::crosshair, 2, color(0x999411));
        AddOption(menuId, "^4BLUE", ::crosshair, 2, color(0x204bf7));
        AddOption(menuId, "^4DARK BLUE", ::crosshair, 2, color(0x020e75));
        AddOption(menuId, "^5CYAN", ::crosshair, 2, color(0x45c0f5));
        AddOption(menuId, "^5DARK CYAN", ::crosshair, 2, color(0x058781));
        AddOption(menuId, "^6PINK", ::crosshair, 2, color(0xf545f2));
        AddOption(menuId, "^6DARK PINK", ::crosshair, 2, color(0x870573));
        AddOption(menuId, "^6HOT PINK", ::crosshair, 2, color(0xff00bb));
        AddOption(menuId, "^0BLACK", ::crosshair, 2, color(0x000000));
        AddOption(menuId, "^7WHITE", ::crosshair, 2, color(0xfcf2fb));
        AddOption(menuId, "GREY", ::crosshair, 2, color(0x8c818b));
        break;

        case "background_color": 
        AddOption(menuId, "Rainbow Background", ::toggle_rainbow_background);
        AddOption(menuId, "Reset Color", ::SetMenuBackground, color(0x000000), "default");
        AddOption(menuId, "^1RED", ::SetMenuBackground, color(0xe32b1e), "red");
        AddOption(menuId, "^1DARK RED", ::SetMenuBackground, color(0x820b03), "dark_red");
        AddOption(menuId, "^2GREEN", ::SetMenuBackground, color(0x2bde21), "green");
        AddOption(menuId, "^2DARK GREEN", ::SetMenuBackground, color(0x006e26), "dark_green");
        AddOption(menuId, "^3YELLOW", ::SetMenuBackground, color(0xf7ed20), "yellow");
        AddOption(menuId, "^3DARK YELLOW", ::SetMenuBackground, color(0x999411), "dark_yellow");
        AddOption(menuId, "^4BLUE", ::SetMenuBackground, color(0x204bf7), "blue");
        AddOption(menuId, "^4DARK BLUE", ::SetMenuBackground, color(0x020e75), "dark_blue");
        AddOption(menuId, "^5CYAN", ::SetMenuBackground, color(0x45c0f5), "cyan");
        AddOption(menuId, "^5DARK CYAN", ::SetMenuBackground, color(0x058781), "dark_cyan");
        AddOption(menuId, "^6PINK", ::SetMenuBackground, color(0xf545f2), "pink");
        AddOption(menuId, "^6DARK PINK", ::SetMenuBackground, color(0x870573), "dark_pink");
        AddOption(menuId, "^6HOT PINK", ::SetMenuBackground, color(0xff00bb), "hot_pink");
        AddOption(menuId, "^0BLACK", ::SetMenuBackground, color(0x000000), "black");
        AddOption(menuId, "^7WHITE", ::SetMenuBackground, color(0xfcf2fb), "white");
        AddOption(menuId, "GREY", ::SetMenuBackground, color(0x8c818b), "grey");
        break;

        case "save_menu_config":
        AddSubmenu(menuId, "save_menu_config_debug", "[ ^5Config Debug Options^7 ]", undefined ,3);
        AddOption(menuId, "Save Menu Color", ::ice_CrossGameCache, "Menu Color", "ice_menu_color", self.icecolor_string);
        AddOption(menuId, "Save Menu Background Color", ::ice_CrossGameCache, "Menu BackGround Color", "ice_menuBG_color", self.ice_mBG_cachedstring);
        AddOption(menuId, "Save Menu Background Alpha", ::ice_CrossGameCache, "Menu BackGround Alpha", "ice_menuBG_alpha", self.bg_alpha);
        AddOption(menuId, "Save Current Gun As Starter Gun", ::ReturnCurrentWeapon, "Starter Weapon", "ice_starter_pistol");
        break;

        case "save_menu_config_debug":
        AddOption(menuId, "Change to cached background color", ::SetMenuBackground, undefined, GetDvarString( "ice_menuBG_color" ), true);
        AddOption(menuId, "Change to cached menu color", ::SetMenuColor, undefined, GetDvarString( "ice_menu_color" ), true);
        AddOption(menuId, "Print Cached Menu Color", ::do_dvar_slider, "ice_menu_color", 2);
        AddOption(menuId, "Print Saved Weapon", ::do_dvar_slider, "ice_starter_pistol", 2);
        AddOption(menuId, "Spawn saved Weapon", ::RetrieveCachedWeapon, self);
        break;

        case "zm_asylum_perk_tp":
        AddOption(menuId, "WonderFizz", ::ice_SetOrigin, self, (-176.6, -551.8, 227.4));
        AddOption(menuId, "Juggernog", ::ice_SetOrigin, self, (1262.47, -460, 64.4));
        AddOption(menuId, "Quick Revive", ::ice_SetOrigin, self, (1063.32, 400, 64.4));
        AddOption(menuId, "Mule Kick", ::ice_SetOrigin, self, (-9.58, 546.3, 64.4));
        AddOption(menuId, "Speed Cola", ::ice_SetOrigin, self, (-568.7, 634, 226.4));
        AddOption(menuId, "Double Tap", ::ice_SetOrigin, self, (428.8, -507.2, 226.4));
        break;

        case "cosmodrome_options":
        AddSubmenu(menuId, "cosmodrome_lander_cost", "[ ^5Set Lander Cost^7 ]", undefined ,3);
        AddSubmenu(menuId, "cosmodrome_ee", "[ ^5Easter Egg Options^7 ]", undefined ,3);
        AddOption(menuId, "Drivable Lander", ::move_lander, (1819.9,1810.25,2512.5));
        AddOption(menuId, "Clear Lander Cooldown", ::ice_clear_lander_cooldown);
        AddOption(menuId, "Enable Lander Callboxes", ::enable_callboxes);
        AddOption(menuId, "Trigger Monkey Round", ::ice_trigger_monkey_round);
        AddOption(menuId, "AutoSkip Monkey Rounds", ::ice_auto_end_monkey_round);
        AddOption(menuId, "Print Next Monkey Round", ::ice_print_mround);
        break;

        case "cosmodrome_ee":
        AddOption(menuId, "Teleport Generator", ::TeleportGenerator);
        AddOption(menuId, "Activate Computer", ::ActivateComputer);
        AddOption(menuId, "Activate Switches", ::ActivateSwitches);
        AddOption(menuId, "Refuel Rocket", ::RefuelRocket);
        AddOption(menuId, "Launch Rocket", ::LaunchRocket);
        AddOption(menuId, "Complete Time Clock", ::CompleteTimeClock);
        break;

        case "moon_digger":
        AddOption(menuId, "Activate Digger", ::ice_moon_activate_digger);
        AddOption(menuId, "Toggle Fast Diggers", ::FastExcavators);
        break;

        case "cosmodrome_lander_cost":
        AddOption(menuId, "Set Default", ::ice_set_lander_cost, 250);
        for(s = 0; s <= 9000; s += 200)
        {
            AddOption(menuId, "Set to " + s, ::ice_set_lander_cost, s);
        }
        break;

        case "teleporter_cost":
        AddOption(menuId, "Set Default", ::test_tp_cost, 0);
        for(s = 200; s <= 10000; s += 200)
        {
            AddOption(menuId, "Set to ^1" + s, ::test_tp_cost, s);
        }
        break;

        case "moon_guns":
        AddOption(menuId, "Give Microwave Gun", ::ice_moon_give_wavegun);
        AddOption(menuId, "Give Dual Wave Gun", ::givewonder, "microwavegunlh_upgraded");
        AddOption(menuId, "Give ShadowClaw DualWield", ::givewonder, "special_crossbowlh_upgraded");
        AddOption(menuId, "Give L8 Circus", ::givewonder, "launcher_multi_upgraded");
        AddOption(menuId, "Give BlackHole Bomb", ::givewonder, "black_hole_bomb");
        AddOption(menuId, "Give Quantum Bomb", ::givewonder, "quantum_bomb");
        break;

        case "give_sword":
        AddOption(menuId, "Knife", ::givewonder, "knife");
        #ifdef ZM AddOption(menuId, "Bowie Knife", ::givewonderNoTake, "bowie_knife"); #endif
        AddOption(menuId, "Fury's Song", ::givewonder, "melee_sword");
        #ifdef ZM AddSubmenu(menuId, "apothicon_swords", "[ ^5Apothicon Swords (Shadows of Evil)^7 ]"); 
        AddSubmenu(menuId, "keeper_sword", "[ ^5Keeper Swords (Shadows of Evil)^7 ]"); #endif
        break;
        
        case "apothicon_swords":
        AddOption(menuId, "Shobozzor Ullagua (Floyd)", ::givewonder, "glaive_apothicon_0");
        AddOption(menuId, "Ullamargor Zortuk (Vincent)", ::givewonder, "glaive_apothicon_1");
        AddOption(menuId, "Astanar Nethurgast (Jessica)", ::givewonder, "glaive_apothicon_2");
        AddOption(menuId, "Maroth Zorguamat (Nero)", ::givewonder, "glaive_apothicon_3");
        break;
        
        case "keeper_sword":
        AddOption(menuId, "Kreesaleet la Ahmahm (Floyd)", ::givewonder, "glaive_keeper_0");
        AddOption(menuId, "Kreelasha lu Ahmkhaaleet (Vincent)", ::givewonder, "glaive_keeper_1");
        AddOption(menuId, "Goahlo lu Kortahn (Jessica)", ::givewonder, "glaive_keeper_2");
        AddOption(menuId, "Shaitahn lu Kreemahogra (Nero)", ::givewonder, "glaive_keeper_3");
        break;
        
        case "origin_staffs":
        AddOption(menuId, "Wind Staff", ::givewonder, "staff_air");
        AddOption(menuId, "Fire Staff", ::givewonder, "staff_fire");
        AddOption(menuId, "Ice Staff", ::givewonder, "staff_water");
        AddOption(menuId, "Lightning Staff", ::givewonder, "staff_lightning");
        break;

        case "origin_staffs_upgraded":
        AddOption(menuId, "Wind Staff", ::tomb_staff_give, "staff_air_upgraded3");
        AddOption(menuId, "Fire Staff", ::tomb_staff_give, "staff_fire_upgraded3");
        AddOption(menuId, "Ice Staff", ::tomb_staff_give, "staff_water_upgraded3");
        AddOption(menuId, "Lightning Staff", ::tomb_staff_give, "staff_lightning_upgraded3");
        break;
        
        case "origin_staffs_":
        AddOption(menuId, "Wind Staff", ::givewonder, "staff_air");
        AddOption(menuId, "Fire Staff", ::givewonder, "staff_fire");
        AddOption(menuId, "Ice Staff", ::givewonder, "staff_water");
        AddOption(menuId, "Lightning Staff", ::givewonder, "staff_lightning");
        break;
        
        case "nades":
        AddOption(menuId, "Widow Wine Grenades", ::ww_grenade_give);
        AddOption(menuId, "Infinite Grenades", ::PermGrenade);
        AddOption(menuId, "Cluster Grenades", serious::SimpleToggle, "Cluster Grenades", serious::ClusterGrenades);
        AddOption(menuId, "Frag Grenade", ::givewonder, "frag_grenade");
        #ifdef ZM
        AddOption(menuId, "Lil Arnie", ::givewonder, "octobomb");
        AddOption(menuId, "Lil Arnie Upgraded", ::givewonder, "octobomb_upgraded");
        AddOption(menuId, "Trip Mine", ::givewonder, "bouncingbetty");
        AddOption(menuId, "Trip Mine Holly", ::givewonder, "bouncingbetty_holly");
        AddOption(menuId, "Trip Mine Devil", ::givewonder, "bouncingbetty_devil");
        AddOption(menuId, "Monkey Bomb", ::givewonder, "cymbal_monkey");
        AddOption(menuId, "Monkey Bomb Upgraded", ::givewonder, "cymbal_monkey_upgraded");
        #endif
        break;

        case "message_style_ui":
        AddOption(menuId, "Toggle UI Message", ::toggle_ui_message);
        AddOption(menuId, "Toggle Rainbow", ::toggle_ui_rainbow);
        AddOption(menuId, "Youtube", ::CreateTextCustom, "youtube.com/nightwalkerlots");
        AddOption(menuId, "Host Name", ::CreateTextCustom, HostsName());
        AddOption(menuId, "Modded Lobby?", ::CreateTextCustom, "Modded Lobby?");
        AddOption(menuId, "IceBreaker", ::CreateTextCustom, "ICEBREAKER V4");
        AddOption(menuId, "Join Discord", ::CreateTextCustom, "discord.gg/e6GKUsbFaE");
        AddOption(menuId, "Suck me", ::CreateTextCustom, "You can all suck off " + HostsName());
        AddOption(menuId, "Let's do EE", ::CreateTextCustom, "Let's Complete Easter Egg");
        AddOption(menuId, "Get hacked", ::CreateTextCustom, "Get hacked by " + HostsName());
        AddOption(menuId, "Who's hacking", ::CreateTextCustom, "Who's Hacking?");
        break;

        case "self_max_stats":
        AddOption(menuId, "Kills +2147483647", ::SetCustomStatsZm,"kills", 2147483483 );
        AddOption(menuId, "Headshots +2147483647", ::SetCustomStatsZm,"headshots", 2147483483);
        AddOption(menuId, "Downs +2147483647", ::SetCustomStatsZm,"downs", 2147483483);
        AddOption(menuId, "Total Downs +2147483647", ::SetCustomStatsZm,"total_downs", 2147483483);
        AddOption(menuId, "Deaths +2147483647", ::SetCustomStatsZm,"deaths", 2147483483);
        AddOption(menuId, "Revives +2147483647", ::SetCustomStatsZm,"revives", 2147483483);
        AddOption(menuId, "Rounds +2147483647", ::SetCustomStatsZm,"rounds", 2147483483);
        AddOption(menuId, "Total Rounds Survived +2147483647", ::SetCustomStatsZm,"total_rounds_survived", 2147483483);
        AddOption(menuId, "Total Points +2147483647", ::SetCustomStatsZm,"total_points", 2147483483);
        AddOption(menuId, "Total Melee Kills +2147483647", ::SetCustomStatsZm,"melee_kills", 2147483483);
        AddOption(menuId, "Perks Drank +2147483647", ::SetCustomStatsZm,"perks_drank", 2147483483);
        AddOption(menuId, "Bublegum Chewed +2147483647", ::SetCustomStatsZm,"bgbs_chewed", 2147483483);
        AddOption(menuId, "Grenade Kills +2147483647", ::SetCustomStatsZm,"grenade_kills", 2147483483);
        AddOption(menuId, "Doors Opened +2147483647", ::SetCustomStatsZm,"doors_purchased", 2147483483);
        AddOption(menuId, "Magicbox Uses +2147483647", ::SetCustomStatsZm,"use_magicbox", 2147483483);
        AddOption(menuId, "pack A Punched Used +2147483647", ::SetCustomStatsZm,"use_pap", 2147483483);
        AddOption(menuId, "Power Turned On +2147483647", ::SetCustomStatsZm,"power_turnedon", 2147483483);
        AddOption(menuId, "Buildable Build +2147483647", ::SetCustomStatsZm,"buildables_built", 2147483483);
        AddOption(menuId, "Total Shots +2147483647", ::SetCustomStatsZm,"total_shots", 2147483483);
        AddOption(menuId, "Hits +2147483647", ::SetCustomStatsZm,"hits", 2147483483);
        AddOption(menuId, "Misses +2147483647", ::SetCustomStatsZm,"misses", 2147483483);
        AddOption(menuId, "Distance Traveled +2147483647", ::SetCustomStatsZm,"distance_traveled", 2147483483);
        AddOption(menuId, "Total Games Played +2147483647", ::SetCustomStatsZm,"total_games_played", 2147483483);
        AddOption(menuId, "Total Time Played +2147483647", ::SetCustomStatsZm,"time_played_total", 2147483483);
        break;

        case "pbar_test":
        AddOption(menuId, "Destroy", ::pbar_cleanup);
        AddOption(menuId, "Add Bar 99", ::progress_bar, "Test 99", 0.01);
        AddOption(menuId, "Add Bar 0", ::progress_bar, "Test 0", 0.5);
        AddOption(menuId, "Add Bar 1", ::progress_bar, "Test 1", 1);
        AddOption(menuId, "Add Bar 2", ::progress_bar, "Test 5", 5);
        AddOption(menuId, "Add Bar 3", ::progress_bar, "Test 7", 7);
        AddOption(menuId, "Add Bar 4", ::progress_bar, "Test 8", 8);
        AddOption(menuId, "Add Bar 5", ::progress_bar, "Test 9", 9);
        break;
        
        case "message_style_fade":
        AddOption(menuId, "Youtube", ::CreateTextCustomFade, "youtube.com/nightwalkerlots");
        AddOption(menuId, "Host Name", ::CreateTextCustomFade, HostsName());
        AddOption(menuId, "Modded Lobby?", ::CreateTextCustomFade, "^5Modded Lobby?");
        AddOption(menuId, "Suck me", ::CreateTextCustomFade, "You can all suck off " + HostsName());
        AddOption(menuId, "Let's do EE", ::CreateTextCustomFade, "Let's Complete Easter Egg");
        AddOption(menuId, "Yeet", ::CreateTextCustomFade, "Yeet");
        AddOption(menuId, "Get hacked", ::CreateTextCustomFade, "Get hacked by " + HostsName());
        AddOption(menuId, "IL", ::CreateTextCustomFade, "Discord.gg/IL");
        AddOption(menuId, "Who is hacking", ::CreateTextCustomFade, "Who is hacking?");
        break;

        case "message_style_tw":
        AddOption(menuId, "Creator Youtube", ::twforall, "^3Subscribe to ^2NightwalkerLots ^3on youtube");
        AddOption(menuId, "Menu Credit", ::TWMenuCredit);
        AddOption(menuId, "Your Host Is", ::twforall, self.name+"^1 is your host!");
        AddOption(menuId, "Still No Pickles", ::twforall, "^2Still no pickles");
        AddOption(menuId, "Modded Lobby?", ::twforall, "^5Who wants a ^2MODDED LOBBY^7?");
        AddOption(menuId, "Who's Hacking?'", ::twforall, "^5 WHO IS ^1HACKING?");
        AddOption(menuId, "WHERE'S THE STORE?", ::twforall, "^5 ASK LIAM FOR THE ^1STORE^7!!");
        break;
        
        case "message_style_top_print":
        AddSubmenu(menuId, "randomized_messages", "[ ^5Randomized Messages^7 ]");
        AddOption(menuId, "Creator Youtube", serious::printforall, "^3Subscribe to ^2NightwalkerLots ^3on youtube");
        AddOption(menuId, "Menu Credit", serious::MenuCredit);
        AddOption(menuId, "Your Host Is", serious::printforall, serious::HostsName()+"^1 is your host!");
        AddOption(menuId, "Lets find more players", serious::printforall, "^5LET'S FIND MORE PLAYERS");
        AddOption(menuId, "Modded Lobby?", serious::printforall, "^5Who wants a ^2MODDED LOBBY^7?");
        break;

        case "randomized_messages":
        AddOption(menuId, "Random Meme Messages", ::Display_Random_ModMessage);
        AddOption(menuId, "Random Yes Response", ::Display_yes_message);
        AddOption(menuId, "Random No Response", ::Display_no_message);
        AddOption(menuId, "Random Maybe Response", ::Display_maybe_message);
        break;
    }
}
precacheoptions3()
{
    if(!isdefined(self.submenu) || self.submenu == "none")
        return;
        
    menuId = self GetMenu().i;
    switch(menuId)
    {
        case "edit_keybinds":
        AddOption(menuId, "Test", ::debug_keybind_current);
        AddOption(menuId, "Godmode to ^13", ::ice_keybind_changer, "3", "godmode");
        AddOption(menuId, "Godmode to ^12", ::ice_keybind_changer, "2", "godmode");
        AddOption(menuId, "NoTarget to ^13", ::ice_keybind_changer, "3", "notarget");
        AddOption(menuId, "NoTarget to ^12", ::ice_keybind_changer, "2", "notarget");
        AddOption(menuId, "KillAura to ^13", ::ice_keybind_changer, "3", "killaura");
        AddOption(menuId, "KillAura to ^12", ::ice_keybind_changer, "2", "killaura");
        AddOption(menuId, "+1000 Points to ^13", ::ice_keybind_changer, "3", "points");
        AddOption(menuId, "+1000 Points to ^12", ::ice_keybind_changer, "2", "points");
        AddOption(menuId, "PhoenixUp to ^13", ::ice_keybind_changer, "3", "phoenix");
        AddOption(menuId, "PhoenixUp to ^12", ::ice_keybind_changer, "2", "phoenix");
        AddOption(menuId, "NoClip to ^13", ::ice_keybind_changer, "3", "noclip");
        AddOption(menuId, "NoClip to ^12", ::ice_keybind_changer, "2", "noclip");
        AddOption(menuId, "RefillAmmo to ^13", ::ice_keybind_changer, "3", "refillammo");
        AddOption(menuId, "RefillAmmo to ^12", ::ice_keybind_changer, "2", "refillammo");
        AddOption(menuId, "RefillAmmo All to ^13", ::ice_keybind_changer, "3", "refillammoall");
        AddOption(menuId, "RefillAmmo All to ^12", ::ice_keybind_changer, "2", "refillammoall");
        break;

        case "dice_roll":
        AddSubmenu(menuId, "dice_bet", "[ ^5Set Bet^7 ]");
        AddOption(menuId, "Roll Dice", ::RollDice);
        AddOption(menuId, "Cash Out", ::DiceCashOut);
        break;

        case "dice_bet":
        for(h = 100; h <= 2500; h += 100)
        {
            AddOption(menuId, "Set to " + h, ::SetDiceBet, h);
        }
        break;

        //player = self, mode = "normal", color = (0,0,0), coloralias
        case "ice_hm_options":
        AddOption(menuId, "Set Rainbow", ::ice_sethitmarker_color, self, "rainbow", undefined, "Rainbow");
        AddOption(menuId, "Set Bright ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(229,73,125), "Bright Red");
        AddOption(menuId, "Set Dark ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(198,2,61), "Dark Red");
        AddOption(menuId, "Set ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(1,0,0), "Red");
        AddOption(menuId, "Set Bright ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(10,76,255), "Bright Blue");
        AddOption(menuId, "Set Dark ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(0,53,199), "Dark Blue");
        AddOption(menuId, "Set ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(18,53,230), "Blue");
        AddOption(menuId, "Set Dark ^2Green", ::ice_sethitmarker_color, self, "normal", color_rgb(37,199,0), "Dark Green");
        AddOption(menuId, "Set ^2Green", ::ice_sethitmarker_color, self, "normal", color_rgb(60,230,18), "Green");
        AddOption(menuId, "Set ^5Cyan", ::ice_sethitmarker_color, self, "normal", color_rgb(50,235,235), "Cyan");
        AddOption(menuId, "Set ^3Yellow", ::ice_sethitmarker_color, self, "normal", color_rgb(246,253,31), "Yellow");
        AddOption(menuId, "Set ^6Pink", ::ice_sethitmarker_color, self, "normal", color_rgb(239,105,239), "Pink");
        AddOption(menuId, "Set Pastel ^6Pink", ::ice_sethitmarker_color, self, "normal", color_rgb(255,128,108), "Patel Pink");
        AddOption(menuId, "Set Orange", ::ice_sethitmarker_color, self, "normal", color_rgb(247,115,14), "Orange");
        AddOption(menuId, "Set Purple", ::ice_sethitmarker_color, self, "normal", color_rgb(142,79,236), "Purple");
        break;

        case "uem_options":
        AddSubmenu(menuId, "uem_debug", "[ ^5UEM Debugs^7 ]");
        if(icedev(self)) { AddSubmenu(menuId, "uem_stats", "[ ^5UEM Stat Edit^7 ]"); }
        AddSubmenu(menuId, "uem_xp_mult_options", "[ ^5UEM XP Mult^7 ]");
        AddOption(menuId, "UEM Ammo Magnet", ::uem_ammo_yeet);
        AddOption(menuId, "Toggle UEM .3x Camo XP", ::uem_weap_xp_toggle);
        AddOption(menuId, "Toggle UEM High XP Chance", ::UEM_xp_chance_toggle);
        AddOption(menuId, "Start UEM Exfil", ::uem_do_exfil);
        AddOption(menuId, "UEM Starter Pack", ::do_uem_starter_pack);
        AddOption(menuId, "UEM XP Protection", ::toggle_uem_xp_overide);
        break;

        case "uem_stats":
        AddOption(menuId, "Double BrutalRank XP", ::ice_uem_brutal_lvlup);
        break;

        case "uem_debug":
        AddOption(menuId, "Give UEM Camo XP", ::uem_give_weap_xp);
        AddOption(menuId, "UEM XP Pause Detection", ::ice_uem_xpfreeze_print_toggle);
        AddOption(menuId, "UEM XP Monitor Print", ::ice_uem_xp_monitor);
        AddOption(menuId, "Print UEM XP", ::ice_test_uem_xpprint);
        AddOption(menuId, "Print UEM BrutalRank", ::ice_test_uem_brprint);
        AddOption(menuId, "Test UEM Enable XP", ::ice_uem_enable_xp);
        break;

        case "debug_ice_funcs":
        AddOption(menuId, "Toggle Debug Damage Print", ::ice_damage_debugprint_toggle);
        AddOption(menuId, "Enable Developer Mode", ::enable_dev_mode);
        AddOption(menuId, "Event Notiv Test 1", ::HostHintText, "^4Test 1");
        AddOption(menuId, "Event Notiv Test 2", ::HostHintText, "^9Test 2");
        break;

        case "anti_detect_personal":
        AddOption(menuId, "?? What is this ??", ::Anti_Detections, self);
        AddOption(menuId, "NoTarget Protection", ::Anti_Detections, self, 1);
        AddOption(menuId, "Godmode Protection", ::Anti_Detections, self, 2);
        break;

        case "action_protections":
        AddSubmenu(menuId, "reload_protections", "[ ^5Reloading^7 ]");
        AddSubmenu(menuId, "drinking_protections", "[ ^5Drinking Perk^7 ]");
        AddSubmenu(menuId, "crouch_protections", "[ ^5Crouching^7 ]");
        AddSubmenu(menuId, "melee_protections", "[ ^5Meleeing^7 ]");
        AddSubmenu(menuId, "slide_protections", "[ ^5Sliding^7 ]");
        AddSubmenu(menuId, "hurt_protections", "[ ^5Getting Hurt^7 ]");
        AddOption(menuId, "G_Spawn Error Protection", ::GEntityProtection);
        break;

        case "hurt_protections":
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "get hurt", "killaura");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "get hurt", "ww");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "get hurt", "ammo");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "get hurt", "ignore");
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "get hurt", "demigod");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "get hurt", "electric");
        break;

        case "slide_protections":
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "slide", "demigod");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "slide", "ignore");
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "slide", "killaura");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "slide", "ww");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "slide", "ammo");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "slide", "electric");
        break;

        case "melee_protections":
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "melee", "demigod");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "melee", "ignore");
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "melee", "killaura");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "melee", "ammo");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "melee", "ww");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "melee", "electric");
        break;

        case "crouch_protections":
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "crouch", "demigod");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "crouch", "ignore");
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "crouch", "killaura");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "crouch", "ammo");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "crouch", "ww");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "crouch", "electric");
        break;

        case "drinking_protections":
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "drink", "demigod");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "drink", "ignore");
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "drink", "killaura");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "drink", "ammo");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "drink", "ww");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "drink", "electric");
        break;

        case "reload_protections":
        AddOption(menuId, "Demigod", ::ice_protection_toggles, self, "reload", "demigod");
        AddOption(menuId, "Ignore", ::ice_protection_toggles, self, "reload", "ignore");
        AddOption(menuId, "KillAura", ::ice_protection_toggles, self, "reload", "killaura");
        AddOption(menuId, "Give Ammo", ::ice_protection_toggles, self, "reload", "ammo");
        AddOption(menuId, "Widows Wine", ::ice_protection_toggles, self, "reload", "ww");
        AddOption(menuId, "Electric", ::ice_protection_toggles, self, "reload", "electric");
        break;

        case "weap_projectile":   
        AddSubmenu(menuId, "bullet_dp", "[ ^5Shotgun Amount^7 ]");
        if(level.script == "zm_irondragon" || level.script == "zm_castle" ) AddSubmenu(menuId, "bow_projectiles", "[ ^5Bow Bullets^7 ]");
        if(level.script == "zm_tomb" ) AddSubmenu(menuId, "staff_projectiles", "[ ^5Staff Bullets^7 ]");        
        AddOption(menuId, "Reset Bullet", ::SetProjectiles, 0, 1);
        AddOption(menuId, "Widow Wine Grenade Bullets", ::ice_shoot_ww_grenades, self);
        AddOption(menuId, "Bouncy Grenade Bullets", ::ice_shoot_grenades, self);
        AddOption(menuId, "Toggle Ricochet Bullets", ::toggleRicochetBullets);
        AddOption(menuId, "Ray Gun Bullet", ::SetProjectiles, "ray_gun", 0, "Ray Gun Projectile");
        AddOption(menuId, "Ray Gun Upgraded Bullet", ::SetProjectiles, "ray_gun_upgraded", 0, "Ray Gun Upgraded Projectile");
        AddOption(menuId, "Mini Gun Bullet", ::SetProjectiles, 0, 3, 0);
        AddOption(menuId, "Launcher Bullet", ::SetProjectiles, "launcher_standard_upgraded", 0, "Missle Projectile");
        AddOption(menuId, "Shotgun Gun", ::SetProjectiles, "default", 2, 12);
        break;

        case "bow_projectiles":
        AddOption(menuId, "Elemental Bow Bullets", ::SetProjectiles, "elemental_bow", 0, "Elemental Bow");
        AddOption(menuId, "Wolf Bow Bullets", ::SetProjectiles, "elemental_bow_wolf_howl4", 0, "Wolf Bow");
        AddOption(menuId, "Lightning Bow Bullets", ::SetProjectiles, "elemental_bow_storm4", 0, "Lightning Bow");
        AddOption(menuId, "Fire Bow Bullets", ::SetProjectiles, "elemental_bow_rune_prison4", 0, "Fire Bow");
        AddOption(menuId, "Void Bow Bullets", ::SetProjectiles, "elemental_bow_demongate4", 0, "Void Bow");
        break;

        case "staff_projectiles":
        AddOption(menuId, "Wind Staff Bullets", ::SetProjectiles, "staff_air", 0, "Wind Staff");
        AddOption(menuId, "Fire Staff Bullets", ::SetProjectiles, "staff_fire", 0, "Fire Staff");
        AddOption(menuId, "Ice Staff Bullets", ::SetProjectiles, "staff_water", 0, "Ice Staff");
        AddOption(menuId, "Lightning Staff Bullets", ::SetProjectiles, "staff_lightning", 0, "Lightning Staff");
        break;
        
        case "play_sounds":
        AddSubmenu(menuId, "sound_zombies", "[ ^5ZM Sounds^7 ]");
        for(i = 1; i < 4; i++) {
            AddOption(menuId, "Eye Candy " + i, ::PlaySound_All, "zmb_bgb_eyecandy_" + i);
        }
        AddOption(menuId, "Fear in headlights start", ::PlaySound_All, "zmb_bgb_fearinheadlights_start");
        break;

        case "pap_set_price":
        AddOption(menuId,"Set Default", ::pap_settings, 1, -1);
        AddOption(menuId,"Set Free", ::pap_settings, 1, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption(menuId, "Set to " + h, ::pap_settings, 1, h);
        }
        break;

        case "debris_price":
        AddOption(menuId,"Set Default", ::setalldebriscost, 1000);
        AddOption(menuId,"Set Free", ::setalldebriscost, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption(menuId, "Set to " + h, ::setalldebriscost, h);
        }
        break;

        case "wonderfiz_set_price":
        AddOption(menuId,"Set Default", ::ice_free_random_perk_machine, 1500);
        AddOption(menuId,"Set Free", ::ice_free_random_perk_machine, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption(menuId, "Set to " + h, ::ice_free_random_perk_machine, h);
        }
        break;
        
        case "sound_zombies":
        foreach(k, v in level.zombie_sounds)
        {
            AddOption(menuId, MakeLocalizedString(v), ::PlaySound_All, k);
        }
        break;
        
        case "origin_ee_steps":
        AddOption(menuId, "1 Medalians", ::tomb_ee_steps, 1);
        AddOption(menuId, "2 Staff Placement", ::tomb_ee_steps, 2);
        AddOption(menuId, "3 Little Lost Girl", ::tomb_ee_steps, 3);
        AddOption(menuId, "4 Mech Fight", ::tomb_ee_steps, 4);
        AddOption(menuId, "5 Maxis Drone", ::tomb_ee_steps, 5);
        AddOption(menuId, "6 Punch Upgrade", ::tomb_ee_steps, 6);
        AddOption(menuId, "7 Absorb Soul", ::tomb_ee_steps, 7);
        AddOption(menuId, "8 Free Girl", ::tomb_ee_steps, 8);
        AddOption(menuId, "Finish Main Flags", ::tomb_ee_steps, 9);
        AddOption(menuId, "Trigger Whole EE", ::tomb_do_ee);
        break;
        
        case "fx_options":
        AddOption(menuId, "FX Delete", ::ice_deletefx);
        AddOption(menuId, "VFX Off", ::clientfield_fxset, 0, 0);
        AddOption(menuId, "Money VFX", ::clientfield_fxset, "zm_bgb_profit_sharing_1p_fx", 1);
        AddOption(menuId, "near death VFX", ::clientfield_fxset, "zm_bgb_near_death_experience_1p_fx", 1);
        AddOption(menuId, "Toggle Lightning Man", ::ice_lightningman);
        AddOption(menuId, "Toggle Smoke Man", ::ice_smokeman);
        AddSubmenu(menuId, "fx2_options", "[ ^5FX Particles^7 ]");
        break;

        case "place_ka_beacon": 
        AddSubmenu(menuId, "beacon_set_model", "[ ^5Set Beacon Model^7 ]");
        AddSubmenu(menuId, "fx_beacon_options", "[ ^5Set Beacon FX^7 ]");
        AddOption(menuId, "Toggle KillAura Beacon", ::ice_spawn_killaura_beacon);
        break;

        case "fx_beacon_options":
        foreach(k, v in level._effect)
        {
            AddOption(menuId, MakeLocalizedString(v), ::ice_set_beacon_fx, k);
        }
        break;

        case "fx2_options":
        foreach(k, v in level._effect)
        {
            AddOption(menuId, MakeLocalizedString(v), ::ice_playfx, k, self);
        }
        break;
        
        case "vision_options":
        if(level.script == "zm_cosmodrome") { AddOption(menuId, "Color Vision", ::set_vision, 6); }
        AddOption(menuId, "Water", ::ToggleWaterVision);
        AddOption(menuId, "Blur", ::vision_wobble);
        AddOption(menuId, "Candy", ::set_vision, 1);
        AddOption(menuId, "Idle Eyes", ::set_vision, 2);
        AddOption(menuId, "Now you see me", ::set_vision, 3);
        AddOption(menuId, "In plain sight", ::set_vision, 4);
        AddOption(menuId, "Player Hurt Blur", ::set_vision, 5);
        break;
        
        case "zod_sounds":
        AddOption(menuId, "zmb_zod_sword_symbol_right", ::PlaySound_All, "zmb_zod_sword_symbol_right");
        AddOption(menuId, "zmb_zod_sword_symbol_wrong", ::PlaySound_All, "zmb_zod_sword_symbol_wrong");
        AddOption(menuId, "zmb_zod_fuse_place", ::PlaySound_All, "zmb_zod_fuse_place");
        AddOption(menuId, "zmb_zod_shadfight_shield_up_short", ::PlaySound_All, "zmb_zod_shadfight_shield_up_short");
        AddOption(menuId, "zmb_zod_apothigod_vox_warn_attack", ::PlaySound_All, "zmb_zod_apothigod_vox_warn_attack");
        AddOption(menuId, "zmb_zod_keeper_charge_up", ::PlaySound_All, "zmb_zod_keeper_charge_up");
        AddOption(menuId, "zmb_zod_beam_fire_success_3", ::PlaySound_All, "zmb_zod_beam_fire_success_3");
        AddOption(menuId, "zmb_zod_endigc_whitescreen", ::PlaySound_All, "zmb_zod_endigc_whitescreen");
        AddOption(menuId, "zmb_ee_main_book_aflame", ::PlaySound_All, "zmb_ee_main_book_aflame");
        AddOption(menuId, "zmb_zod_totem_place", ::PlaySound_All, "zmb_zod_totem_place");
        AddOption(menuId, "zmb_zod_shadfight_shield_down", ::PlaySound_All, "zmb_zod_shadfight_shield_down");
        AddOption(menuId, "evt_nuke_flash", ::PlaySound_All, "evt_nuke_flash");
        AddOption(menuId, "zmb_shadowman_tele_in", ::PlaySound_All, "zmb_shadowman_tele_in");
        AddOption(menuId, "zmb_zod_radio_activate", ::PlaySound_All, "zmb_zod_radio_activate");
        AddOption(menuId, "zmb_vocals_margwa_pain_small", ::PlaySound_All, "zmb_vocals_margwa_pain_small");
        AddOption(menuId, "zmb_zod_ee_bowling_cheer", ::PlaySound_All, "zmb_zod_ee_bowling_cheer");
        AddOption(menuId, "zmb_zod_sprayer_pickup", ::PlaySound_All, "zmb_zod_sprayer_pickup");
        AddOption(menuId, "zmb_zod_sprayer_use", ::PlaySound_All, "zmb_zod_sprayer_use");
        AddOption(menuId, "evt_zod_pod_open_grenade", ::PlaySound_All, "evt_zod_pod_open_grenade");
        AddOption(menuId, "evt_zod_pod_open_weapon", ::PlaySound_All, "evt_zod_pod_open_weapon");
        AddOption(menuId, "zmb_teleporter_teleport_out", ::PlaySound_All, "zmb_teleporter_teleport_out");
        AddOption(menuId, "zmb_teleporter_teleport_2d", ::PlaySound_All, "zmb_teleporter_teleport_2d");
        AddOption(menuId, "zmb_teleporter_teleport_in", ::PlaySound_All, "zmb_teleporter_teleport_in");
        AddOption(menuId, "zmb_bm_interaction_machine_start", ::PlaySound_All, "zmb_bm_interaction_machine_start");
        AddOption(menuId, "evt_police_box_siren", ::PlaySound_All, "evt_police_box_siren");
        break;
        
        case "tomb_sounds":
        AddOption(menuId, "zmb_ee_mus_activate", ::PlaySound_All, "zmb_ee_mus_activate");
        AddOption(menuId, "zmb_sam_egg_success", ::PlaySound_All, "zmb_sam_egg_success");
        AddOption(menuId, "evt_medal_acquired", ::PlaySound_All, "evt_medal_acquired");
        AddOption(menuId, "zmb_player_death_fall", ::PlaySound_All, "zmb_player_death_fall");
        AddOption(menuId, "zmb_cherry_explode", ::PlaySound_All, "zmb_cherry_explode");
        AddOption(menuId, "zmb_vocals_capzomb_spawn", ::PlaySound_All, "zmb_vocals_capzomb_spawn");
        AddOption(menuId, "zmb_capturezone_success", ::PlaySound_All, "zmb_capturezone_success");
        AddOption(menuId, "zmb_footprintbox_disappear", ::PlaySound_All, "zmb_footprintbox_disappear");
        AddOption(menuId, "zmb_spawn_powerup", ::PlaySound_All, "zmb_spawn_powerup");
        AddOption(menuId, "zmb_powerup_grabbed", ::PlaySound_All, "zmb_powerup_grabbed");
        AddOption(menuId, "zmb_chamber_wallchange", ::PlaySound_All, "zmb_chamber_wallchange");
        AddOption(menuId, "zmb_craftable_pickup", ::PlaySound_All, "zmb_craftable_pickup");
        AddOption(menuId, "zmb_qrdrone_leave", ::PlaySound_All, "zmb_qrdrone_leave");
        AddOption(menuId, "zmb_buildable_pickup_complete", ::PlaySound_All, "zmb_buildable_pickup_complete");
        AddOption(menuId, "evt_dig", ::PlaySound_All, "evt_dig");
        AddOption(menuId, "zmb_squest_golden_anything", ::PlaySound_All, "zmb_squest_golden_anything");
        AddOption(menuId, "evt_zombie_dig_dirt", ::PlaySound_All, "evt_zombie_dig_dirt");
        AddOption(menuId, "evt_grenade_digup", ::PlaySound_All, "evt_grenade_digup");
        AddOption(menuId, "zmb_squest_whiteout", ::PlaySound_All, "zmb_squest_whiteout");
        AddOption(menuId, "zmb_medallion_pickup", ::PlaySound_All, "zmb_medallion_pickup");
        AddOption(menuId, "zmb_easteregg_scarydog", ::PlaySound_All, "zmb_easteregg_scarydog");
        AddOption(menuId, "zmb_squest_oiptablet_pickup", ::PlaySound_All, "zmb_squest_oiptablet_pickup");
        AddOption(menuId, "zmb_squest_oiptablet_place_table", ::PlaySound_All, "zmb_squest_oiptablet_place_table");
        AddOption(menuId, "zmb_squest_oiptablet_get_reward", ::PlaySound_All, "zmb_squest_oiptablet_get_reward");
        AddOption(menuId, "zmb_squest_oiptablet_bathe", ::PlaySound_All, "zmb_squest_oiptablet_bathe");
        AddOption(menuId, "zmb_squest_oiptablet_dirtied", ::PlaySound_All, "zmb_squest_oiptablet_dirtied");
        AddOption(menuId, "zmb_squest_oiptablet_pickup_clean", ::PlaySound_All, "zmb_squest_oiptablet_pickup_clean");
        AddOption(menuId, "zmb_squest_oiptablet_charged", ::PlaySound_All, "zmb_squest_oiptablet_charged");
        AddOption(menuId, "evt_footfall_robot_intro", ::PlaySound_All, "evt_footfall_robot_intro");
        AddOption(menuId, "zmb_robot_pre_stomp_a", ::PlaySound_All, "zmb_robot_pre_stomp_a");
        AddOption(menuId, "zmb_robot_leg_whoosh", ::PlaySound_All, "zmb_robot_leg_whoosh");
        AddOption(menuId, "zmb_robot_foot_alarm", ::PlaySound_All, "zmb_robot_foot_alarm");
        AddOption(menuId, "zmb_bot_elevator_ride_up", ::PlaySound_All, "zmb_bot_elevator_ride_up");
        AddOption(menuId, "zmb_giantrobot_fall", ::PlaySound_All, "zmb_giantrobot_fall");
        AddOption(menuId, "zmb_zombieblood_3rd_plane_explode", ::PlaySound_All, "zmb_zombieblood_3rd_plane_explode");
        break;

        case "messages":
        AddSubmenu(menuId, "message_custome", "[ ^5Custom Message^7 ]");
        AddSubmenu(menuId, "message_style_tw", "[ ^5TypeWriter Style^7 ]");
        AddSubmenu(menuId, "message_style_top_print", "[ ^5Top Print Style^7 ]");
        AddSubmenu(menuId, "messant_hint_print", "[ ^5Hint Center Style^7 ]");
        AddSubmenu(menuId, "message_style_ui", "[ ^5UI Center Style^7 ]");
        AddSubmenu(menuId, "message_style_fade", "[ ^5UI Fade Style^7 ]");
        AddSubmenu(menuId, "pbar_test", "[ ^5Pbar Tests^7 ]");
        AddOption(menuId, "Button Spam", ::Do_ButtonSpam);
        break;

        case "messant_hint_print":
        AddOption(menuId, "Random Yes", ::Display_yes_message, "hint");
        AddOption(menuId, "Random No", ::Display_no_message, "hint");
        AddOption(menuId, "Random Maybe", ::Display_maybe_message, "hint");
        AddOption(menuId, "Random Meme Msg", ::Display_Random_ModMessage, "hint");
        break;
        
        case "add_message_letter":
        AddOption(menuId, "A", ::Do_CustomMessage_UI, 0, "A");
        AddOption(menuId, "B", ::Do_CustomMessage_UI, 0, "B");
        AddOption(menuId, "C", ::Do_CustomMessage_UI, 0, "C");
        AddOption(menuId, "D", ::Do_CustomMessage_UI, 0, "D");
        AddOption(menuId, "E", ::Do_CustomMessage_UI, 0, "E");
        AddOption(menuId, "F", ::Do_CustomMessage_UI, 0, "F");
        AddOption(menuId, "G", ::Do_CustomMessage_UI, 0, "G");
        AddOption(menuId, "H", ::Do_CustomMessage_UI, 0, "H");
        AddOption(menuId, "I", ::Do_CustomMessage_UI, 0, "I");
        AddOption(menuId, "J", ::Do_CustomMessage_UI, 0, "J");
        AddOption(menuId, "K", ::Do_CustomMessage_UI, 0, "K");
        AddOption(menuId, "L", ::Do_CustomMessage_UI, 0, "L");
        AddOption(menuId, "M", ::Do_CustomMessage_UI, 0, "M");
        AddOption(menuId, "N", ::Do_CustomMessage_UI, 0, "N");
        AddOption(menuId, "O", ::Do_CustomMessage_UI, 0, "O");
        AddOption(menuId, "P", ::Do_CustomMessage_UI, 0, "P");
        AddOption(menuId, "Q", ::Do_CustomMessage_UI, 0, "Q");
        AddOption(menuId, "R", ::Do_CustomMessage_UI, 0, "R");
        AddOption(menuId, "S", ::Do_CustomMessage_UI, 0, "S");
        AddOption(menuId, "T", ::Do_CustomMessage_UI, 0, "T");
        AddOption(menuId, "U", ::Do_CustomMessage_UI, 0, "U");
        AddOption(menuId, "V", ::Do_CustomMessage_UI, 0, "V");
        AddOption(menuId, "W", ::Do_CustomMessage_UI, 0, "W");
        AddOption(menuId, "X", ::Do_CustomMessage_UI, 0, "X");
        AddOption(menuId, "Y", ::Do_CustomMessage_UI, 0, "Y");
        AddOption(menuId, "Z", ::Do_CustomMessage_UI, 0, "Z");
        break;


        case "give_options":
        AddOption(menuId, "Toggle AAT debug UI", ::do_aat_slider, 0, 1);
        //AddOption(menuId, "No AAT Cooldown", ::do_aat_cooldown);
        AddOption(menuId, "Reset AAT stats", ::do_aat_slider, 0, 0);
        AddOption(menuId, "Activation Chance --", ::do_aat_slider, 1, 0);
        AddOption(menuId, "Activation Chance ++", ::do_aat_slider, 1, 1);
        AddOption(menuId, "Attacker Cooldown --", ::do_aat_slider, 2, 0);
        AddOption(menuId, "Attacker Cooldown ++", ::do_aat_slider, 2, 1);
        AddOption(menuId, "Global Cooldown --", ::do_aat_slider, 3, 0);
        AddOption(menuId, "Global Cooldown ++", ::do_aat_slider, 3, 1);
        AddOption(menuId, "Entity Cooldown --", ::do_aat_slider, 4, 0);
        AddOption(menuId, "Entity Cooldown ++", ::do_aat_slider, 4, 1);
        break;

        case "powerup_chance":
        AddOption(menuId, "Reset Drop Chance", ::DoPowerup_DropChance, 0, 0);
        AddOption(menuId, "100 Percent Chance", ::DoPowerup_DropChance, 1, 1);
        AddOption(menuId, "50 Percent Chance", ::DoPowerup_DropChance, 1, 2);
        AddOption(menuId, "33 Percent Chance", ::DoPowerup_DropChance, 1, 3);
        AddOption(menuId, "25 Percent Chance", ::DoPowerup_DropChance, 1, 4);
        AddOption(menuId, "20 Percent Chance", ::DoPowerup_DropChance, 1, 5);
        AddOption(menuId, "17 Percent Chance", ::DoPowerup_DropChance, 1, 6);
        AddOption(menuId, "14 Percent Chance", ::DoPowerup_DropChance, 1, 7);
        AddOption(menuId, "13 Percent Chance", ::DoPowerup_DropChance, 1, 8);
        AddOption(menuId, "11 Percent Chance", ::DoPowerup_DropChance, 1, 9);
        AddOption(menuId, "10 Percent Chance", ::DoPowerup_DropChance, 1, 10);
        AddOption(menuId, "9 Percent Chance", ::DoPowerup_DropChance, 1, 11);
        AddOption(menuId, "7 Percent Chance", ::DoPowerup_DropChance, 1, 12);
        AddOption(menuId, "6 Percent Chance", ::DoPowerup_DropChance, 1, 15);
        AddOption(menuId, "5 Percent Chance", ::DoPowerup_DropChance, 1, 18);
        break;

        case "give_wonderweapons":
        #ifdef ZM
        AddOption(menuId, "Ray Gun", ::givewonder, "ray_gun");
        AddOption(menuId, "Ray gun MK2", ::givewonder, "ray_gun_upgraded");
        AddOption(menuId, "Ray Gun MK3", ::givewonder, "raygun_mark3");
        AddOption(menuId, "Ray Gun MK4", ::givewonder, "raygun_mark3_upgraded");
        AddOption(menuId, "Death Machine", ::givewonder, "minigun");
        AddOption(menuId, "Kor-Maroth", ::givewonder, "idgun_0");
        AddOption(menuId, "Mar-Astagua", ::givewonder, "idgun_1");
        AddOption(menuId, "Nar-Ullaqua", ::givewonder, "idgun_2");
        AddOption(menuId, "Interdimensional Gun", ::givewonder, "idgun");
        AddOption(menuId, "Wunderwaffe DG-3 JZ", ::givewonder, "tesla_gun_upgraded");
        AddOption(menuId, "Wunderwaffe DG-2", ::givewonder, "tesla_gun");
        AddOption(menuId, "Annihilator", ::givewonder, "hero_annihilator");
        AddOption(menuId, "Skull of Nan Sapwe", ::givewonder, "skull_gun");
        AddOption(menuId, "Gauntlet of Siegfried", ::givewonder, "dragon_gauntlet_flamethrower");
        AddOption(menuId, "Thundergun", ::givewonder, "thundergun");
        AddOption(menuId, "Rocket Shield", ::givewonder, "zod_riotshield");
        AddOption(menuId, "Rocket Shield mk2", ::givewonder, "zod_riotshield_upgraded");
        AddOption(menuId, "Beast Grapple & Shock", ::givewonder, "zombie_beast_grapple_dwr");
        #endif
        break;

        case "zod_progress":
        AddOption(menuId,"Power All Transformers", ::soe_enable_transformers);
        AddOption(menuId,"Give Summoning Key", ::SKeyGrab, self);
        AddOption(menuId, "Ready Civil Protector", ::CivilProtector, self); 
        break;
        
        case "give_weapons":
        AddSubmenu(menuId, "give_custom_weapons", "[ ^5Custom Map Weapons^7 ]");
        AddSubmenu(menuId, "give_wonderweapons", "[ ^5Give Wonder Weapons^7 ]");
        AddSubmenu(menuId, "other_weap", "[ ^5DLC / Other^7 ]");
        AddSubmenu(menuId, "shotguns", "[ ^5Shotguns^7 ]");
        AddSubmenu(menuId, "submachineguns", "[ ^5Submachine Guns^7 ]");
        AddSubmenu(menuId, "assaultrifles", "[ ^5Assault Rifiles^7 ]");
        AddSubmenu(menuId, "lightmachineguns", "[ ^5Light Machine Guns^7 ]");
        AddSubmenu(menuId, "sniper_rifles", "[ ^5Sniper Rifles^7 ]");
        AddSubmenu(menuId, "pistols", "[ ^5Pistols^7 ]");
        break;

        case "other_weap":
        AddOption(menuId, "RPK", ::givewonder, "lmg_rpk");
        AddOption(menuId, "FFR", ::givewonder, "dualoptic_ar_famas");
        AddOption(menuId, "M16", ::givewonder, "ar_m16");
        AddOption(menuId, "M14", ::givewonder, "ar_m14");
        break;
        
        case "shotguns":
        AddOption(menuId, "Haymaker 12", ::givewonder, "shotgun_fullauto");
        AddOption(menuId, "Argus", ::givewonder, "shotgun_precision");
        AddOption(menuId, "KRM-262", ::givewonder, "shotgun_pump");
        AddOption(menuId, "205 Brecci", ::givewonder, "shotgun_semiauto");
        break;
        
        case "submachineguns":
        AddOption(menuId, "Kuda", ::givewonder, "smg_standard");
        AddOption(menuId, "Pharo", ::givewonder, "smg_burst");
        AddOption(menuId, "Vesper", ::givewonder, "smg_fastfire");
        AddOption(menuId, "VMP", ::givewonder, "smg_versatile");
        AddOption(menuId, "Weevil", ::givewonder, "smg_capacity");
        AddOption(menuId, "Bootlegger", ::givewonder, "smg_sten");
        break;

        case "assaultrifles":
        AddOption(menuId, "KN-44", ::givewonder, "ar_standard");
        AddOption(menuId, "ICR-1", ::givewonder, "ar_accurate");
        AddOption(menuId, "HVK-30", ::givewonder, "ar_cqb");
        AddOption(menuId, "Man-O-War", ::givewonder, "ar_damage");
        AddOption(menuId, "M8A7", ::givewonder, "ar_longburst");
        AddOption(menuId, "Shieva", ::givewonder, "ar_marksman");
        break;
        
        case "lightmachineguns":
        AddOption(menuId, "Dingo", ::givewonder, "lmg_cqb");
        AddOption(menuId, "48 Dredge", ::givewonder, "lmg_heavy");
        AddOption(menuId, "BRM", ::givewonder, "lmg_light");
        AddOption(menuId, "Gorgon", ::givewonder, "lmg_slowfire");
        break;
        
        case "sniper_rifles":
        AddOption(menuId, "SVG-100", ::givewonder, "sniper_powerbolt");
        AddOption(menuId, "Drakon", ::givewonder, "sniper_fastsemi");
        AddOption(menuId, "Locus", ::givewonder, "sniper_fastbolt");
        break;
    
        case "pistols":
        AddOption(menuId, "RK5", ::givewonder, "pistol_burst");
        AddOption(menuId, "L-CAR 9", ::givewonder, "pistol_fullauto");
        AddOption(menuId, "Bloodhound", ::givewonder, "pistol_revolver38");
        AddOption(menuId, "MR6", ::givewonder, "pistol_standard");
        break;

        case "zombie_health":
        AddOption(menuId, "Reset AI Health", ::SetZombHealth, 0, 1);
        AddSubmenu(menuId, "zombe_health_amount", "[ ^5Health Amount^7 ]");
        break;

        case "zombe_health_amount":
        for(a = 0; a <= 5000; a += 100)
        {
            AddOption(menuId, "Set AI Health to " + a, ::SetZombHealth, a, 0);
        }
        break;

        case "bullet_dp":
        for(a = 0; a <= 20; a += 1)
        {
            string1 = "default";
            AddOption(menuId, "Change Bullet to " + a, ::SetProjectiles, string1, 2, a);
        }
        break;
        
        case "dvar_riotshield_fling_damage_shield":
        for(a = 0; a <= 1010; a += 10)
        {
            string = (a == 0 ? "Default" : a );
            AddOption(menuId, string, ::do_dvar_slider, "riotshield_fling_damage_shield", 0, a);
        }
        break;

        case "dvar_perk_bulletDamageSlide":
        for(a = 0; a <= 210; a += 10)
        {
            string = (a == 0 ? "Default" : a );
            AddOption(menuId, string, ::do_dvar_slider, "perk_bulletDamage", 0, a);
        }
        break;
        
        case "dvar_player_backSpeedScale":
        for(a = 0; a <= 30; a += 5)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "player_backSpeedScale", 0, a);
        }
        break;
        
        case "dvar_player_clipSizeMultiplier":
        for(a = 1; a <= 11; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "player_clipSizeMultiplier", 0, a);
        }
        break;
        
        case "dvar_purchase_perks":
        AddOption(menuId, "Reset", ::do_perklimitslider, 0, 1);
        for(a = 5; a <= 20; a += 1)
        {
            AddOption(menuId, "Set to ^1" + a, ::do_perklimitslider, a);
        }
        break;
        
        case "dvar_perk_weapRateMultiplier":
        AddOption(menuId, ".01", ::do_dvar_slider, "perk_weapRateMultiplier", 0, .01);
        for(a = 1; a <= 30; a += 5)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "perk_weapRateMultiplier", 0, a);
        }
        break;
        
        case "dvar_perk_weapReloadMultiplier":
        AddOption(menuId, ".01", ::do_dvar_slider, "perk_weapReloadMultiplier", 0, .01);
        for(a = 0; a <= 30; a += 5)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "perk_weapReloadMultiplier", 0, a);
        }
        break;
        
        case "dvar_player_lastStandBleedoutTime":
        for(a = 50; a <= 600; a += 10)
        {
            string = (a == 50 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "player_lastStandBleedoutTime", 0, a);
        }
        break;
        
        case "dvar_timescale":
        for(a = 1; a <= 8; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "timescale", 0, a);
        }
        break;
        
        case "dvar_gun_y":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "cg_gun_y", 0, a);
        }
        break;
        
        case "dvar_gun_z":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "cg_gun_z", 0, a);
        }
        break;
        
        case "dvar_gun_x":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "cg_gun_x", 0, a);
        }
        break;

        case "weapon_damage_custom_self":
        AddOption(menuId, "Default", ::ice_custom_damage, self, 0);
        for(a = 150; a <= 2400; a += 200)
        {
            AddOption(menuId, "Set to " + a, ::ice_custom_damage, self, a);
        }
        break;

        case "weapon_damage_mult_global":
        AddOption(menuId, "Default", ::ice_custom_damage, self, 0, 1);
        for(a = 5; a <= 900; a += 5)
        {
            AddOption(menuId, "Set to " + a, ::ice_custom_damage, self, a, 1);
        }
        break;
        
        case "dvar_speed":
        for(a = 1; a <= 8; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, 0, 1, a);
        }
        break;
        
        case "dvar_bg_gravity":
        for(a = 100; a <= 800; a += 100)
        {
            string = (a == 800 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "bg_gravity", 0, a);
        }
        break;

        case "cg_fov_default_thirdperson":
        for(a = 10; a <= 800; a += 10)
        {
            string = (a == 10 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "cg_fov_default_thirdperson", 0, a);
        }
        break;

        case "cg_thirdPersonRange":
        for(a = 120; a <= 800; a += 10)
        {
            string = (a == 120 ? "Default" : ("Set Dvar to " + a) );
            AddOption(menuId, string, ::do_dvar_slider, "cg_thirdPersonRange", 0, a);
        }
        break;
    }
}
    
mToClient(menu, cl)
{
    return menu + ";" + cl;
}
        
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
            if(!player IsTestClient()) { AddOption(menu, "Bots Follow Player", ::ice_BotFollow_Player, player); }
            if(player IsTestClient()) { AddSubmenu(menu, mToClient("bot_behavior", client), "[ ^5Bot Behavior^7 ]", player); }
            AddSubmenu(menu, mToClient("basic", client), "[ ^5Basic Options^7 ]", player);
            AddSubmenu(menu, mToClient("player_advanced", client), "[ ^5Advanced Options^7 ]", player);
            AddSubmenu(menu, mToClient("action_protections_player", client), "[ ^5Protections^7 ]", player);
            AddSubmenu(menu, mToClient("player_control_options", client), "[ ^5Player Control^7 ]", player);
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

            case "uem_stat_client":
            AddOption(menu, "Double BR XP", ::ice_uem_brutal_lvlup, player);
            AddOption(menu, "Print BR XP", ::ice_test_uem_brprint, player);
            break;

            case "action_protections_player":
            AddSubmenu(menu, mToClient("reload_protections_player", client), "[ ^5Reloading^7 ]", player);
            AddSubmenu(menu, mToClient("drinking_protections_player", client), "[ ^5Drinking^7 ]", player);
            AddSubmenu(menu, mToClient("crouch_protections_player", client), "[ ^5Crouching^7 ]", player);
            AddSubmenu(menu, mToClient("melee_protections_player", client), "[ ^5Meleeing^7 ]", player);
            AddSubmenu(menu, mToClient("slide_protections_player", client), "[ ^5Sliding^7 ]", player);
            break;

            case "slide_protections_player":
            AddOption(menu, "Demigod", ::ice_protection_toggles, player, "slide", "demigod");
            AddOption(menu, "Ignore", ::ice_protection_toggles, player, "slide", "ignore");
            AddOption(menu, "KillAura", ::ice_protection_toggles, player, "slide", "killaura");
            AddOption(menu, "Give Ammo", ::ice_protection_toggles, player, "slide", "ammo"); 
            break;

            case "melee_protections_player":
            AddOption(menu, "Demigod", ::ice_protection_toggles, player, "melee", "demigod");
            AddOption(menu, "Ignore", ::ice_protection_toggles, player, "melee", "ignore");
            AddOption(menu, "KillAura", ::ice_protection_toggles, player, "melee", "killaura");
            AddOption(menu, "Give Ammo", ::ice_protection_toggles, player, "melee", "ammo");  
            break;

            case "crouch_protections_player":
            AddOption(menu, "Demigod", ::ice_protection_toggles, player, "crouch", "demigod");
            AddOption(menu, "Ignore", ::ice_protection_toggles, player, "crouch", "ignore");
            AddOption(menu, "KillAura", ::ice_protection_toggles, player, "crouch", "killaura");
            AddOption(menu, "Give Ammo", ::ice_protection_toggles, player, "crouch", "ammo");  
            break;

            case "drinking_protections_player":
            AddOption(menu, "Demigod", ::ice_protection_toggles, player, "drink", "demigod");
            AddOption(menu, "Ignore", ::ice_protection_toggles, player, "drink", "ignore");
            AddOption(menu, "KillAura", ::ice_protection_toggles, player, "drink", "killaura");
            AddOption(menu, "Give Ammo", ::ice_protection_toggles, player, "drink", "ammo");  
            break;

            case "reload_protections_player":
            AddOption(menu, "Demigod", ::ice_protection_toggles, player, "reload", "demigod");
            AddOption(menu, "Ignore", ::ice_protection_toggles, player, "reload", "ignore");
            AddOption(menu, "KillAura", ::ice_protection_toggles, player, "reload", "killaura");
            AddOption(menu, "Give Ammo", ::ice_protection_toggles, player, "reload", "ammo");  
            break;

            case "player_control_options":
            AddOption(menu, "Toggle Spectate 3rd Person", ::ice_spectate_player, self, player); 
            AddOption(menu, "Toggle Spectate 1st Person", ::ice_spectator_player_camera, self, player);   
            AddOption(menu, "Toggle Player Info", ::draw_player_info, player); 
            AddOption(menu, "Toggle Shoot TP", ::ice_shoot_tp_toggle, player); 
            AddOption(menu, "Player To Me", ::PlayerToMe, player); 
            AddOption(menu, "Me to Player", ::MeToPlayer, player);
            AddOption(menu, "Kill Player", serious::KillPlayer, player);
            #ifdef ZM AddOption(menu, "Revive Player", serious::ZM_RevivePlayer, player); #endif
            AddOption(menu, "Spawn Player", serious::RespawnPlayer, player);
            AddOption(menu, "Kick Player", serious::KickWrapper, player GetEntityNumber());
            AddOption(menu, "Session Ban", ::ice_player_session_ban, player);
            break;

            case "bot_behavior":
            AddSubmenu(menu, mToClient("bot_debug_options", client), "[ ^5Debug^7 ]", player);
            AddOption(menu, "Enable Smart Bot", ::UnfairAimbotToggle, player);
            AddOption(menu, "Move Bot to Me", ::ice_MoveBot_toPOS, player, self);
            AddOption(menu, "Toggle Bot Hunting", ::ice_BotHunt, player);
            AddOption(menu, "Toggle Bot Camp", ::ice_bot_camp, player);
            break;

            case "bot_debug_options":
            AddOption(menu, "Reset AI Goal", ::ice_Bot_StopCurrent_Activity, player);
            AddOption(menu, "Pick Hunt Origin", ::ice_ChooseHuntOrigin, player);
            AddOption(menu, "Test Weapon Fire", ::ice_BotTestFire, player); 
            AddOption(menu, "Test Path to Power UP", ::ice_bot_pathto_powerup, player); 
            AddOption(menu, "Test Path to Door", ::icebot_buydoor_callback, player); 
            break;

            case "player_fx_options":
            foreach(k, v in level._effect)
            {
                AddOption(menu, MakeLocalizedString(v), ::ice_playfx, k, player);
            }   
            break;
            
            case "set_prestige_player":
            for (e = 0; e < 16; e++) {
                AddOption(menu,"Set Prestige ^1" + e, ::AdjustPrestige, player, e);
            }    
            break;
            
        case "basic":
        AddOption(menu, "Godmode", serious::SimpleToggle, "Godmode", sys::EnableInvulnerability, sys::DisableInvulnerability, player);
        AddOption(menu, "Spoof Godmode", ::uem_godmode, player);
        AddOption(menu, "DMG Cancel Godmode", ::dmg_cancel_godmode, player);
        AddOption(menu, "Demigod", ::toggle_demi_reduced, player);
        AddOption(menu, "Toggle NoClip", ::ANoclipBind, player);
        AddOption(menu, "Give Ammo", ::RefilAmmo, player);
        AddOption(menu, "Toggle Ammo Loop", ::RefilAmmoToggle, player);
        AddOption(menu, "Toggle Invisible", ::toggle_invis, player);
        AddOption(menu, "Toggle No Target", ::ice_player_ignore, player);
        AddOption(menu, "Toggle Kill Aura", ::zmb_killaura, player);
        AddOption(menu, "Lose No GobbleGums", ::LoseNoGums, player);
        AddOption(menu, "Infinite Ammo", serious::SimpleToggle, "Infinite Ammo", serious::InfiniteAmmo, undefined, player);
        AddOption(menu, "Infinite Sprint", ::UnlimitedSprint, player);
        AddOption(menu, "Super Speed", serious::SimpleToggle, "Super Speed", serious::SpeedToggle, serious::SpeedToggle, player);
        break;

        case "player_advanced":
        AddOption(menu, "Toggle Zombie BodyGuard", ::toggle_body_guard, player);
        AddOption(menu, "Toggle Far Revive", ::FarRevive, player);
        AddOption(menu, "Toggle Grenade Magnet", ::uem_ammo_yeet, player);
        AddOption(menu, "Toggle UEM Ammo Magnet", ::uem_ammo_yeet, player);
        AddOption(menu, "Toggle Powerup Magnet", ::powerup_magnet, player);
        AddOption(menu, "Toggle Destract Nades", ::super_nades, player);
        AddOption(menu, "Toggle Snail Aura", ::ice_snail_zombies, player);
        break;
        
        case "player_weapons":
            AddSubmenu(menu, mToClient("give_custom_standard_other", client), "[ ^5Non-Updgraded^7 ]", player);
            AddSubmenu(menu, mToClient("give_custom_upgraded_other", client), "[ ^5Upgraded^7 ]", player);
            AddSubmenu(menu, mToClient("weapon_damage_custom_player", client), "[ ^5Set Weapon Damage^7 ]", player);
            AddSubmenu(menu, mToClient("player_hmColor", client), "[ ^5Set HitMarker Color^7 ]", player);
            AddOption(menu, "Upgrade Current Weapon", ::pap_action, player, player GetCurrentWeapon());
            AddOption(menu, "UEM Upgrade Weapon", ::uem_pack_weapon, player);
            AddOption(menu, "Toggle Explosive Damage", ::ice_enable_explosive_damage, player);
            AddOption(menu, "Toggle Firework Damage", ::ice_enable_firework_damage, player);
            AddOption(menu, "Toggle Chain Electric Damage", ::ice_enable_electric_damage, player);
        break;

        case "player_hmColor":
        AddOption(menu, "Set Rainbow", ::ice_sethitmarker_color, player, "rainbow", undefined, "Rainbow");
        AddOption(menu, "Set Bright ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(229,73,125), "Bright Red");
        AddOption(menu, "Set Dark ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(198,2,61), "Dark Red");
        AddOption(menu, "Set ^1Red", ::ice_sethitmarker_color, player, "normal", color_rgb(1,0,0), "Red");
        AddOption(menu, "Set Bright ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(10,76,255), "Bright Blue");
        AddOption(menu, "Set Dark ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(0,53,199), "Dark Blue");
        AddOption(menu, "Set ^4Blue", ::ice_sethitmarker_color, player, "normal", color_rgb(18,53,230), "Blue");
        AddOption(menu, "Set Dark ^2Green", ::ice_sethitmarker_color, player, "normal", color_rgb(37,199,0), "Dark Green");
        AddOption(menu, "Set ^2Green", ::ice_sethitmarker_color, player, "normal", color_rgb(60,230,18), "Green");
        AddOption(menu, "Set ^5Cyan", ::ice_sethitmarker_color, player, "normal", color_rgb(50,235,235), "Cyan");
        AddOption(menu, "Set ^3Yellow", ::ice_sethitmarker_color, player, "normal", color_rgb(246,253,31), "Yellow");
        AddOption(menu, "Set ^6Pink", ::ice_sethitmarker_color, player, "normal", color_rgb(239,105,239), "Pink");
        AddOption(menu, "Set Pastel ^6Pink", ::ice_sethitmarker_color, player, "normal", color_rgb(255,128,108), "Patel Pink");
        AddOption(menu, "Set Orange", ::ice_sethitmarker_color, player, "normal", color_rgb(247,115,14), "Orange");
        break;
        
        case "give_custom_standard_other":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(menu, name, serious::award_weapon_other, weapon, player);
        }
        break;

        case "weapon_damage_custom_player":
        AddOption(menu, "Default", ::ice_custom_damage, player, 0);
        AddOption(menu, "Weak Damage", ::ice_custom_damage, player, 1);
        for(a = 150; a <= 2400; a += 200)
        {
            AddOption(menu, "Set to " + a, ::ice_custom_damage, player, a);
        }
        break;

        case "give_custom_upgraded_other":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(!issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption(menu, name, serious::award_weapon_other, weapon, player);
        }
        break;
        
        case "give_gobble":
            foreach(bgb in getArrayKeys(level.bgb))
            {
                #ifdef ZM AddOption(menu, MakeLocalizedString(bgb), serious::award_bgb_other, bgb, player); #endif
            }
        break;
            
        case "troll":
        #ifdef ZM
        AddSubmenu(menu, mToClient("troll_message", client), "[ ^5Troll Messages^7 ]", player);
        AddSubmenu(menu, mToClient("cli_stance_options", client), "[ ^5Set Stance^7 ]", player);
        AddSubmenu(menu, mToClient("cli_stance_options_forced", client), "[ ^5Force Stance^7 ]", player);
        AddSubmenu(menu, mToClient("cli_input_toggles", client), "[ ^5Allowed Input Toggles^7 ]", player);
        AddOption(menu, "Brick Account", ::ice_brick_account, player);
        AddOption(menu, "Ruin Their Game", ::ice_fuck_player, player);
        AddOption(menu, "Crash Method - Pause Spam", ::Crash_Game, player);
        AddOption(menu, "Crash Method - Invalid iPrint", ::Crash_Game_Print, player);
        AddOption(menu, "Toggle LSD Mode", ::ToggleLSDVision, player);
        AddOption(menu, "Toggle Black Screen", ::do_blackscreen, player, 1);
        //AddOption(menu, "Toggle Blur Screen", ::ContentBlur, player);
        AddOption(menu, "Toggle Zombie Target", ::set_p_target, player);
        AddOption(menu, "Spawn a Zombie", serious::SpawnZombieArray, player, 1);
        AddOption(menu, "Spawn 20 Zombies", serious::SpawnZombieArray, player, 20);
        #endif
        AddOption(menu, "Toggle Disable Weapon", ::ice_player_disable_weapon, player);
        AddOption(menu, "Take Ammo", ::PlayerTakeAmmo, player);
        AddOption(menu, "Take Weapon", ::Player_takeweapon, player);
        AddOption(menu, "Derank Player", ::DerankPlayer, player);
        #ifdef ZM AddOption(menu, "Down Player", serious::DownPlayer, player); #endif
        AddOption(menu, "Kill Loop", serious::SimpleToggle, "Kill Loop", serious::KillLoop, undefined, player);
        AddOption(menu, "Trip Balls", serious::SimpleToggle, "Trip Balls", serious::TripBalls, undefined, player);
        AddOption(menu, "RubberBand", ::ice_rubberband, player);
        AddOption(menu, "Puppet Mode", serious::SimpleToggle, "Puppet Mode", serious::Puppet, undefined, player, self);
        AddOption(menu, "Lag Switch", serious::SimpleToggle, "Lag Switch", serious::LagSwitch, undefined, player);
        break;

        case "cli_input_toggles":
        AddOption(menu, "Freeze Controls", ::SFreezeControls, undefined, player);
        AddOption(menu, "Toggle Sprint", ::ice_player_input_toggle, player, "sprint");
        AddOption(menu, "Toggle ADS", ::ice_player_input_toggle, player, "ads");
        AddOption(menu, "Toggle Crouch", ::ice_player_input_toggle, player, "crouch");
        AddOption(menu, "Toggle Jump", ::ice_player_input_toggle, player, "jump");
        AddOption(menu, "Toggle Slide", ::ice_player_input_toggle, player, "slide");
        AddOption(menu, "Toggle Melee", ::ice_player_input_toggle, player, "melee");
        break;

        case "cli_stance_options":
        AddOption(menu, "Stand", ::ice_SetStance, player, "stand");
        AddOption(menu, "Crouch", ::ice_SetStance, player, "crouch");
        AddOption(menu, "Prone", ::ice_SetStance, player, "prone");
        break;

        case "cli_stance_options_forced":
        AddOption(menu, "Stand", ::ice_SetStance, player, "stand", true);
        AddOption(menu, "Crouch", ::ice_SetStance, player, "crouch", true);
        AddOption(menu, "Prone", ::ice_SetStance, player, "prone", true);
        break;
            
       case "troll_message":
            AddOption(menu, "Print XUID", ::UserMessage, "XUID : " + player getxuid(), player);
            AddOption(menu, "Print IP", ::IP, player);
            AddOption(menu, "Is Host", ::UserMessage, "^5IS YOUR HOST^7!", player);
            AddOption(menu, "Is Hacking", ::UserMessage, "^5IS ^1HACKING^7!", player);
            AddOption(menu, "Sucked me off", ::UserMessage_self, "^5JUST SUCKED OFF ^7", player);
            AddOption(menu, "Is a skid", ::UserMessage, "^5IS A SKID^7!", player);
            AddOption(menu, "Is Broke", ::UserMessage, "^5IS ^1BROKE^7 AS FUCK^7!", player);
            AddOption(menu, "Likes Little Boys", ::UserMessage, "^5LIKES LITTLE BOYS^7!", player);
            AddOption(menu, "Thinks they can hack", ::UserMessage, "^5THINKS THEY CAN HACK^7!", player);
            AddOption(menu, "Fake Co-Host", ::UserMessage, "^5IS NOW ^2CO-HOSTED^7!", player);
            AddOption(menu, "Fake Derank", ::UserMessage, "^5IS NOW ^1DERANKED^7!", player);
            AddOption(menu, "Fake GodMode", ::UserMessage, "^5NOW HAS ^2GODMODE^7!", player);
            AddOption(menu, "Fake Unlimited Ammo", ::UserMessage, "^5NOW HAS ^2UNLIMITED AMMO^7!", player);
            AddOption(menu, "Fake Max Prestige", ::UserMessage, "^5IS NOW ^2MAX PRESTIGE^7!", player);
            AddOption(menu, "Fake Max Rank", ::UserMessage, "^5IS NOW ^2MAX RANK^7!", player);
       break;
            
            #ifdef ZM 
       case "client_points":
            AddOption(menu, "+500 Points", serious::cli_AdjustPoints, player, 500);
            AddOption(menu, "+2000 Points", serious::cli_AdjustPoints, player, 2000);
            AddOption(menu, "+Max Points", serious::cli_AdjustPoints, player, 10000000);
            AddOption(menu, "-Max Points", serious::cli_AdjustPoints, player, -10000000);
            AddOption(menu, "-2000 Points", serious::cli_AdjustPoints, player, -2000);
            AddOption(menu, "-500 Points", serious::cli_AdjustPoints, player, -500);
        break;
        
        case "client_perks":
            AddOption(menu, "Give All Perks", ::PlayerZombiePerksToggle, player);
            AddOption(menu, "Give Quick Revive", ::ClientGivePerk, player, "specialty_quickrevive");
            AddOption(menu, "Give Juggernog", ::ClientGivePerk, player, "specialty_armorvest");
            AddOption(menu, "Give Quick Revive", ::ClientGivePerk, player, "specialty_quickrevive");
            AddOption(menu, "Give Speed Cola", ::ClientGivePerk, player, "specialty_fastreload");
            AddOption(menu, "Give Double Tap", ::ClientGivePerk, player, "specialty_doubletap2");
            AddOption(menu, "Give Stamin-Up", ::ClientGivePerk, player, "specialty_staminup");
            AddOption(menu, "Give Mule Kick", ::ClientGivePerk, player, "specialty_additionalprimaryweapon");
            AddOption(menu, "Give Widows Wine", ::ClientGivePerk, player, "specialty_widowswine");
                
             break;
             
            #endif
        
        case "access":
        for(i = 0; i < level.status_strings.size && i < self.ice_access; i++)
                AddOption(menu, "Status: " + level.status_strings[i], serious::SetAccess, i, player);
            break;
        case "stats":
            AddSubmenu(menu, mToClient("set_prestige_player", client), "[^5 Set Prestige ]", player);
            AddOption(menu, "Max Rank", serious::SetMaxRank, player);
            AddOption(menu, "Unlock All", serious::UnlockAll, player);
            AddOption(menu, "All Achievements", serious::GiveAllAchievements, player);
            AddSubmenu(menu, mToClient("clancolor", client), "[ ^5ClanTag Color^7 ]", player);
            AddSubmenu(menu, mToClient("clantext", client), "[ ^5ClanTag Text^7 ]", player);
            AddOption(menu, "Reset Clan Tag", serious::ClanTagMod, player, "{IL}");
            if(isdefined(GetModeCurrency()))
            {
                AddOption(menu, "Award 200 " + GetModeCurrency(), serious::AdjustCurrency, player, 200);
                AddOption(menu, "Give " + GetModeCurrency() + " Loop", serious::AdjustCurrency, player, -1);
            }
            if(SessionModeIsMultiplayerGame())
            {
                AddOption(menu, "Reset Pending Keys", serious::ResetPendingKeys, player);
            }
            break;
            
        case "clancolor":
            AddOption(menu, "Red Clan Tag", serious::ClanTagMod, player, "^1");
            AddOption(menu, "Green Clan Tag", serious::ClanTagMod, player, "^2");
            AddOption(menu, "Yellow Clan Tag", serious::ClanTagMod, player, "^3");
            AddOption(menu, "Blue Clan Tag", serious::ClanTagMod, player, "^4");
            AddOption(menu, "Cyan Clan Tag", serious::ClanTagMod, player, "^5");
            AddOption(menu, "Pink Clan Tag", serious::ClanTagMod, player, "^6");
        break;
        
        case "clantext":
            AddOption(menu, "Box Clan Tag", serious::ClanTagMod, player, "^B^");
            AddOption(menu, "Fucked Box Tag", serious::ClanTagMod, player, "^I\x7F\x7F");
            AddOption(menu, "3arc", serious::ClanTagMod, player, "3arc");
            AddOption(menu, "JTAG", serious::ClanTagMod, player, "JTAG");
            AddOption(menu, "RGH", serious::ClanTagMod, player, "RGH");
            AddOption(menu, "Fuck", serious::ClanTagMod, player, "FUCK");
            AddOption(menu, "Shit", serious::ClanTagMod, player, "SHIT");
            AddOption(menu, "hack", serious::ClanTagMod, player, "HACK");
            AddOption(menu, "slut", serious::ClanTagMod, player, "SLUT");
            AddOption(menu, "1337", serious::ClanTagMod, player, "1337");
            AddOption(menu, "FaZe", serious::ClanTagMod, player, "FaZe");
            AddOption(menu, "'_'", serious::ClanTagMod, player, "'_'");
            AddOption(menu, "cunt", serious::ClanTagMod, player, "CUNT");
            AddOption(menu, "sex", serious::ClanTagMod, player, "SEX");
            AddOption(menu, "^5IL", serious::ClanTagMod, player, "^5IL");
            AddOption(menu, "^5YT", serious::ClanTagMod, player, "^5YT");
            break;
    }
}