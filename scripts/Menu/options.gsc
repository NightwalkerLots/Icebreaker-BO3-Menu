precacheoptions()
{
    AddMenu("none", "main", "^5ICEBREAKER V4");
    
    if(!isdefined(self.submenu) || self.submenu == "none")
        return;
        
    menuId = self GetMenu().i;
    thread precacheoptions2();
    thread precacheoptions3();
    thread precache_personal();
    thread precache_weapons();
    switch(menuId)
    {
        case "main":
        AddOption("Allow Temporary Movement if needed.\nTo make perminant see menu options -> When-Open", menuId, "^5 Move While Open", ::MoveWithMenu);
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

        case "set_points_mult":
        AddOption("This value is global for all players", menuId, "Reset Points Mult", ::Do_PointsMult, 2);
        for(h = 50; h <= 2000; h += 50)
        {
            AddOption(undefined, menuId, "Set Point Multiplier to " + h, ::Do_PointsMult, 1, h);
        }
        break;
        
        case "map_options":
        if(level.script == "zm_zod") { AddSubmenu(menuId, "soe_options", "[ ^5Shadows of Evil^7 ]", undefined, 3); }
        else if(level.script == "zm_tomb") { AddSubmenu(menuId, "origins_options", "[ ^5Origins^7 ]", undefined, 3); }
        else if(level.script == "zm_moon") { AddSubmenu(menuId, "moon_options", "[ ^5Moon^7 ]", undefined, 3); }
        else if(level.script == "zm_cosmodrome") { AddSubmenu(menuId, "cosmodrome_options", "[ ^5Acsension^7 ]", undefined, 3); }
        else if(level.script == "zm_asylum") { AddSubmenu(menuId, "zm_asylum_options", "[ ^5Verruckt^7 ]", undefined, 3); }
        else if(level.script == "zm_theater") { AddSubmenu(menuId, "zm_theater_options", "[ ^5Kino Der Toten^7 ]", undefined, 3); }
        else if(level.script == "zm_irondragon") { AddSubmenu(menuId, "zm_castle_options", "[ ^5Iron Dragon^7 ]", undefined, 3); }
        else if(level.script == "zm_castle") { AddSubmenu(menuId, "zm_castle_options", "[ ^5Der Eisendrache^7 ]", undefined, 3); }
        else { AddSubmenu(menuId, "custom_map_scripts", "[ ^5Custom Map Scripts^7 ]", undefined, 3); }
        AddSubmenu(menuId, "map_change", "[ ^5Change Map^7 ]", undefined, 4); 
        AddSubmenu(menuId, "map_tweaks", "[ ^5Tweakables^7 ]", undefined, 3); 
        AddSubmenu(menuId, "map_freestuff", "[ ^5Free Buys^7 ]", undefined, 3); 
        AddSubmenu(menuId, "map_progress", "[ ^5Map Progress^7 ]", undefined, 3);
        AddSubmenu(menuId, "map_special_rounds", "[ ^5Toggle Special Rounds^7 ]", undefined, 3); 
        AddSubmenu(menuId, "dog_rounds", "[ ^5Dog Round Options^7 ]", undefined, 3); 
        AddSubmenu(menuId, "mystery_box", "[ ^5Mystery Box Options^7 ]", undefined, 3);
        AddOption("Also makes them un-rebuildable", menuId, "Delete All Window Barriers", ::ice_del_all_zbarriers);
        AddOption("Fog Begone!", menuId, "Toggle Fog", ::FogSlide);
        AddOption("Will cause the skybox to rotate", menuId, "Toggle Sky Rotation", ::rotsky);
        break;

        case "custom_map_scripts":
        AddOption("Works for some maps that have \nyou shoot all the hidden models", menuId, "Trigger all shootable models", ::ice_do_all_shootables);
        break;

        case "map_freestuff":
        AddOption(undefined, menuId, "Make Everything Free", ::ice_map_unlock_and_free);
        AddOption(undefined, menuId, "Free bgb Machine", ::ice_free_bgb_machine);
        AddOption(undefined, menuId, "Free MysteryBox", ::ChangeBoxPrice, 0);
        AddOption(undefined, menuId, "Free Pack-a-Punch", ::pap_settings, 1, 0);
        AddOption("Turret Traps done separately", menuId, "Free Traps", ::free_traps);
        AddOption("Like the ones in Kino", menuId, "Free AutoTurret Traps", ::ice_free_autoturret_traps);
        AddOption("Stealthy way for Cheap perks\nNot everyone uses this machine", menuId, "Free WonderFiz", ::ice_free_random_perk_machine, 0);
        AddOption("Beware custom map's shit code", menuId, "Toggle Free Wall Buys", ::free_wallbuys);
        AddOption(undefined, menuId, "Toggle Free Perks", ::free_perk_machines);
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
        AddOption("Automatically Kills Dogs \nAnd makes the dog rounds faster", menuId, "Auto-Skip Dog Rounds", ::ice_skip_dogs);
        AddOption("Ends the round and starts \na dog round", menuId, "Trigger Dog Round", ::ice_trigger_dog_round);
        AddOption("Only you see this message", menuId, "Print Next Dog Round", ::ice_print_next_doground);
        break;

        case "map_special_rounds":
        AddOption("Flying Things", menuId, "Toggle Wasp Rounds (SOE)", ::disable_special_round, "wasp");
        AddOption("MeatBalls", menuId, "Toggle Raps Rounds (SOE)", ::disable_special_round, "raps");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Dog Rounds (Theater)", ::disable_special_round, "dog");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Monkey Rounds (Ascension)", ::disable_special_round, "monkey");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Panzer Rounds (Origins)", ::disable_special_round, "mechz");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Astro Rounds", ::disable_special_round, "mechz");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Sentinel Rounds (Gorod Krovi)", ::disable_special_round, "sentinel");
        AddOption("Disable Special Rounds Entirely", menuId, "Toggle Mangler Rounds", ::disable_special_round, "mangler");
        break;

        case "map_progress":
        AddOption("Won't Skip CoolDown Unfortunately", menuId, "Link Teleporter", ::theater_link_tp);
        AddOption("Shield Parts, Staff Parts, ect...", menuId, "Give all Buildables", ::giveallbuildable);
        AddOption("Ritual Worms, Staff Crystals, Summoning Key, ect...", menuId, "Collect All Parts", ::CollectParts);
        AddOption("Includes opening debris", menuId, "Open All Doors", ::OpenTheDoors);
        AddOption("But not all doors", menuId, "Open All Debris", ::OpenAllDebris);
        AddOption("should work for all maps including custom", menuId, "Turn On Power", ::AllPower);
        AddOption("Needed for maps like SOE & origins", menuId,"Enable Solo Easter Egg", ::SoloEE, self);
        break;
        
        case "pap_options_timeout":
        for(h = 0; h <= 300; h += 10)
        {
            AddOption("Amount of time given to take \nyour gun out of the pack machine", menuId, "Set to " + h, ::pap_settings, 3, h);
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
        AddOption("Easier EE step", menuId, "Give Maxis Drone", ::givewonder, "equip_dieseldrone");
        AddOption("Able to run in mud", menuId, "Toggle No Mud Slow", ::do_no_mud_slow);
        AddOption("Powers on all generators in Origins", menuId, "Turn On Generators", ::tomb_all_gen_on);
        AddOption("Won't display on hud, but allows for digging", menuId, "Give Shovel", ::give_shovel_player, 0, self);
        AddOption("EE Melee Method", menuId, "One Inch Punch", ::givewonderNoTake, "one_inch_punch_upgraded");
        break;

        case "tomb_wheather":
        AddOption("Set weather to selected option", menuId, "Set Snow", ::tomb_set_weather, "snow");
        AddOption("Set weather to selected option", menuId, "Set Rain", ::tomb_set_weather, "rain");
        AddOption("Set weather to selected option", menuId, "Set Clear", ::tomb_set_weather, "clear");
        break;

        case "origin_perk_tp":
        AddOption("Teleport to selected perk", menuId, "Juggernog", ::ice_SetOrigin, self, (2329.12, -144.6, 139.5)); //
        AddOption("Teleport to selected perk", menuId, "Quick Revive", ::ice_SetOrigin, self, (2360.13, 5008.34, -303.8)); //
        AddOption("Teleport to selected perk", menuId, "Mule Kick", ::ice_SetOrigin, self, (-2.8, -426, -493.9)); //
        AddOption("Teleport to selected perk", menuId, "Speed Cola", ::ice_SetOrigin, self, (883.6, 3217.6, -170.7)); //
        AddOption("Teleport to selected perk", menuId, "Stamin-Up", ::ice_SetOrigin, self, (-2437.53, 49, 233.5)); //
        break;

        case "origin_crystals":
        AddOption("Give yourself selected crystal", menuId, "Fire Crystal", ::tomb_pickup_crystal, "Fire");
        AddOption("Give yourself selected crystal", menuId, "Air Crystal", ::tomb_pickup_crystal, "Air");
        AddOption("Give yourself selected crystal", menuId, "Lightning Crystal", ::tomb_pickup_crystal, "Lightning");
        AddOption("Give yourself selected crystal", menuId, "Ice Crystal", ::tomb_pickup_crystal, "Water");
        break;

        case "blackjack":
        AddOption("Open Blackjack Game UI", menuId, "Open Game", ::BlackJack, 0, 0);
        AddOption("Close Blackjack Game UI", menuId, "Close Game", ::BlackJack, 1, 0);
        AddOption("Transfer all Blackjack money to Zombie Points", menuId, "Cash Out", ::BlackJack, 6, 0);
        AddOption("Start a game of Blackjack", menuId, "Start Game", ::BlackJack, 3, 0);
        AddOption("Add another card to your hand", menuId, "Hit", ::BlackJack, 4, 0);
        AddOption("Stay at current hand amount", menuId, "Stand", ::BlackJack, 5, 0);
        AddOption("Lose current game, and only half of bet", menuId, "Surrender", ::BlackJack, 4, 1);
        AddOption("Draw Card and stand for double your bet", menuId, "Double Down", ::BlackJack, 4, 2);
        AddSubmenu(menuId, "blackjack_pos", "[ ^5Change Position^7 ]");
        AddSubmenu(menuId, "blackjack_betval", "[ ^5Change Bet Amount^7 ]");
        AddSubmenu(menuId, "blackjack_debug", "[ ^5BlackJack Debug^7 ]");
        break;

        case "blackjack_debug":
        AddOption("Developer Only", menuId, "Debug RestartGame", ::BlackJack, 9, 0);
        AddOption("Developer Only", menuId, "Add Bet val to Money", ::BlackJack, 9, 1);
        AddOption("Developer Only", menuId, "Add 1000 to Money", ::BlackJack, 9, 5);
        AddOption("Developer Only", menuId, "Unset BankRupt", ::BlackJack, 9, 2);
        AddOption("Developer Only", menuId, "Debug Win", ::BlackJack, 9, 3);
        AddOption("Developer Only", menuId, "Debug Lose", ::BlackJack, 9, 4);
        break;

        case "blackjack_pos":
        AddOption("Move Blackjack Game UI", menuId, "Move Right", ::BlackJack, 7, 0);
        AddOption("Move Blackjack Game UI", menuId, "Move Left", ::BlackJack, 7, 1);
        AddOption("Move Blackjack Game UI", menuId, "Move Up", ::BlackJack, 7, 2);
        AddOption("Move Blackjack Game UI", menuId, "Move Down", ::BlackJack, 7, 3);
        break;

        case "blackjack_betval":
        for(b = 0; b <= 2000; b += 100)
        {
            int = (b == 0 ? 50 : b);
            AddOption("Change current bet amount to value", menuId, "Bet " + int, ::BlackJack, 2, b);
        }
        break;

        case "mini_games":
        AddSubmenu(menuId, "blackjack", "[ ^5BlackJack Mini Game^7 ]");
        AddSubmenu(menuId, "dice_roll", "[ ^5Dice Mini Game^7 ]");
        AddOption(undefined, menuId, "Start Gun Game", ::gungame_init);
        break;
        
        case "menu_options":
        AddSubmenu(menuId, "menu_cosmetics", "[ ^5Cosmetic / Appearance^7 ]");
        AddSubmenu(menuId, "edit_keybinds", "[ ^5Edit Quick Binds^7 ]");
        AddSubmenu(menuId, "mini_games", "[ ^5Mini Games^7 ]");
        AddSubmenu(menuId, "draw_crosshair", "[ ^5Custom Crosshair^7 ]");
        AddSubmenu(menuId, "save_menu_config", "[ ^5Save Menu States^7 ]");
        AddSubmenu(menuId, "menu_when_open", "[ ^5When-Menu-Open Options^7 ]");
        AddSubmenu(menuId, "menu_protections_while_open", "[ ^5While-Open Protections^7 ]");
        AddOption("Notifications for player actions such as\nSpending points, Drinking Perks, Using GobbleGums, And more", menuId, "Toggle Event Notifications", ::ToggleHostNotivs);
        AddOption("Toggle ability to activate quick-binds.\nYou can edit these quick binds", menuId, "Toggle Quick Binds", ::toggle_bind_listener);
        AddOption("On by default.\nChanges Menu Select Messages back to regular iPrint messages", menuId, "Toggle LUI Alerts", ::do_lui_toggle);
        AddOption("For weirdos that scroll the wrong way", menuId, "Toggle Invert Scrolling", ::SetMenuInverted);
        AddOption("No clue", menuId, "Toggle DoF Info", ::DoFInfo);
        break;

        case "menu_protections_while_open":
        AddOption("Auto Enable/Disable Godmode\nwhile the menu is open", menuId, "Godmode Toggle", ::Toggle_godmode_menuprotec);
        AddOption("Auto Enable/Disable KillAura Godmode\nwhile the menu is open", menuId, "KillAura Toggle", ::Toggle_killaura_menuprotec);
        AddOption("Auto Enable/Disable Health-Spoof Godmode\nwhile the menu is open", menuId, "HealthSpoof Toggle", ::Toggle_Menu_HealthSpoof);
        AddOption("Auto Enable/Disable NoTarget\nwhile the menu is open. On by default", menuId, "NoTarget Toggle", ::Menu_Notarget);
        break;

        case "menu_cosmetics":
        AddSubmenu(menuId, "menu_color", "[ ^5Menu Color^7 ]");
        AddSubmenu(menuId, "menu_alpha", "[ ^5Menu Alpha^7 ]");
        AddSubmenu(menuId, "menu_pos", "[ ^5Menu Position^7 ]");
        AddSubmenu(menuId, "background_color", "[ ^5Background Color^7 ]");
        AddSubmenu(menuId, "background_alpha", "[ ^5Background Alpha^7 ]");
        AddSubmenu(menuId, "menu_icon_shader_edit", "[ ^5Change Menu Shaders^7 ]");
        AddOption("Toggle the Icons on Menu Title.", menuId, "Toggle Title Shaders", ::toggle_title_shader);
        break;

        case "menu_icon_shader_edit":
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank 1", ::ice_change_menu_shaders, "menu_zm_rank_1");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank 2", ::ice_change_menu_shaders, "menu_zm_rank_2");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank 3", ::ice_change_menu_shaders, "menu_zm_rank_3");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank 4", ::ice_change_menu_shaders, "menu_zm_rank_4");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank 5", ::ice_change_menu_shaders, "menu_zm_rank_5");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank Dead 3", ::ice_change_menu_shaders, "menu_zm_rank_3_ded");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank Dead 4", ::ice_change_menu_shaders, "menu_zm_rank_4_ded");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "ZM Rank Dead 5", ::ice_change_menu_shaders, "menu_zm_rank_5_ded");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 1", ::ice_change_menu_shaders, "rank_prestige01_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 2", ::ice_change_menu_shaders, "rank_prestige02_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 3", ::ice_change_menu_shaders, "rank_prestige03_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 4", ::ice_change_menu_shaders, "rank_prestige04_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 5", ::ice_change_menu_shaders, "rank_prestige05_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 6", ::ice_change_menu_shaders, "rank_prestige06_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 7", ::ice_change_menu_shaders, "rank_prestige07_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 8", ::ice_change_menu_shaders, "rank_prestige08_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 9", ::ice_change_menu_shaders, "rank_prestige09_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 10", ::ice_change_menu_shaders, "rank_prestige10_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 11", ::ice_change_menu_shaders, "rank_prestige11_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 12", ::ice_change_menu_shaders, "rank_prestige12_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 13", ::ice_change_menu_shaders, "rank_prestige13_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 14", ::ice_change_menu_shaders, "rank_prestige14_128");
        AddOption("Changes Menu Title Icons to Selected Value", menuId, "Prestige 15", ::ice_change_menu_shaders, "rank_prestige15_128");
        break;

        case "menu_when_open":
        AddOption("Auto Enable/Disable FreezeControls\nwhile the menu is open. On by default", menuId, "Freeze Controls when-open Toggle", ::Menu_Freeze_Controls);
        AddOption("Menu will fully close without Mini UI", menuId, "Toggle Minimize Menu", ::Toggle_Minimization);
        AddOption("On by default\nToggles this tooltip that you're reading right now", menuId, "Menu Instructions/Tips Toggle", ::Menu_Instructions);
        AddOption("On by default\nToggle the in-game UI disappearing when menu is open", menuId, "UI Hide when-open Toggle", ::Menu_Hide_UI);
        break;
        
        case "draw_crosshair":
        AddOption("Provides custom editable crosshair on screen", menuId, "Toggle Crosshair", ::crosshair, 1, 0);
        AddSubmenu(menuId, "crosshair_color", "[ ^5Crosshair Color^7 ]");
        AddSubmenu(menuId, "crosshair_length", "[ ^5Crosshair Size^7 ]");
        break;
        
        case "crosshair_length":
        AddOption(undefined, menuId, "Length ++", ::crosshair, 3, 0);
        AddOption(undefined, menuId, "Length --", ::crosshair, 3, 1);
        AddOption(undefined, menuId, "Thickness ++", ::crosshair, 4, 0);
        AddOption(undefined, menuId, "Thickness --", ::crosshair, 4, 1);
        break;

        case "menu_alpha":
        AddOption("Change Opacity", menuId, "Reset Alpha", ::SetMenuAlpha, 0);
        AddOption(undefined, menuId, "Alpha ++", ::SetMenuAlpha, 1);
        AddOption(undefined, menuId, "Alpha --", ::SetMenuAlpha, 2);
        break;

        case "background_alpha":
        AddOption("Change Opacity", menuId, "Reset Alpha", ::SetBackGroundAlpha, 2, 0);
        AddOption(undefined, menuId, "Alpha ++", ::SetBackGroundAlpha, 0, 0);
        AddOption(undefined, menuId, "Alpha --", ::SetBackGroundAlpha, 1, 0);
        break; 

        case "quick_pos":
        AddOption("Change Position of QuickMods UI", menuId, "Reset Position", ::MoveQuickOffset, 0);
        AddOption("Change Position of QuickMods UI", menuId, "Move Left", ::MoveQuickOffset, 1);
        AddOption("Change Position of QuickMods UI", menuId, "Move Right", ::MoveQuickOffset, 2);
        AddOption("Change Position of QuickMods UI", menuId, "Move Up", ::MoveQuickOffset, 3);
        AddOption("Change Position of QuickMods UI", menuId, "Move Down", ::MoveQuickOffset, 4);
        break;

        case "menu_pos":
        AddOption("Change Position of Mod Menu", menuId, "Reset Position", ::MoveMenuOffset, 0);
        AddOption("Change Position of Mod Menu", menuId, "Move Left", ::MoveMenuOffset, 1);
        AddOption("Change Position of Mod Menu", menuId, "Move Right", ::MoveMenuOffset, 2);
        AddOption("Change Position of Mod Menu", menuId, "Move Up", ::MoveMenuOffset, 3);
        AddOption("Change Position of Mod Menu", menuId, "Move Down", ::MoveMenuOffset, 4);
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
        
        case "set_liquid_chance":
        AddOption("Reset modded chance", menuId,"Reset Liquid Drop Chance", ::Set_Liquid_offset, 1, -1);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^1100", ::Set_Liquid_offset, 1, 0);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^150", ::Set_Liquid_offset, 1, 1);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^133", ::Set_Liquid_offset, 1, 3);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^125", ::Set_Liquid_offset, 1, 4);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^120", ::Set_Liquid_offset, 1, 5);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^116", ::Set_Liquid_offset, 1, 6);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^114", ::Set_Liquid_offset, 1, 7);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^112", ::Set_Liquid_offset, 1, 8);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^111", ::Set_Liquid_offset, 1, 9);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^110", ::Set_Liquid_offset, 1, 10);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^16", ::Set_Liquid_offset, 1, 15);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^15", ::Set_Liquid_offset, 1, 20);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^14", ::Set_Liquid_offset, 1, 25);
        AddOption("Set chance of earning Liquid", menuId,"Set Liquid Drop Chance ^13", ::Set_Liquid_offset, 1, 35);
        break;
        
        case "set_liquid_amount":
        AddOption(undefined, menuId,"Reset Liquid Drop Amount", ::Set_Liquid_offset, 0, -1);
        for (e = 0; e < 251; e++)
        AddOption("Set amount of liquid to earn when dropped", menuId,"Set Liquid Drop Amount to ^1" + e, ::Set_Liquid_offset, 0, e);
        break;
        
        case "set_prestige":
        for (e = 0; e < 16; e++)
            AddOption(undefined, menuId,"Set Prestige ^1" + e, ::AdjustPrestige, self, e);
        break;
        
        case "clan_tag_youtube":
        AddOption(undefined, menuId, "YT", serious::ClanTagMod, self, "YT");
        AddOption(undefined, menuId, "^1YT", serious::ClanTagMod, self, "^1YT");
        AddOption(undefined, menuId, "^2YT", serious::ClanTagMod, self, "^2YT");
        AddOption(undefined, menuId, "^3YT", serious::ClanTagMod, self, "^3YT");
        AddOption(undefined, menuId, "^4YT", serious::ClanTagMod, self, "^4YT");
        AddOption(undefined, menuId, "^5YT", serious::ClanTagMod, self, "^5YT");
        AddOption(undefined, menuId, "^0YT", serious::ClanTagMod, self, "^0YT");
        break;
    
        case "clan_tag_Infinity_Loader":
        AddOption(undefined, menuId, "IL", serious::ClanTagMod, self, "iB");
        AddOption(undefined, menuId, "^1IL", serious::ClanTagMod, self, "^1iB");
        AddOption(undefined, menuId, "^2IL", serious::ClanTagMod, self, "^2iB");
        AddOption(undefined, menuId, "^3IL", serious::ClanTagMod, self, "^3iB");
        AddOption(undefined, menuId, "^4IL", serious::ClanTagMod, self, "^4iB");
        AddOption(undefined, menuId, "^5IL", serious::ClanTagMod, self, "^5iB");
        AddOption(undefined, menuId, "^6IL", serious::ClanTagMod, self, "^6iB");
        AddOption(undefined, menuId, "^0IL", serious::ClanTagMod, self, "^0iB");
        break;
        
        case "clancolorpersonal":
        AddOption("Set Name color", menuId, "^1Red^7 Clan Tag", serious::ClanTagMod, self, "^1");
        AddOption("Set Name color", menuId, "^2Green^7 Clan Tag", serious::ClanTagMod, self, "^2");
        AddOption("Set Name color", menuId, "^3Yellow^7 Clan Tag", serious::ClanTagMod, self, "^3");
        AddOption("Set Name color", menuId, "^4Blue^7 Clan Tag", serious::ClanTagMod, self, "^4");
        AddOption("Set Name color", menuId, "^5Cyan^7 Clan Tag", serious::ClanTagMod, self, "^5");
        AddOption("Set Name color", menuId, "^6Pink^7 Clan Tag", serious::ClanTagMod, self, "^6");
        AddOption("Set Name color", menuId, "^0Black^7 Clan Tag", serious::ClanTagMod, self, "^0");
        break;
        
        case "clantextpersonal":
        AddOption(undefined, menuId, "Box Clan Tag", serious::ClanTagMod, self, "^B^");
        AddOption(undefined, menuId, "Fucked Box Tag", serious::ClanTagMod, self, "^I\x7F\x7F");
        AddOption(undefined, menuId, "3arc", serious::ClanTagMod, self, "3arc");
        AddOption(undefined, menuId, "JTAG", serious::ClanTagMod, self, "JTAG");
        AddOption(undefined, menuId, "MODZ", serious::ClanTagMod, self, "MODZ");
        AddOption(undefined, menuId, "RGH", serious::ClanTagMod, self, "RGH");
        AddOption(undefined, menuId, "Fuck", serious::ClanTagMod, self, "FUCK");
        AddOption(undefined, menuId, "Shit", serious::ClanTagMod, self, "SHIT");
        AddOption(undefined, menuId, "hack", serious::ClanTagMod, self, "HACK");
        AddOption(undefined, menuId, "slut", serious::ClanTagMod, self, "SLUT");
        AddOption(undefined, menuId, "1337", serious::ClanTagMod, self, "1337");
        AddOption(undefined, menuId, "FaZe", serious::ClanTagMod, self, "FaZe");
        AddOption(undefined, menuId, "'_'", serious::ClanTagMod,  self, "'_'");
        AddOption(undefined, menuId, "cunt", serious::ClanTagMod, self, "CUNT");
        AddOption(undefined, menuId, "sex", serious::ClanTagMod, self, "SEX");
        break;
        
        case "dvar_options":
        AddOption(undefined, menuId, "Reset All Dvars", ::resetDvars);
        AddOption(undefined, menuId, "Reset All Options/Dvars", ::resetOptions);
        AddOption(undefined, menuId, "Test Save 3", ::do_dvar_slider, "ice_int", 0, 3);
        AddOption(undefined, menuId, "Test Get 3", ::do_dvar_slider, "ice_int", 2);
        AddOption(undefined, menuId, "ui_enabled", ::UISlide);
        AddOption(undefined, menuId, "ignoreme++", ::IgnoreMeMore);
        AddOption(undefined, menuId, "ignoreme--", ::IgnoreMeLess);
        AddOption(undefined, menuId, "r_showTris", ::TrisLineSlide);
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
        AddOption("Max Ammo will also refill clip", menuId, "Toggle BO4 Max Ammo", ::ice_bo4_maxammo);
        AddOption("Powerups Fly towards you", menuId, "Powerup Magnet", ::powerup_magnet);
        AddOption("Spawns powerups where you shoot", menuId, "Shoot Powerups", serious::SimpleToggle, "Shoot Powerups", serious::PowerupBullets);
        AddOption("Beware indoor maps", menuId, "Rain Powerups", serious::SimpleToggle, "Rain Powerups", serious::RainPowerups);
        AddOption("Powerups will never disappear until collected", menuId, "PowerUps No Despawn", serious::SimpleToggle, "Infinite Powerup Duration", serious::InfinitePowerupToggle, serious::InfinitePowerupToggle);
        break;
        
        case "trigger_gobbles":
        AddOption("Spawns all powerups", menuId, "Reign Drops", ::PO_Trigger, 1);
        AddOption("Visual Only", menuId, "Profit Sharing", ::PO_Trigger, 2);
        AddOption("Floating Dead Zombies", menuId, "Newtonian Negation", ::PO_Trigger, 3);
        AddOption("Ammo drains from reserve instead", menuId, "Stock Option", ::PO_Trigger, 4);
        AddOption("Spawn Grenades when sliding", menuId, "Slaughter Slide", ::PO_Trigger, 5);
        AddOption("Funny Melee Kill sounds", menuId, "Tone Death", ::PO_Trigger, 6);
        AddOption("Revive everyone with their perks", menuId, "Phoenix Up", ::PO_Trigger, 7);
        AddOption("All damage is headshot damage", menuId, "Head Drama", ::ice_spoof_headdrama, self);
        break;
        
        case "give_infinite_power_up":
        AddOption("Never ending instakill", menuId, "InstaKill Toggle", ::OneShotKillZombie, self);
        AddOption("Never ending double points", menuId, "DoublePoints Toggle", ::PermDoublePoints, self);
        AddOption("Never ending Fire Sale", menuId, "Fire Sale Toggle", ::PermFireSale, self);
        AddOption("Arguably a lobby troll option", menuId, "Nuke Toggle", ::PermNuke, self);
        AddOption("Constant Spawning Carpenter", menuId, "Carpenter Toggle", ::PermCarpenter, self);
        AddOption("Minigun with no cooldown", menuId, "Mini Gun Toggle", ::Unlimited_minigun, self);
        break;
    
        case "give_power_up": 
        a_keys = GetArrayKeys(level.zombie_powerup_array);
        for(i = 0; i < a_keys.size; i++)
        {
            AddOption("Summon selected powerup", menuId, "Give "+level.zombie_powerup_array[i], ::SummonPowerUp, level.zombie_powerup_array[i]);
        }
        break;

        case "powerup_filter_options":
        a_keys = GetArrayKeys(level.zombie_powerup_array);
        for(i = 0; i < a_keys.size; i++)
        {
            AddOption(undefined, menuId, "Filter "+level.zombie_powerup_array[i], ::powerup_filter, level.zombie_powerup_array[i]);
        }
        break;
    
        case "mystery_box":
        #ifdef ZM
        AddSubmenu(menuId, "box_price", "[ ^5Box Price^7 ]", 3);
        AddOption("Mystery box no longer moves", menuId, "Disable Teddy Bear Pick", ::disable_joker);
        AddOption("Force the mystery box to move somewhere", menuId, "Trigger Box Migration", ::move_magic_box);
        AddOption("Teleport box you and then back", menuId, "Toggle Box TP to You", ::teleport_box);
        AddOption("Makes all boxes on the map visible", menuId, "Toggle Show All Boxes", ::AllBoxStates);
        #endif
        break;
        
        case "box_price":
        #ifdef ZM
            AddOption("Set Box Price to selected value", menuId, "Free Box", ::ChangeBoxPrice, 0);
            AddOption("Set Box Price to selected value", menuId, "Reset Box", ::ChangeBoxPrice, 950);
            AddOption("Set Box Price to selected value", menuId, "Box Price 50", ::ChangeBoxPrice, 50);
            AddOption("Set Box Price to selected value", menuId, "Box Price 100", ::ChangeBoxPrice, 100);
            AddOption("Set Box Price to selected value", menuId, "Box Price 500", ::ChangeBoxPrice, 500);
            AddOption("Set Box Price to selected value", menuId, "Box Price 1000", ::ChangeBoxPrice, 1000);
            AddOption("Set Box Price to selected value", menuId, "Box Price 2000", ::ChangeBoxPrice, 2000);
            AddOption("Set Box Price to selected value", menuId, "Box Price 5000", ::ChangeBoxPrice, 5000);
            AddOption("Set Box Price to selected value", menuId, "Box Price 10000", ::ChangeBoxPrice, 10000);
            AddOption("Set Box Price to selected value", menuId, "Box Price 10000000", ::ChangeBoxPrice, 10000000);
        #endif
        break;
        
        case "message_custome":
        AddOption("Allows to draw UI Text on screen for everyone", menuId, "Toggle UI Message", ::toggle_ui_message);
        AddOption("Enable the UI Text Colors to cycle", menuId, "Toggle Rainbow", ::toggle_ui_rainbow);
        AddOption("Clear the text in the UI", menuId, "Reset Message", ::Do_CustomMessage_UI, 1);
        AddOption(undefined, menuId, "Add Space", ::Do_CustomMessage_UI, 0, " ");
        AddOption("Only allows for one use", menuId, "BackSpace", ::Do_CustomMessage_UI, 2);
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
        AddOption("Teleport all players to you", menuId, "Summon All Players", ::AllToMe);
        #ifdef ZM AddOption(undefined, menuId, "Revive All Players", ::ReviveAll);
        AddOption("Downed players will auto-matically be revived", menuId, "Auto-Revive Players", serious::SimpleToggle, "Auto-Revive Players", serious::ToggleAutoRes); #endif
        AddOption("Don't use unless all players are dead", menuId, "Respawn All Players", ::RespawnAll);
        break;
        
        case "set_prestige_all":
        for (e = 0; e < 16; e++) {
            AddOption("Set everyone's prestige to selected value", menuId,"Set Prestige ^1" + e, ::AdjustPrestigeAll, player, e);
        }    
        break;
        
        case "all_player_basic":
        AddOption("Applies to all players", menuId, "Toggle Godmode", ::AllGodMode);
        AddOption("Applies to all players", menuId, "Toggle Zombies ignore", ::AllPlayersIgnore);
        AddOption("Requires shield to be on map", menuId, "Toggle Untouchable", ::Do_ZombYeet, player, 1);
        AddOption("Applies to all players", menuId, "Toggle Demigod", ::player_demigod, player, 1);
        AddOption("Applies to all players", menuId, "Toggle Unlimited Ammo", ::AllInfiniteAmmo);
        AddOption("Applies to all players", menuId, "Toggle Unlimited Grenades", ::PermGrenadeAll);
        AddOption("Applies to all players", menuId, "Toggle Unlimited Sprint", ::AllUnlimitedSprint);
        AddOption("Applies to all players", menuId, "Toggle SuperSpeed", ::AllSpeedToggle);
        //#ifdef ZM AddOption("Applies to all players", menuId, "Toggle No Target", ::AllInvisibleToggle); #endif
        break;
        
        case "all_player_troll":
        AddOption("Toggles BlackScreen for all players", menuId, "Toggle all blackscreen", ::do_blackscreen, player, 2);
        AddOption("Take Ammo from all player's current weapon", menuId, "Take Ammo", ::AllTakeAmmo);
        AddOption("Derank everyone in the lobby", menuId, "Derank All", ::DerankAll);
        AddOption("Sends all players to spectate mode", menuId, "Kill All Players", ::KillAllPlayers);
        #ifdef ZM AddOption("Sends all players to last stand", menuId, "Down All Players", ::AllDownPlayer);
        AddOption("Down and Revive loop for all players", menuId, "Kill Loop", ::SimpleToggle, "All Kill Loop", ::AllKillLoop); #endif
        AddOption("Freeze all player's controls", menuId, "Freeze All Players", ::AllFreeze);
        #ifdef ZM AddOption("Remove points from all players", menuId, "Take All Points", ::AllGivePoints, -10000000); #endif
        break;
        
        case "all_player_stats":
        AddSubmenu(menuId, "set_prestige_all", "[^5 Set All Prestige ]", player);
        AddOption("Applies to all players", menuId, "Max Rank", ::AllSetMaxRank, player);
        AddOption("Applies to all players", menuId, "Unlock All", ::AllUnlockAll, player);
        AddOption("Applies to all players", menuId, "All Achievements", ::AllGiveAllAchievements, player);
        if(isdefined(GetModeCurrency()))
        {
            AddOption("Applies to all players", menuId, "Award 200 " + GetModeCurrency(), ::AllAdjustCurrency, self, 200);
            AddOption("Applies to all players", menuId, "Give " + GetModeCurrency() + " Loop", ::AllAdjustCurrency, self, -1);
        }
        break;
        
        case "all_player_access":
        AddOption("Applies to all players", menuId, "Unverify All", ::UnverifyAll);
        AddOption("Applies to all players", menuId, "Verify All", ::VerifyAll);
        AddOption("Applies to all players", menuId, "Admin All", ::AdminAll);
        AddOption("Applies to all players", menuId, "Co-Host All", ::CoHostAll);
        break;
        
        case "all_player_perks":
        #ifdef ZM
        AddOption("Applies to all players", menuId, "Everyone All Perks", ::SimpleToggle, "Everyone All Perks", ::GiveEveryonePerks);
        AddOption("Applies to all players", menuId, "Perks While Down", ::SimpleToggle, "All Perks While Downed", ::AllPerksDownedToggle); 
        AddOption("Applies to all players", menuId, "Juggernog", ::AllGivePerk, "specialty_armorvest");   
        AddOption("Applies to all players", menuId, "Quick Revive", ::AllGivePerk, "specialty_quickrevive");
        AddOption("Applies to all players", menuId, "Speed Cola", ::AllGivePerk, "specialty_fastreload");
        AddOption("Applies to all players", menuId, "Juggernog", ::AllGivePerk, "specialty_armorvest");
        AddOption("Applies to all players", menuId, "Double Tap", ::AllGivePerk, "specialty_doubletap2");
        AddOption("Applies to all players", menuId, "Stamin-Up", ::AllGivePerk, "specialty_staminup");
        AddOption("Applies to all players", menuId, "Deadshot Daiquiri", ::AllGivePerk, "specialty_deadshot");
        AddOption("Applies to all players", menuId, "Mule Kick", ::AllGivePerk, "specialty_additionalprimaryweapon");
        AddOption("Applies to all players", menuId, "Eletric Cherry", ::AllGivePerk, "specialty_electriccherry");
        AddOption("Applies to all players", menuId, "Widows Wine", ::AllGivePerk, "specialty_widowswine");  
        #endif      
        break;
        
        case "all_score":
        #ifdef ZM
        AddOption("Applies to all players", menuId, "Give All 100 Points", ::AllGivePoints, 100);
        AddOption("Applies to all players", menuId, "Give All 1000 Points", ::AllGivePoints, 1000);
        AddOption("Applies to all players", menuId, "Give All 10000 Points", ::AllGivePoints, 10000);
        AddOption("Applies to all players", menuId, "Give All 100000 Points", ::AllGivePoints, 100000);
        AddOption("Applies to all players", menuId, "Give All 1000000 Points", ::AllGivePoints, 1000000);
        AddOption("Applies to all players", menuId, "Give All Max Points", ::AllGivePoints, 10000000);
        #endif
        break;

        case "drop_weap":
        AddOption(undefined, menuId, "Drop Current Weapon", serious::DropWeaponWrapper);
        AddOption(undefined, menuId, "Drop All Your Weapons", serious::DropAllWeps);
        AddOption(undefined, menuId, "Drop All The Weapons", serious::DropAllTheWeps);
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

            AddOption("Give yourself selected weapon", menuId, name, serious::award_weapon, weapon);
        }
        break;

        case "give_custom_upgraded":
        foreach(weapon in EnumerateWeapons("weapon"))
        {
            if(!issubstr(weapon.name, "upgraded") )
                continue;

            name = isdefined(weapon.displayname) ? MakeLocalizedString(weapon.displayname) : " ";
            if(name == " ") name = weapon.name;

            AddOption("Give yourself selected weapon", menuId, name, serious::award_weapon, weapon);
        }
        break;
        
        case "give_aat":
        AddSubmenu(menuId, "give_options", "[ ^5AAT Options^7 ]");
        #ifdef ZM
            foreach(aat in getArrayKeys(level.AAT))
                AddOption("Give yourself selected aat", menuId, "Give " + MakeLocalizedString(aat), serious::AwardAAT, aat);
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
        AddOption("Great for getting map shots", menuId, "Cinamatic Camera", ::ice_do_cincam);
        AddOption("Applies to all players", menuId, "Toggle Hit Markers", ::ice_do_hitmarkers);
        AddOption("Need line of sight of player", menuId, "Toggle Far Revive", ::FarRevive);
        #endif
        break;

        case "zombie_set_model":
        foreach(k, v in level.ice_model_array)
        {
            AddOption("\nSet zombies model to selected option", menuId, v, ::ice_SetZombieModel, v);
        }
        break;

        case "beacon_set_model":
        foreach(k, v in level.ice_model_array)
        {
            AddOption("\nSet KillArua Beacon model to selected option", menuId, v, ::ice_set_beacon_model, v);
        }
        break;

        case "firework_turrets":
        AddOption("Set turret to selected weapon", menuId, "Spawn RayGun Turret", ::ice_toggle_fireworks_turret, self);
        AddOption("Set turret to selected weapon", menuId, "Spawn MiniGun Turret", ::ice_toggle_fireworks_turret, self, "minigun");
        AddOption("Set turret to selected weapon", menuId, "Spawn Normal Turret", ::ice_toggle_fireworks_turret, self, self GetCurrentWeapon().rootweapon.name );
        break;

        case "misc_fun":
        AddSubmenu(menuId, "misc_mwave", "[ ^5Spawn Mexican Wave^7 ]");
        AddOption("Beware indoor maps", menuId, "Flyable UFO", ::flyableUfo);
        AddOption("Teleport self to bullet position", menuId, "Toggle Shoot TP", ::ice_shoot_tp_toggle, self);
        AddOption("Camera will follow thrown grenades", menuId, "Toggle Spectate Grenades", ::spec_nade);
        AddOption("Depends on map", menuId, "Exo Jump Toggle", ::ExoJump);
        AddOption("Triggers Widows Wine Explosion", menuId, "Explode", ::ww_explode);
        AddOption("No clue what this is", menuId, "Tris Lines Toggle", ::TrisLineSlide);
        AddOption("Triggers pap knuckle crack", menuId, "Knuckle Crack", ::KnuckleCrack);  
        AddOption("Manipulate map models", menuId, "Forge Tool", serious::SimpleToggle, "Forge Tool", serious::ForgeTool);
        AddOption("All players can see this", menuId, "Clone Yourself", serious::Cloner, false);
        AddOption("All players can see this", menuId, "Clone, but Dead", serious::Cloner, true);
        break;

        case "misc_mwave":
        for(i = 1; i < 11; i++)
        {
            AddOption("All players can see this", menuId, "Spawn ^1" + i, ::spawn_mexican_wave, i);
        }
        break;

        case "w_pos_options":
        AddSubmenu(menuId, "dvar_gun_y", "[ ^5cg_gun_y^7 ]");
        AddSubmenu(menuId, "dvar_gun_z", "[ ^5cg_gun_z^7 ]");
        AddSubmenu(menuId, "dvar_gun_x", "[ ^5cg_gun_x^7 ]");
        AddOption(undefined, menuId, "Lower Hand", ::Lowerhand);
        AddOption(undefined, menuId, "Left Handed", ::lefthand);
        AddOption(undefined, menuId, "Hide Weapon", ::hideweapon);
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
            //AddOption(undefined, menuId, "Troll Early Leavers", ::toggle_leave_punish);
            AddOption("Applies to all players\nToggle weather names display above player's head", menuId, "Toggle Player Names", ::Playername);
            AddOption("Add a player bot into the lobby\nGo to their client options to enable custom AI", menuId, "Add Bot", serious::ice_add_bot_player);
            AddOption("Remove all bot players from the lobby", menuId, "Remove all Bots", ::zbot_remove);
            AddOption(undefined, menuId, "Trampoline Mode", serious::SimpleToggle, "Trampoline Mode", serious::ToggleBHop);
            AddOption(undefined, menuId, "Moon Jump", ::ToggleLowGrav);
            #ifdef ZM AddOption(undefined, menuId, "Toggle ModdedLobby", ::ModdedLobby, 0); #endif
        break;
        
        case "server_options":
        AddOption("Will basically stop time, including zombies", menuId, "Pause Server", ::ice_pauseworld); 
        AddOption("Slows down server time", menuId, "Slow Motion Server", ::ice_toggle_slowmo); 
        AddOption("Players cannot open pause menu", menuId, "Anti-Quit", serious::SimpleToggle, "Anti-Quit", serious::ToggleAntiquit, serious::ToggleAntiquit);
        #ifndef SP AddOption("Trigger regular end game", menuId, "End Game", serious::EndTheGame); #endif
        #ifdef ZM AddOption("This is on by default", menuId, "Force Host", serious::SimpleToggle, "Force Host", serious::ForceHostToggle, serious::ForceHostToggle); #endif
        AddOption("Will restart current match from beginning", menuId, "Fast Restart", sys::map_restart, 0);
        AddOption("Go straight back to pre-game lobby", menuId, "Kill Server", sys::ExitLevel, 0);
        break;
        
        
        #ifdef ZM
        case "set_rounds":
        AddOption("Edit rounds with selected value", menuId, "Current Round + 1", serious::AdjustRounds, 1);
        AddOption("Edit rounds with selected value", menuId, "Current Round + 5", serious::AdjustRounds, 5);
        AddOption("Edit rounds with selected value", menuId, "Current Round + 10", serious::AdjustRounds, 10);
        AddOption("Edit rounds with selected value", menuId, "Current Round + 100", serious::AdjustRounds, 100);
        AddOption("Edit rounds with selected value", menuId, "Current Round + 1000", serious::AdjustRounds, 1000);
        AddOption("Edit rounds with selected value", menuId, "Max Round Number", serious::AdjustRounds, 0x7FFFFFFF - level.round_number);
        AddOption("Edit rounds with selected value", menuId, "Min Round Number", serious::AdjustRounds, 0xFFFFFFFF - level.round_number);
        AddOption("Edit rounds with selected value", menuId, "Current Round - 1000", serious::AdjustRounds, -1000);
        AddOption("Edit rounds with selected value", menuId, "Current Round - 100", serious::AdjustRounds, -100);
        AddOption("Edit rounds with selected value", menuId, "Current Round - 10", serious::AdjustRounds, -10);
        AddOption("Edit rounds with selected value", menuId, "Current Round - 5", serious::AdjustRounds, -5);
        AddOption("Edit rounds with selected value", menuId, "Current Round - 1", serious::AdjustRounds, -1);
        break;
        #endif

        case "play_music":
        foreach(k, v in level._cmusic)
        {
            AddOption("track must be loaded by the map", menuId, MakeLocalizedString(v), serious::PlayLobbyMusic, k);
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
            AddOption("Applies name to zombies that can be seen through walls\nAll players will see this", menuId, "Toggle Zombie ESP", ::ice_esp_prototype);
            AddOption("A zombie will follow and protect you\nWill respawn if killed", menuId, "Toggle Zombie BodyGuard", ::toggle_body_guard);
            AddOption("Same button you use to open doors", menuId, "Toggle Zombie Count Bind", ::toggle_zc_bind);
            AddOption("The round will never end, zombies continue \nto spawn", menuId, "Toggle Endless Zombies", ::toggle_unlimited_round);
        break;
        
        case "cham_zombie":
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Default", ::ZombieChams, 100);
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Orange", ::ZombieChams, 1);
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Green", ::ZombieChams, 2);
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Purple", ::ZombieChams, 3);
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Blue", ::ZombieChams, 4);
        AddOption("Set Zombie Color. Only applies to you", menuId, "Set Rainbow", ::ZombieChams, 5);
        break;
        
        case "turned_zombie":
        AddOption("Beware these are perminant", menuId, "Turn All Zombies", ::makeallturned);
        for (e = 1; e < 21; e++) {
            AddOption("Beware these are perminant", menuId,"Turn " + e + " Zombies", ::makeallturned, e);
        } 
        break;

        case "uem_xp_mult_options":
        AddOption("(Ultimate Experiance Mod)\nDisbale custom XP Multiplier", menuId, "Disable XP Mult", ::ice_custom_uem_xp_mult, undefined, 0, 0);
        for (e = 1; e < 11; e++) {
            AddOption("(Ultimate Experiance Mod)\nSet XP Multiplier to Value", menuId,"Set to " + e, ::ice_custom_uem_xp_mult, undefined, 0, e);
        } 
        break;
        
        case "zombie_speed":
            AddOption("Set to their normal speed", menuId, "Reset", ::do_zombiespeed, 5);
            AddOption("Slower Zombies", menuId, "Toggle Walkers", ::do_zombiespeed, 0);
            AddOption("Faster Zombies", menuId, "Toggle Runners", ::do_zombiespeed, 1);
        break;
    
        case "pod_options":
        AddOption("Set Plant Pod's stage to selected value", menuId,"SetPods Stage 0", ::allpodstostate, self, 0);
        AddOption("Set Plant Pod's stage to selected value", menuId,"Set Pods Stage 1", ::allpodstostate, self, 1);
        AddOption("Set Plant Pod's stage to selected value", menuId,"Set Pods Stage 2", ::allpodstostate, self, 2);
        AddOption("Set Plant Pod's stage to selected value", menuId,"Set Pods Stage 3", ::allpodstostate, self, 3);
        break;
    
        case "soe_options":
        AddSubmenu(menuId, "give_sword", "[ ^5Give Swords^7 ]");
        AddSubmenu(menuId, "soe_ee_steps", "[ ^5Easter Egg Steps^7 ]", undefined ,3);
        AddSubmenu(menuId, "set_soe_beam", "[ ^5Keeper Beam States^7 ]", undefined ,3);
        AddSubmenu(menuId, "pod_options", "[ ^5Pod Options^7 ]", undefined, 3);
        AddSubmenu(menuId, "zod_sounds", "[ ^5Play Sounds^7 ]", undefined, 3);
        AddSubmenu(menuId, "zod_progress", "[ ^5Progress Options^7 ]", undefined, 3);
        AddOption("Code on wall starts from left to right in numbers", menuId, "Show Wall Code", ::SOEShowCode); 
        AddOption("Portal shown in EE cutseen, middle of map", menuId, "Toggle EE Portal", ::toggle_soe_ee_portal); 
        AddOption("Give yourself the Fumigator", menuId, "Give Fumigator", ::FumigatorGive, self);   
        AddOption("Unlimited Beast Form, Enter Beast Whenever you want", menuId, "No Curse Sleep", ::zod_nocursesleep, self);
        //AddOption(undefined, menuId, "Infinite Beast Form", ::InfiniteBeast, self);
        AddOption("Enter Beast form for unlimited time", menuId, "Enter Beast Form", ::BeastMode_SOE, self);
        break;

        case "soe_ee_steps":
        AddOption("Opens pack and punch area", menuId,"Pack a Punch - 1st", ::soe_ee_pap, self);
        AddOption("Opens the egg wall", menuId,"Eggs - 2nd", ::soe_ee_eggs, self);
        AddOption("Completes Eggs, place at swords", menuId,"Swords - 3rd", ::soe_ee_swords, self);
        AddOption("Completes boss fight and spawns the worn", menuId,"Big Worm - 4th", ::complete_super_worm, self);
        AddOption("Run script to complete EE", menuId,"^7< ^2COMPLETE FULL SOE EE ^7>", ::do_soe_complete_ee, self);
        break;

        case "set_soe_beam":
        for(s = 0; s <= 2; s += 1)
        {
            AddOption("Middle of map", menuId, "Set state " + s, ::set_soe_beam, s);
        }
        break;
    
        case "spawn_zombie":
        for(s = 10; s <= 40; s += 5)
        {
            AddOption(undefined, menuId, "Spawn " + s + " Zombies", serious::SpawnZombieArray, self, s);
        }
        break;
    
        case "control_zombies":
        AddOption("Freezes all zombies in place", menuId, "Freeze All", serious::SimpleToggle, "Freeze AI", serious::AIToggle, serious::AIToggle);
        AddOption("Zombies no longer do damage", menuId, "Make all Harmless", ::ai_disable_melee);
        AddOption("All zombies die from electric damage", menuId, "Zap All Zombies", ::Electricute_All_Zombies);
        AddOption("Uses nuke code", menuId, "Kill All Zombies", serious::KillAllZombies);
        AddOption("Basically unlimited instakill", menuId, "OneShot Zombies", ::OneShotKillZombie);
        //AddOption(undefined, menuId, "Set Custom Spawn", ::BugFix_ZombBar);
        AddOption("Stops zombies from spawning", menuId, "No Zombie Spawns", serious::SimpleToggle, "No Zombie Spawns", serious::ToggleZombSpawns, serious::ToggleZombSpawns);
        AddOption("Teleport all zombies to crosshair POS", menuId, "All to Crosshair", serious::AllZMToCrosshair);
        AddOption("Teleport all zombies to me", menuId, "All to Me", serious::AllZMToMe);
        break;
    
        case "fun_zombie":
        AddOption("Starts a round that spawns a singular boss zombie", menuId, "Spawn Boss Zombie", ::SpawnBossZomb);
        AddOption("All zombies get Widows Wine Webbed", menuId, "Make all Webbed", ::ww_allzombies, 1);
        AddOption("Turn all zombies into crawlers", menuId, "Make all Crawlers", ::do_missing_legs);
        AddOption("Toggle so zombies only take damage from headshots", menuId, "HeadShots Only", ::headshotsOnly);
        AddOption("Zombies can push you away", menuId, "Toggle ForceField", ::realForceField);
        AddOption("Vertical Zombie Chain", menuId, "Stack Zombies", serious::ZStack);
        AddOption("Zombies send you flying. May crash game", menuId, "Zombie Super Melee", ::all_SM_toggle);
        AddOption("Zombies will explode", menuId, "Zombie Terrorists", serious::ToggleZMExploders);
        AddOption("Zombies blink in and out", menuId, "Spooky Zombies", serious::ToggleZMSpooky);
        AddOption("Removes head from all currently alive zombies", menuId, "Headless Zombies", ::HeadLess);
        AddOption("Zombies will float after dying", menuId, "Floating Zombies", ::FloatingZombies);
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
        AddOption("Remove gate on teleport at start of match", menuId, "Remove NML TP Gate", ::moon_remove_tp_gate);
        AddOption("Run script to complete EE", menuId, "Complete Easter Egg", ::ice_moon_complete_sq);
        AddOption("Go into space without a suit", menuId, "Toggle Moon Suffication", ::moon_disable_suffication);
        AddOption("Space Zombie won't take your perks", menuId, "Disable Perk Stealing", ::ice_moon_nolostperk);
        AddOption("Give yourself space suit", menuId, "Give Gasmask", ::ice_moon_gasmask_emulate);
        AddOption("Give yourself hacking tool", menuId, "Give Hacking Tool", ::ice_moon_hacker_device);
        break;

        case "zm_theater_options":
        AddSubmenu(menuId, "theater_perks_tp", "[ ^5TP to Perks^7 ]", undefined ,3);
        AddSubmenu(menuId, "theater_rooms_tp", "[ ^5Teleporter Rooms^7 ]", undefined ,3);
        AddSubmenu(menuId, "theater_reels", "[ ^5Set Theater Screen^7 ]", undefined ,3);
        AddOption("teleport to the Pack and Punch room", menuId, "TP to PAP Machine", ::ice_SetOrigin, self, ( -8.44981, -247.10, 320.13 ) );
        AddOption("Won't bypass cooldown", menuId, "Link Teleporter", ::theater_link_tp);
        AddOption("Disables the blur effect when \ncrawlers explode near you", menuId, "No Crawler Blur", ::ice_toggle_quad_blur);
        AddOption("Will sometimes take a second, brute force method", menuId, "Complete DoorKnock", ::CompleteDoorKnockingCombination);
        AddOption(undefined, menuId, "Complete Meteor EE", ::CompleteMeteorEE);
        break;

        case "theater_reels":
        AddOption("Advances Theater Screen Stage", menuId, "Set ps1", ::Theater_SetMovieReel, 1);
        AddOption("Advances Theater Screen Stage", menuId, "Set ps2", ::Theater_SetMovieReel, 2);
        AddOption("Advances Theater Screen Stage", menuId, "Set ps3", ::Theater_SetMovieReel, 3);
        AddOption("Advances Theater Screen Stage", menuId, "Show PAP Cam", ::Theater_ShowPAPCam, 1);
        AddOption("Advances Theater Screen Stage", menuId, "Hide PAP Cam", ::Theater_ShowPAPCam, 0);
        break;

        case "theater_rooms_tp":
        AddOption("Teleport to selected room", menuId, "Sammantha TeddyBear Room", ::ice_SetOrigin, self, ( -2628.9, -1142, 60.7 ) );
        AddOption("Teleport to selected room", menuId, "Sammantha Regular Room", ::ice_SetOrigin, self, ( -2665.6, 196.4, 52.4 ) );
        AddOption("Teleport to selected room", menuId, "Five Office Room", ::ice_SetOrigin, self, ( 1359.3, 2443.9, -367.9 ) );
        AddOption("Teleport to selected room", menuId, "Interrogation Room", ::ice_SetOrigin, self, ( 1878.5, -2346.7, 136.4 ) );
        break;

        case "theater_perks_tp":
        AddOption("Teleport to selected perk", menuId, "WonderFiz", ::ice_SetOrigin, self, ( -351.9, 1792.4, -15.1 ));
        AddOption("Teleport to selected perk", menuId, "Juggernog", ::ice_SetOrigin, self, ( -327.7, -431.1, 0.2 ));
        AddOption("Teleport to selected perk", menuId, "Mule Kick", ::ice_SetOrigin, self, ( 1230.3, -369.6, 320.2 ));
        AddOption("Teleport to selected perk", menuId, "Speed Cola", ::ice_SetOrigin, self, ( 1267.4, 218.2, -15.7 ));
        AddOption("Teleport to selected perk", menuId, "Double Tap", ::ice_SetOrigin, self, ( -1668, -392.1, 0.2 ));
        AddOption("Teleport to selected perk", menuId, "Quick Revive", ::ice_SetOrigin, self, ( 457.8, -1258.1, 80.2 ));
        break;

        case "map_change":
        AddOption("Beware, chance of game crash", menuId, "Shadows of Evil", ::ice_change_map, "zm_zod");
        AddOption("Beware, chance of game crash", menuId, "Nacht der Untoten", ::ice_change_map, "zm_prototype");
        AddOption("Beware, chance of game crash", menuId, "Verruckt", ::ice_change_map, "zm_asylum");
        AddOption("Beware, chance of game crash", menuId, "Shi no Numa", ::ice_change_map, "zm_sumpf");
        AddOption("Beware, chance of game crash", menuId, "Kino Der Toten", ::ice_change_map, "zm_theater");
        AddOption("Beware, chance of game crash", menuId, "Shangri-la", ::ice_change_map, "zm_temple");
        AddOption("Beware, chance of game crash", menuId, "Ascension", ::ice_change_map, "zm_cosmodrome");
        AddOption("Beware, chance of game crash", menuId, "Moon", ::ice_change_map, "zm_moon");
        AddOption("Beware, chance of game crash", menuId, "Origins", ::ice_change_map, "zm_tomb");
        AddOption("Beware, chance of game crash", menuId, "The Giant", ::ice_change_map, "zm_factory");
        AddOption("Beware, chance of game crash", menuId, "Der Eisendrache", ::ice_change_map, "zm_castle");
        AddOption("Beware, chance of game crash", menuId, "Zetsubou No Shima", ::ice_change_map, "zm_island");
        AddOption("Beware, chance of game crash", menuId, "Gorod Krovi", ::ice_change_map, "zm_stalingrad");
        AddOption("Beware, chance of game crash", menuId, "Revelations", ::ice_change_map, "zm_genesis");
        break;

        case "zm_castle_options":
        AddSubmenu(menuId, "bow_submenus", "[ ^5Bow Options^7 ]", undefined ,3);
        AddOption(undefined, menuId, "Feed Dragons", ::FeedDragons);
        AddOption(undefined, menuId, "Toggle Low Gravity", ::ice_castle_lowgrav);
        break;

        case "bow_submenus":
        AddSubmenu(menuId, "bow_spawns", "[ ^5Spawn Bows^7 ]", undefined ,3);
        AddSubmenu(menuId, "bow_steps_sub", "[ ^5Bow Steps^7 ]", undefined ,3);
        break;

        case "bow_steps_sub":
        AddSubmenu(menuId, "wolf_bow_steps", "[ ^5Wolf Bow^7 ]", undefined ,3);
        break;

        case "wolf_bow_steps":
        AddOption(undefined, menuId, "All Wolf Paintings", ::wolf_painting_func);
        AddOption(undefined, menuId, "Shrine Flag Shot", ::wolf_shrine_func);
        AddOption(undefined, menuId, "Wolf Escort", ::Ice_WolfEscortWolf);
        AddOption(undefined, menuId, "Forge Arrow", ::Ice_WolfForgeArrow);
        AddOption(undefined, menuId, "Build Bow", ::Ice_WolfBuildBow);
        break;

        case "bow_spawns":
        AddOption(undefined, menuId, "Elemental Bow", ::givewonder, "elemental_bow");
        AddOption(undefined, menuId, "Wolf Bow", ::givewonder, "elemental_bow_wolf_howl");
        AddOption(undefined, menuId, "Lightning Bow", ::givewonder, "elemental_bow_storm");
        AddOption(undefined, menuId, "Fire Bow", ::givewonder, "elemental_bow_rune_prison");
        AddOption(undefined, menuId, "Void Bow", ::givewonder, "elemental_bow_demongate");
        break;

        case "zm_asylum_options":
        AddSubmenu(menuId, "zm_asylum_perk_tp", "[ ^5Tp to Perks^7 ]", undefined ,3);
        break;

        case "menu_color": 
        AddOption("Set menu to selected color", menuId, "Reset Color", ::ResetMenuColor, color(0x17eaf8));
        AddOption("Set menu to selected color", menuId, "Rainbow Menu", ::toggle_rainbow_menu);
        AddOption("Set menu to selected color", menuId, "^1RED", ::SetMenuColor, color(0xe32b1e), "red");
        AddOption("Set menu to selected color", menuId, "^1DARK RED", ::SetMenuColor, color(0x820b03), "dark_red");
        AddOption("Set menu to selected color", menuId, "^2GREEN", ::SetMenuColor, color(0x2bde21), "green");
        AddOption("Set menu to selected color", menuId, "^2DARK GREEN", ::SetMenuColor, color(0x006e26), "dark_green");
        AddOption("Set menu to selected color", menuId, "^3YELLOW", ::SetMenuColor, color(0xf7ed20), "yellow");
        AddOption("Set menu to selected color", menuId, "^3DARK YELLOW", ::SetMenuColor, color(0x999411), "dark_yellow");
        AddOption("Set menu to selected color", menuId, "^4BLUE", ::SetMenuColor, color(0x204bf7), "blue");
        AddOption("Set menu to selected color", menuId, "^4DARK BLUE", ::SetMenuColor, color(0x020e75), "dark_blue");
        AddOption("Set menu to selected color", menuId, "^5CYAN", ::SetMenuColor, color(0x45c0f5), "cyan");
        AddOption("Set menu to selected color", menuId, "^5DARK CYAN", ::SetMenuColor, color(0x058781), "dark_cyan");
        AddOption("Set menu to selected color", menuId, "^6PINK", ::SetMenuColor, color(0xf545f2), "pink");
        AddOption("Set menu to selected color", menuId, "^6DARK PINK", ::SetMenuColor, color(0x870573), "dark_pink");
        AddOption("Set menu to selected color", menuId, "^6HOT PINK", ::SetMenuColor, color(0xff00bb), "hot_pink");
        AddOption("Set menu to selected color", menuId, "^0BLACK", ::SetMenuColor, color(0x000000), "black");
        AddOption("Set menu to selected color", menuId, "^7WHITE", ::SetMenuColor, color(0xfcf2fb), "white");
        AddOption("Set menu to selected color", menuId, "GREY", ::SetMenuColor, color(0x8c818b), "grey");
        break;
        
        case "crosshair_color": 
        AddOption("Set crosshair to selected color", menuId, "Reset Color", ::crosshair, 2, color(0x17eaf8));
        AddOption("Set crosshair to selected color", menuId, "^1RED", ::crosshair, 2, color(0xe32b1e));
        AddOption("Set crosshair to selected color", menuId, "^1DARK RED", ::crosshair, 2, color(0x820b03));
        AddOption("Set crosshair to selected color", menuId, "^2GREEN", ::crosshair, 2, color(0x2bde21));
        AddOption("Set crosshair to selected color", menuId, "^2DARK GREEN", ::crosshair, 2, color(0x006e26));
        AddOption("Set crosshair to selected color", menuId, "^3YELLOW", ::crosshair, 2, color(0xf7ed20));
        AddOption("Set crosshair to selected color", menuId, "^3DARK YELLOW", ::crosshair, 2, color(0x999411));
        AddOption("Set crosshair to selected color", menuId, "^4BLUE", ::crosshair, 2, color(0x204bf7));
        AddOption("Set crosshair to selected color", menuId, "^4DARK BLUE", ::crosshair, 2, color(0x020e75));
        AddOption("Set crosshair to selected color", menuId, "^5CYAN", ::crosshair, 2, color(0x45c0f5));
        AddOption("Set crosshair to selected color", menuId, "^5DARK CYAN", ::crosshair, 2, color(0x058781));
        AddOption("Set crosshair to selected color", menuId, "^6PINK", ::crosshair, 2, color(0xf545f2));
        AddOption("Set crosshair to selected color", menuId, "^6DARK PINK", ::crosshair, 2, color(0x870573));
        AddOption("Set crosshair to selected color", menuId, "^6HOT PINK", ::crosshair, 2, color(0xff00bb));
        AddOption("Set crosshair to selected color", menuId, "Purple", ::crosshair, 2, color(0x9143C5));
        AddOption("Set crosshair to selected color", menuId, "^0BLACK", ::crosshair, 2, color(0x000000));
        AddOption("Set crosshair to selected color", menuId, "^7WHITE", ::crosshair, 2, color(0xfcf2fb));
        AddOption("Set crosshair to selected color", menuId, "GREY", ::crosshair, 2, color(0x8c818b));
        break;

        case "background_color": 
        AddOption("Set menu background to selected color", menuId, "Rainbow Background", ::toggle_rainbow_background);
        AddOption("Set menu background to selected color", menuId, "Reset Color", ::SetMenuBackground, color(0x000000), "default");
        AddOption("Set menu background to selected color", menuId, "^1RED", ::SetMenuBackground, color(0xe32b1e), "red");
        AddOption("Set menu background to selected color", menuId, "^1DARK RED", ::SetMenuBackground, color(0x820b03), "dark_red");
        AddOption("Set menu background to selected color", menuId, "^2GREEN", ::SetMenuBackground, color(0x2bde21), "green");
        AddOption("Set menu background to selected color", menuId, "^2DARK GREEN", ::SetMenuBackground, color(0x006e26), "dark_green");
        AddOption("Set menu background to selected color", menuId, "^3YELLOW", ::SetMenuBackground, color(0xf7ed20), "yellow");
        AddOption("Set menu background to selected color", menuId, "^3DARK YELLOW", ::SetMenuBackground, color(0x999411), "dark_yellow");
        AddOption("Set menu background to selected color", menuId, "^4BLUE", ::SetMenuBackground, color(0x204bf7), "blue");
        AddOption("Set menu background to selected color", menuId, "^4DARK BLUE", ::SetMenuBackground, color(0x020e75), "dark_blue");
        AddOption("Set menu background to selected color", menuId, "^5CYAN", ::SetMenuBackground, color(0x45c0f5), "cyan");
        AddOption("Set menu background to selected color", menuId, "^5DARK CYAN", ::SetMenuBackground, color(0x058781), "dark_cyan");
        AddOption("Set menu background to selected color", menuId, "^6PINK", ::SetMenuBackground, color(0xf545f2), "pink");
        AddOption("Set menu background to selected color", menuId, "^6DARK PINK", ::SetMenuBackground, color(0x870573), "dark_pink");
        AddOption("Set menu background to selected color", menuId, "^6HOT PINK", ::SetMenuBackground, color(0xff00bb), "hot_pink");
        AddOption("Set menu background to selected color", menuId, "^0BLACK", ::SetMenuBackground, color(0x000000), "black");
        AddOption("Set menu background to selected color", menuId, "^7WHITE", ::SetMenuBackground, color(0xfcf2fb), "white");
        AddOption("Set menu background to selected color", menuId, "GREY", ::SetMenuBackground, color(0x8c818b), "grey");
        break;

        case "save_menu_config":
        AddSubmenu(menuId, "save_menu_config_debug", "[ ^5Config Debug Options^7 ]", undefined ,3);
        AddOption("Save current menu color between matches", menuId, "Save Menu Color", ::ice_CrossGameCache, "Menu Color", "ice_menu_color", self.icecolor_string);
        AddOption("Save current menu background \ncolor between matches", menuId, "Save Menu Background Color", ::ice_CrossGameCache, "Menu BackGround Color", "ice_menuBG_color", self.ice_mBG_cachedstring);
        AddOption("Save current menu background \nalpha between matches", menuId, "Save Menu Background Alpha", ::ice_CrossGameCache, "Menu BackGround Alpha", "ice_menuBG_alpha", self.bg_alpha);
        AddOption("Save current gun as next \nmatch's starter gun", menuId, "Save Current Gun As Starter Gun", ::ReturnCurrentWeapon, "Starter Weapon", "ice_starter_pistol");
        break;

        case "save_menu_config_debug":
        AddOption("Developer test option", menuId, "Change to cached background color", ::SetMenuBackground, undefined, GetDvarString( "ice_menuBG_color" ), true);
        AddOption("Developer test option", menuId, "Change to cached menu color", ::SetMenuColor, undefined, GetDvarString( "ice_menu_color" ), true);
        AddOption("Developer test option", menuId, "Print Cached Menu Color", ::do_dvar_slider, "ice_menu_color", 2);
        AddOption("Developer test option", menuId, "Print Saved Weapon", ::do_dvar_slider, "ice_starter_pistol", 2);
        AddOption("Developer test option", menuId, "Spawn saved Weapon", ::RetrieveCachedWeapon, self);
        break;

        case "zm_asylum_perk_tp":
        AddOption("Teleport to selected perk", menuId, "WonderFizz", ::ice_SetOrigin, self, (-176.6, -551.8, 227.4));
        AddOption("Teleport to selected perk", menuId, "Juggernog", ::ice_SetOrigin, self, (1262.47, -460, 64.4));
        AddOption("Teleport to selected perk", menuId, "Quick Revive", ::ice_SetOrigin, self, (1063.32, 400, 64.4));
        AddOption("Teleport to selected perk", menuId, "Mule Kick", ::ice_SetOrigin, self, (-9.58, 546.3, 64.4));
        AddOption("Teleport to selected perk", menuId, "Speed Cola", ::ice_SetOrigin, self, (-568.7, 634, 226.4));
        AddOption("Teleport to selected perk", menuId, "Double Tap", ::ice_SetOrigin, self, (428.8, -507.2, 226.4));
        break;

        case "cosmodrome_options":
        AddSubmenu(menuId, "cosmodrome_lander_cost", "[ ^5Set Lander Cost^7 ]", undefined ,3);
        AddSubmenu(menuId, "cosmodrome_ee", "[ ^5Easter Egg Options^7 ]", undefined ,3);
        AddOption("Will take all players with you", menuId, "Drivable Lander", ::move_lander, (1819.9,1810.25,2512.5));
        AddOption("Skips cooldown for the lander, use it now", menuId, "Clear Lander Cooldown", ::ice_clear_lander_cooldown);
        AddOption("Enables all boxes on the map", menuId, "Enable Lander Callboxes", ::enable_callboxes);
        AddOption("Ends current round and starts a monkey round", menuId, "Trigger Monkey Round", ::ice_trigger_monkey_round);
        AddOption("Auto-kill monkeys, faster/instant rounds", menuId, "AutoSkip Monkey Rounds", ::ice_auto_end_monkey_round);
        AddOption("Only you see this message", menuId, "Print Next Monkey Round", ::ice_print_mround);
        break;

        case "cosmodrome_ee":
        AddOption("Complete EE Step", menuId, "Teleport Generator", ::TeleportGenerator);
        AddOption("Complete EE Step", menuId, "Activate Computer", ::ActivateComputer);
        AddOption("Complete EE Step", menuId, "Activate Switches", ::ActivateSwitches);
        AddOption("Complete EE Step", menuId, "Refuel Rocket", ::RefuelRocket);
        AddOption("Complete EE Step", menuId, "Launch Rocket", ::LaunchRocket);
        AddOption("Complete EE Step", menuId, "Complete Time Clock", ::CompleteTimeClock);
        break;

        case "moon_digger":
        AddOption("Activates a random digger", menuId, "Activate Digger", ::ice_moon_activate_digger);
        AddOption("Speeds up all diggers", menuId, "Toggle Fast Diggers", ::FastExcavators);
        break;

        case "cosmodrome_lander_cost":
        AddOption("Set lander cost to default", menuId, "Set Default", ::ice_set_lander_cost, 250);
        for(s = 0; s <= 9000; s += 200)
        {
            AddOption("Set lander cost to selected value", menuId, "Set to " + s, ::ice_set_lander_cost, s);
        }
        break;

        case "teleporter_cost":
        AddOption("Set cost back to 0", menuId, "Set Default", ::test_tp_cost, 0);
        for(s = 200; s <= 10000; s += 200)
        {
            AddOption("Set Teleporter cost to selected value", menuId, "Set to ^1" + s, ::test_tp_cost, s);
        }
        break;

        case "moon_guns":
        AddOption("Spawn yourself selected weapon", menuId, "Give Microwave Gun", ::ice_moon_give_wavegun);
        AddOption("Spawn yourself selected weapon", menuId, "Give Dual Wave Gun", ::givewonder, "microwavegunlh_upgraded");
        AddOption("Spawn yourself selected weapon", menuId, "Give ShadowClaw DualWield", ::givewonder, "special_crossbowlh_upgraded");
        AddOption("Spawn yourself selected weapon", menuId, "Give L8 Circus", ::givewonder, "launcher_multi_upgraded");
        AddOption("Spawn yourself selected weapon", menuId, "Give BlackHole Bomb", ::givewonder, "black_hole_bomb");
        AddOption("Spawn yourself selected weapon", menuId, "Give Quantum Bomb", ::givewonder, "quantum_bomb");
        break;

        case "give_sword":
        AddOption("Spawn yourself selected weapon", menuId, "Knife", ::givewonder, "knife");
        #ifdef ZM AddOption("Spawn yourself selected weapon", menuId, "Bowie Knife", ::givewonderNoTake, "bowie_knife"); #endif
        AddOption("Spawn yourself selected weapon", menuId, "Fury's Song", ::givewonder, "melee_sword");
        #ifdef ZM AddSubmenu(menuId, "apothicon_swords", "[ ^5Apothicon Swords (Shadows of Evil)^7 ]"); 
        AddSubmenu(menuId, "keeper_sword", "[ ^5Keeper Swords (Shadows of Evil)^7 ]"); #endif
        break;

        case "pbar_test":
        AddOption("Developer test option", menuId, "Destroy", ::pbar_cleanup);
        AddOption("Developer test option", menuId, "Add Bar 99", ::progress_bar, "Test 99", 0.01);
        AddOption("Developer test option", menuId, "Add Bar 0", ::progress_bar, "Test 0", 0.5);
        AddOption("Developer test option", menuId, "Add Bar 1", ::progress_bar, "Test 1", 1);
        AddOption("Developer test option", menuId, "Add Bar 2", ::progress_bar, "Test 5", 5);
        AddOption("Developer test option", menuId, "Add Bar 3", ::progress_bar, "Test 7", 7);
        AddOption("Developer test option", menuId, "Add Bar 4", ::progress_bar, "Test 8", 8);
        AddOption("Developer test option", menuId, "Add Bar 5", ::progress_bar, "Test 9", 9);
        break;
        
        case "message_style_fade":
        AddOption("Message will fade in then out", menuId, "Youtube", ::CreateTextCustomFade, "youtube.com/nightwalkerlots");
        AddOption("Message will fade in then out", menuId, "Host Name", ::CreateTextCustomFade, HostsName());
        AddOption("Message will fade in then out", menuId, "Modded Lobby?", ::CreateTextCustomFade, "^5Modded Lobby?");
        AddOption("Message will fade in then out", menuId, "Suck me", ::CreateTextCustomFade, "You can all suck off " + HostsName());
        AddOption("Message will fade in then out", menuId, "Let's do EE", ::CreateTextCustomFade, "Let's Complete Easter Egg");
        AddOption("Message will fade in then out", menuId, "Yeet", ::CreateTextCustomFade, "Yeet");
        AddOption("Message will fade in then out", menuId, "Get hacked", ::CreateTextCustomFade, "Get hacked by " + HostsName());
        AddOption("Message will fade in then out", menuId, "Discord", ::CreateTextCustomFade, "Discord.gg/e6GKUsbFaE");
        AddOption("Message will fade in then out", menuId, "Who is hacking", ::CreateTextCustomFade, "Who is hacking?");
        break;

        case "message_style_tw":
        AddOption("Type Writer style message", menuId, "Creator Youtube", ::twforall, "^3Subscribe to ^2NightwalkerLots ^3on youtube");
        AddOption("Type Writer style message", menuId, "Menu Credit", ::TWMenuCredit);
        AddOption("Type Writer style message", menuId, "Your Host Is", ::twforall, self.name+"^1 is your host!");
        AddOption("Type Writer style message", menuId, "Still No Pickles", ::twforall, "^2Still no pickles");
        AddOption("Type Writer style message", menuId, "Modded Lobby?", ::twforall, "^5Who wants a ^2MODDED LOBBY^7?");
        AddOption("Type Writer style message", menuId, "Who's Hacking?'", ::twforall, "^5 WHO IS ^1HACKING?");
        AddOption("Type Writer style message", menuId, "WHERE'S THE STORE?", ::twforall, "^5 ASK LIAM FOR THE ^1STORE^7!!");
        break;
        
        case "message_style_top_print":
        AddSubmenu(menuId, "randomized_messages", "[ ^5Randomized Messages^7 ]");
        AddOption("iprint messages at top of screen", menuId, "Creator Youtube", serious::printforall, "^3Subscribe to ^2NightwalkerLots ^3on youtube");
        AddOption("iprint messages at top of screen", menuId, "Menu Credit", serious::MenuCredit);
        AddOption("iprint messages at top of screen", menuId, "Your Host Is", serious::printforall, serious::HostsName()+"^1 is your host!");
        AddOption("iprint messages at top of screen", menuId, "Lets find more players", serious::printforall, "^5LET'S FIND MORE PLAYERS");
        AddOption("iprint messages at top of screen", menuId, "Modded Lobby?", serious::printforall, "^5Who wants a ^2MODDED LOBBY^7?");
        break;

        case "randomized_messages":
        AddOption("iprint messages at top of screen", menuId, "Random Meme Messages", ::Display_Random_ModMessage);
        AddOption("iprint messages at top of screen", menuId, "Random Yes Response", ::Display_yes_message);
        AddOption("iprint messages at top of screen", menuId, "Random No Response", ::Display_no_message);
        AddOption("iprint messages at top of screen", menuId, "Random Maybe Response", ::Display_maybe_message);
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
        AddSubmenu(menuId, "powerup_binds", "[ ^5Spawn Powerups^7 ]");
        //AddOption("Developer test option", menuId, "Test", ::debug_keybind_current);
        AddOption("Change keybind to selected option", menuId, "Godmode to ^13", ::ice_keybind_changer, "3", "godmode");
        AddOption("Change keybind to selected option", menuId, "Godmode to ^12", ::ice_keybind_changer, "2", "godmode");
        AddOption("Change keybind to selected option", menuId, "NoTarget to ^13", ::ice_keybind_changer, "3", "notarget");
        AddOption("Change keybind to selected option", menuId, "NoTarget to ^12", ::ice_keybind_changer, "2", "notarget");
        AddOption("Change keybind to selected option", menuId, "KillAura to ^13", ::ice_keybind_changer, "3", "killaura");
        AddOption("Change keybind to selected option", menuId, "KillAura to ^12", ::ice_keybind_changer, "2", "killaura");
        AddOption("Change keybind to selected option", menuId, "+1000 Points to ^13", ::ice_keybind_changer, "3", "points");
        AddOption("Change keybind to selected option", menuId, "+1000 Points to ^12", ::ice_keybind_changer, "2", "points");
        AddOption("Change keybind to selected option", menuId, "PhoenixUp to ^13", ::ice_keybind_changer, "3", "phoenix");
        AddOption("Change keybind to selected option", menuId, "PhoenixUp to ^12", ::ice_keybind_changer, "2", "phoenix");
        AddOption("Change keybind to selected option", menuId, "NoClip to ^13", ::ice_keybind_changer, "3", "noclip");
        AddOption("Change keybind to selected option", menuId, "NoClip to ^12", ::ice_keybind_changer, "2", "noclip");
        AddOption("Change keybind to selected option", menuId, "RefillAmmo to ^13", ::ice_keybind_changer, "3", "refillammo");
        AddOption("Change keybind to selected option", menuId, "RefillAmmo to ^12", ::ice_keybind_changer, "2", "refillammo");
        AddOption("Change keybind to selected option", menuId, "RefillAmmo All to ^13", ::ice_keybind_changer, "3", "refillammoall");
        AddOption("Change keybind to selected option", menuId, "RefillAmmo All to ^12", ::ice_keybind_changer, "2", "refillammoall");
        break;

        case "powerup_binds":
        AddOption("Change keybind to selected option", menuId, "Spawn Nuke to ^13", ::ice_keybind_changer, "3", "nuke");
        AddOption("Change keybind to selected option", menuId, "Spawn Nuke to ^12", ::ice_keybind_changer, "2", "nuke");
        AddOption("Change keybind to selected option", menuId, "Spawn MiniGun to ^13", ::ice_keybind_changer, "3", "minigun");
        AddOption("Change keybind to selected option", menuId, "Spawn MiniGun to ^12", ::ice_keybind_changer, "2", "minigun");
        
        break;

        case "dice_roll":
        AddSubmenu(menuId, "dice_bet", "[ ^5Set Bet^7 ]");
        AddOption("Play a gamble of dice against the house", menuId, "Roll Dice", ::RollDice);
        AddOption("Convert all money to zombie points", menuId, "Cash Out", ::DiceCashOut);
        break;

        case "dice_bet":
        for(h = 100; h <= 2500; h += 100)
        {
            AddOption("Set bet amount to value", menuId, "Set to " + h, ::SetDiceBet, h);
        }
        break;

        //player = self, mode = "normal", color = (0,0,0), coloralias
        case "ice_hm_options":
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Rainbow", ::ice_sethitmarker_color, self, "rainbow", undefined, "Rainbow");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Bright ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(229,73,125), "Bright Red");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Dark ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(198,2,61), "Dark Red");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^1Red", ::ice_sethitmarker_color, self, "normal", color_rgb(1,0,0), "Red");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Bright ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(10,76,255), "Bright Blue");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Dark ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(0,53,199), "Dark Blue");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^4Blue", ::ice_sethitmarker_color, self, "normal", color_rgb(18,53,230), "Blue");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Dark ^2Green", ::ice_sethitmarker_color, self, "normal", color_rgb(37,199,0), "Dark Green");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^2Green", ::ice_sethitmarker_color, self, "normal", color_rgb(60,230,18), "Green");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^5Cyan", ::ice_sethitmarker_color, self, "normal", color_rgb(50,235,235), "Cyan");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^3Yellow", ::ice_sethitmarker_color, self, "normal", color_rgb(246,253,31), "Yellow");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set ^6Pink", ::ice_sethitmarker_color, self, "normal", color_rgb(239,105,239), "Pink");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Pastel ^6Pink", ::ice_sethitmarker_color, self, "normal", color_rgb(255,128,108), "Patel Pink");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Orange", ::ice_sethitmarker_color, self, "normal", color_rgb(247,115,14), "Orange");
        AddOption("Hitmarker color applies to only you\nSet player's hitmarker color via client options", menuId, "Set Purple", ::ice_sethitmarker_color, self, "normal", color_rgb(142,79,236), "Purple");
        break;

        case "uem_options":
        AddSubmenu(menuId, "uem_debug", "[ ^5UEM Debugs^7 ]");
        if(icedev(self)) { AddSubmenu(menuId, "uem_stats", "[ ^5UEM Stat Edit^7 ]"); }
        AddSubmenu(menuId, "uem_xp_mult_options", "[ ^5UEM XP Mult^7 ]");
        AddOption("(Ultimate Experiance Mod)\nDropped Ammo Bags fly towards you", menuId, "UEM Ammo Magnet", ::uem_ammo_yeet);
        AddOption("(Ultimate Experiance Mod)\nEarn 0.3 percent of Camo XP needed per kill", menuId, "Toggle UEM .3x Camo XP", ::uem_weap_xp_toggle);
        AddOption("(Ultimate Experiance Mod)\nIncreased chance of XP Powerup dropping\nMust increase Powerup Drop chance via powerup options too", menuId, "Toggle UEM High XP Chance", ::UEM_xp_chance_toggle);
        AddOption("(Ultimate Experiance Mod)\nForces a Extraction to happen. Better for saving stats", menuId, "Start UEM Exfil", ::uem_do_exfil);
        AddOption("(Ultimate Experiance Mod)\nEnables list of mods the dev likes to use each match", menuId, "UEM Starter Pack", ::do_uem_starter_pack);
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Enables XP gain while using the menu", menuId, "UEM XP Protection", ::toggle_uem_xp_overide);
        break;

        case "uem_stats":
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Give double current BR XP", menuId, "Double BrutalRank XP", ::ice_uem_brutal_lvlup);
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Add Player Level", menuId, "Current Level ++", ::uem_change_level, self, "plus");
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Add Player Level", menuId, "Current Level --", ::uem_change_level, self, "minus");
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Add Player Level", menuId, "Prestige Legend ++", ::uem_add_prestige_legend, self);

        break;

        case "uem_debug":
        AddOption("(Ultimate Experiance Mod)\nDeveloper only. Give 100 Camo XP to current weapon", menuId, "Give UEM Camo XP", ::uem_give_weap_xp);
        AddOption("(Ultimate Experiance Mod)\nDeveloper debug option", menuId, "UEM XP Pause Detection", ::ice_uem_xpfreeze_print_toggle);
        AddOption("(Ultimate Experiance Mod)\nDeveloper debug option", menuId, "UEM XP Monitor Print", ::ice_uem_xp_monitor);
        AddOption("(Ultimate Experiance Mod)\nDeveloper debug option", menuId, "Print UEM XP", ::ice_test_uem_xpprint);
        AddOption("(Ultimate Experiance Mod)\nDeveloper debug option", menuId, "Print UEM BrutalRank", ::ice_test_uem_brprint);
        AddOption("(Ultimate Experiance Mod)\nDeveloper debug option", menuId, "Test UEM Enable XP", ::ice_uem_enable_xp);
        break;

        case "debug_ice_funcs": 
        AddSubmenu(menuId, "shader_debugs", "[ ^5Shader Move Debug^7 ]");
        AddOption("Developer debug option", menuId, "Menu Debug Events", ::ice_debugevent_toggle );
        AddOption("Developer debug option", menuId, "Test Shader defines", ::ice_shader_savestate_debug );
        AddOption("Developer debug option", menuId, "Test Shader", ::CreateShader );
        AddOption("Developer debug option", menuId, "Print Origin", ::print_origin, self);
        AddOption("Developer debug option", menuId, "Print Level", ::Print_level);
        AddOption("Developer debug option", menuId, "Toggle Debug Damage Print", ::ice_damage_debugprint_toggle);
        AddOption("Developer debug option, for custom map development", menuId, "Enable Developer Mode", ::enable_dev_mode);
        AddOption("Developer debug option", menuId, "Event Notiv Test 1", ::HostHintText, "^4Test 1");
        AddOption("Developer debug option", menuId, "Event Notiv Test 2", ::HostHintText, "^9Test 2");
        break;

        case "shader_debugs":
        AddOption("Developer debug option", menuId, "x ++", ::MoveShader, "x", "plus");
        AddOption("Developer debug option", menuId, "x --", ::MoveShader, "x", "minus");
        AddOption("Developer debug option", menuId, "y ++", ::MoveShader, "y", "plus");
        AddOption("Developer debug option", menuId, "y --", ::MoveShader, "y", "minus");
        break;

        case "message_style_ui":
        AddOption("Enables the draw of UI Text", menuId, "Toggle UI Message", ::toggle_ui_message);
        AddOption("Enables UI text to cycle colors", menuId, "Toggle Rainbow", ::toggle_ui_rainbow);
        AddOption("All players see this message", menuId, "Youtube", ::CreateTextCustom, "youtube.com/nightwalkerlots");
        AddOption("All players see this message", menuId, "Host Name", ::CreateTextCustom, HostsName());
        AddOption("All players see this message", menuId, "Modded Lobby?", ::CreateTextCustom, "Modded Lobby?");
        AddOption("All players see this message", menuId, "IceBreaker", ::CreateTextCustom, "ICEBREAKER V4");
        AddOption("All players see this message", menuId, "Join Discord", ::CreateTextCustom, "discord.gg/e6GKUsbFaE");
        AddOption("All players see this message", menuId, "Suck me", ::CreateTextCustom, "You can all suck off " + HostsName());
        AddOption("All players see this message", menuId, "Let's do EE", ::CreateTextCustom, "Let's Complete Easter Egg");
        AddOption("All players see this message", menuId, "Get hacked", ::CreateTextCustom, "Get hacked by " + HostsName());
        AddOption("All players see this message", menuId, "Who's hacking", ::CreateTextCustom, "Who's Hacking?");
        break;
        
        case "play_sounds":
        AddSubmenu(menuId, "sound_zombies", "[ ^5ZM Sounds^7 ]");
        for(i = 1; i < 4; i++) {
            AddOption(undefined, menuId, "Eye Candy " + i, ::PlaySound_All, "zmb_bgb_eyecandy_" + i);
        }
        AddOption(undefined, menuId, "Fear in headlights start", ::PlaySound_All, "zmb_bgb_fearinheadlights_start");
        break;

        case "pap_set_price":
        AddOption("Set back to normal price", menuId,"Set Default", ::pap_settings, 1, -1);
        AddOption("Free pap for all players", menuId,"Set Free", ::pap_settings, 1, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption("Set pack a punch price to selected value", menuId, "Set to " + h, ::pap_settings, 1, h);
        }
        break;

        case "debris_price":
        AddOption("Set price back to normal value", menuId,"Set Default", ::setalldebriscost, 1000);
        AddOption("Set price free for all players", menuId,"Set Free", ::setalldebriscost, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption("Set pack a debris to selected value", menuId, "Set to " + h, ::setalldebriscost, h);
        }
        break;

        case "wonderfiz_set_price":
        AddOption("Set price back to default", menuId,"Set Default", ::ice_free_random_perk_machine, 1500);
        AddOption("Free perks for all players", menuId,"Set Free", ::ice_free_random_perk_machine, 0);
        for(h = 100; h <= 10000; h += 200)
        {
            AddOption("Set WonderFiz price to selected value", menuId, "Set to " + h, ::ice_free_random_perk_machine, h);
        }
        break;
        
        case "sound_zombies":
        foreach(k, v in level.zombie_sounds)
        {
            AddOption("Sound must be loaded by level to work", menuId, MakeLocalizedString(v), ::PlaySound_All, k);
        }
        break;
        
        case "origin_ee_steps":
        AddOption("Complete EE Step", menuId, "1 Medalians", ::tomb_ee_steps, 1);
        AddOption("Complete EE Step", menuId, "2 Staff Placement", ::tomb_ee_steps, 2);
        AddOption("Complete EE Step", menuId, "3 Little Lost Girl", ::tomb_ee_steps, 3);
        AddOption("Complete EE Step", menuId, "4 Mech Fight", ::tomb_ee_steps, 4);
        AddOption("Complete EE Step", menuId, "5 Maxis Drone", ::tomb_ee_steps, 5);
        AddOption("Complete EE Step", menuId, "6 Punch Upgrade", ::tomb_ee_steps, 6);
        AddOption("Complete EE Step", menuId, "7 Absorb Soul", ::tomb_ee_steps, 7);
        AddOption("Complete EE Step", menuId, "8 Free Girl", ::tomb_ee_steps, 8);
        AddOption("Complete EE Step", menuId, "Finish Main Flags", ::tomb_ee_steps, 9);
        AddOption("Run Script to complete whole EE", menuId, "Trigger Whole EE", ::tomb_do_ee);
        break;
        
        case "fx_options":
        AddOption("Delete all spawned Effects", menuId, "FX Delete", ::ice_deletefx);
        AddOption("Turn off all Visual Effects on screen", menuId, "VFX Off", ::clientfield_fxset, 0, 0);
        AddOption("Profit Sharing on-screen visuals", menuId, "Money VFX", ::clientfield_fxset, "zm_bgb_profit_sharing_1p_fx", 1);
        AddOption("Near Death on-screen visuals", menuId, "near death VFX", ::clientfield_fxset, "zm_bgb_near_death_experience_1p_fx", 1);
        AddOption("Spawns lightning effects on the player.\nThis is seen by all players", menuId, "Toggle Lightning Man", ::ice_lightningman);
        AddOption("Spawns smoke effects on the player.\nThis is seen by all players", menuId, "Toggle Smoke Man", ::ice_smokeman);
        AddSubmenu(menuId, "fx2_options", "[ ^5FX Particles^7 ]");
        break;

        case "place_ka_beacon": 
        AddSubmenu(menuId, "beacon_set_model", "[ ^5Set Beacon Model^7 ]");
        AddSubmenu(menuId, "fx_beacon_options", "[ ^5Set Beacon FX^7 ]");
        AddOption("Beacon will AutoKill zombies that get near it", menuId, "Toggle KillAura Beacon", ::ice_spawn_killaura_beacon);
        break;

        case "fx_beacon_options":
        foreach(k, v in level._effect)
        {
            AddOption("\nSet beacon to selected FX", menuId, MakeLocalizedString(v), ::ice_set_beacon_fx, k);
        }
        break;

        case "fx2_options":
        foreach(k, v in level._effect)
        {
            AddOption("\nSpawn selected FX", menuId, MakeLocalizedString(v), ::ice_playfx, k, self);
        }
        break;
        
        case "vision_options":
        if(level.script == "zm_cosmodrome") { AddOption(undefined, menuId, "Color Vision", ::set_vision, 6); }
        AddOption("Activate selected vision", menuId, "Water", ::ToggleWaterVision);
        AddOption("Activate selected vision", menuId, "Blur", ::vision_wobble);
        AddOption("Activate selected vision", menuId, "Candy", ::set_vision, 1);
        AddOption("Activate selected vision", menuId, "Idle Eyes", ::set_vision, 2);
        AddOption("Activate selected vision", menuId, "Now you see me", ::set_vision, 3);
        AddOption("Activate selected vision", menuId, "In plain sight", ::set_vision, 4);
        AddOption("Activate selected vision", menuId, "Player Hurt Blur", ::set_vision, 5);
        break;
        
        case "zod_sounds":
        AddOption(undefined, menuId, "zmb_zod_sword_symbol_right", ::PlaySound_All, "zmb_zod_sword_symbol_right");
        AddOption(undefined, menuId, "zmb_zod_sword_symbol_wrong", ::PlaySound_All, "zmb_zod_sword_symbol_wrong");
        AddOption(undefined, menuId, "zmb_zod_fuse_place", ::PlaySound_All, "zmb_zod_fuse_place");
        AddOption(undefined, menuId, "zmb_zod_shadfight_shield_up_short", ::PlaySound_All, "zmb_zod_shadfight_shield_up_short");
        AddOption(undefined, menuId, "zmb_zod_apothigod_vox_warn_attack", ::PlaySound_All, "zmb_zod_apothigod_vox_warn_attack");
        AddOption(undefined, menuId, "zmb_zod_keeper_charge_up", ::PlaySound_All, "zmb_zod_keeper_charge_up");
        AddOption(undefined, menuId, "zmb_zod_beam_fire_success_3", ::PlaySound_All, "zmb_zod_beam_fire_success_3");
        AddOption(undefined, menuId, "zmb_zod_endigc_whitescreen", ::PlaySound_All, "zmb_zod_endigc_whitescreen");
        AddOption(undefined, menuId, "zmb_ee_main_book_aflame", ::PlaySound_All, "zmb_ee_main_book_aflame");
        AddOption(undefined, menuId, "zmb_zod_totem_place", ::PlaySound_All, "zmb_zod_totem_place");
        AddOption(undefined, menuId, "zmb_zod_shadfight_shield_down", ::PlaySound_All, "zmb_zod_shadfight_shield_down");
        AddOption(undefined, menuId, "evt_nuke_flash", ::PlaySound_All, "evt_nuke_flash");
        AddOption(undefined, menuId, "zmb_shadowman_tele_in", ::PlaySound_All, "zmb_shadowman_tele_in");
        AddOption(undefined, menuId, "zmb_zod_radio_activate", ::PlaySound_All, "zmb_zod_radio_activate");
        AddOption(undefined, menuId, "zmb_vocals_margwa_pain_small", ::PlaySound_All, "zmb_vocals_margwa_pain_small");
        AddOption(undefined, menuId, "zmb_zod_ee_bowling_cheer", ::PlaySound_All, "zmb_zod_ee_bowling_cheer");
        AddOption(undefined, menuId, "zmb_zod_sprayer_pickup", ::PlaySound_All, "zmb_zod_sprayer_pickup");
        AddOption(undefined, menuId, "zmb_zod_sprayer_use", ::PlaySound_All, "zmb_zod_sprayer_use");
        AddOption(undefined, menuId, "evt_zod_pod_open_grenade", ::PlaySound_All, "evt_zod_pod_open_grenade");
        AddOption(undefined, menuId, "evt_zod_pod_open_weapon", ::PlaySound_All, "evt_zod_pod_open_weapon");
        AddOption(undefined, menuId, "zmb_teleporter_teleport_out", ::PlaySound_All, "zmb_teleporter_teleport_out");
        AddOption(undefined, menuId, "zmb_teleporter_teleport_2d", ::PlaySound_All, "zmb_teleporter_teleport_2d");
        AddOption(undefined, menuId, "zmb_teleporter_teleport_in", ::PlaySound_All, "zmb_teleporter_teleport_in");
        AddOption(undefined, menuId, "zmb_bm_interaction_machine_start", ::PlaySound_All, "zmb_bm_interaction_machine_start");
        AddOption(undefined, menuId, "evt_police_box_siren", ::PlaySound_All, "evt_police_box_siren");
        break;
        
        case "tomb_sounds":
        AddOption(undefined, menuId, "zmb_ee_mus_activate", ::PlaySound_All, "zmb_ee_mus_activate");
        AddOption(undefined, menuId, "zmb_sam_egg_success", ::PlaySound_All, "zmb_sam_egg_success");
        AddOption(undefined, menuId, "evt_medal_acquired", ::PlaySound_All, "evt_medal_acquired");
        AddOption(undefined, menuId, "zmb_player_death_fall", ::PlaySound_All, "zmb_player_death_fall");
        AddOption(undefined, menuId, "zmb_cherry_explode", ::PlaySound_All, "zmb_cherry_explode");
        AddOption(undefined, menuId, "zmb_vocals_capzomb_spawn", ::PlaySound_All, "zmb_vocals_capzomb_spawn");
        AddOption(undefined, menuId, "zmb_capturezone_success", ::PlaySound_All, "zmb_capturezone_success");
        AddOption(undefined, menuId, "zmb_footprintbox_disappear", ::PlaySound_All, "zmb_footprintbox_disappear");
        AddOption(undefined, menuId, "zmb_spawn_powerup", ::PlaySound_All, "zmb_spawn_powerup");
        AddOption(undefined, menuId, "zmb_powerup_grabbed", ::PlaySound_All, "zmb_powerup_grabbed");
        AddOption(undefined, menuId, "zmb_chamber_wallchange", ::PlaySound_All, "zmb_chamber_wallchange");
        AddOption(undefined, menuId, "zmb_craftable_pickup", ::PlaySound_All, "zmb_craftable_pickup");
        AddOption(undefined, menuId, "zmb_qrdrone_leave", ::PlaySound_All, "zmb_qrdrone_leave");
        AddOption(undefined, menuId, "zmb_buildable_pickup_complete", ::PlaySound_All, "zmb_buildable_pickup_complete");
        AddOption(undefined, menuId, "evt_dig", ::PlaySound_All, "evt_dig");
        AddOption(undefined, menuId, "zmb_squest_golden_anything", ::PlaySound_All, "zmb_squest_golden_anything");
        AddOption(undefined, menuId, "evt_zombie_dig_dirt", ::PlaySound_All, "evt_zombie_dig_dirt");
        AddOption(undefined, menuId, "evt_grenade_digup", ::PlaySound_All, "evt_grenade_digup");
        AddOption(undefined, menuId, "zmb_squest_whiteout", ::PlaySound_All, "zmb_squest_whiteout");
        AddOption(undefined, menuId, "zmb_medallion_pickup", ::PlaySound_All, "zmb_medallion_pickup");
        AddOption(undefined, menuId, "zmb_easteregg_scarydog", ::PlaySound_All, "zmb_easteregg_scarydog");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_pickup", ::PlaySound_All, "zmb_squest_oiptablet_pickup");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_place_table", ::PlaySound_All, "zmb_squest_oiptablet_place_table");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_get_reward", ::PlaySound_All, "zmb_squest_oiptablet_get_reward");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_bathe", ::PlaySound_All, "zmb_squest_oiptablet_bathe");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_dirtied", ::PlaySound_All, "zmb_squest_oiptablet_dirtied");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_pickup_clean", ::PlaySound_All, "zmb_squest_oiptablet_pickup_clean");
        AddOption(undefined, menuId, "zmb_squest_oiptablet_charged", ::PlaySound_All, "zmb_squest_oiptablet_charged");
        AddOption(undefined, menuId, "evt_footfall_robot_intro", ::PlaySound_All, "evt_footfall_robot_intro");
        AddOption(undefined, menuId, "zmb_robot_pre_stomp_a", ::PlaySound_All, "zmb_robot_pre_stomp_a");
        AddOption(undefined, menuId, "zmb_robot_leg_whoosh", ::PlaySound_All, "zmb_robot_leg_whoosh");
        AddOption(undefined, menuId, "zmb_robot_foot_alarm", ::PlaySound_All, "zmb_robot_foot_alarm");
        AddOption(undefined, menuId, "zmb_bot_elevator_ride_up", ::PlaySound_All, "zmb_bot_elevator_ride_up");
        AddOption(undefined, menuId, "zmb_giantrobot_fall", ::PlaySound_All, "zmb_giantrobot_fall");
        AddOption(undefined, menuId, "zmb_zombieblood_3rd_plane_explode", ::PlaySound_All, "zmb_zombieblood_3rd_plane_explode");
        break;

        case "messages":
        AddSubmenu(menuId, "message_custome", "[ ^5Custom Message^7 ]");
        AddSubmenu(menuId, "message_style_tw", "[ ^5TypeWriter Style^7 ]");
        AddSubmenu(menuId, "message_style_top_print", "[ ^5Top Print Style^7 ]");
        AddSubmenu(menuId, "messant_hint_print", "[ ^5Hint Center Style^7 ]");
        AddSubmenu(menuId, "message_style_ui", "[ ^5UI Center Style^7 ]");
        AddSubmenu(menuId, "message_style_fade", "[ ^5UI Fade Style^7 ]");
        AddSubmenu(menuId, "pbar_test", "[ ^5Pbar Tests^7 ]");
        AddOption("Advertises the menu to all players", menuId, "Toggle Discord Advert", ::ice_display_discord_advert);
        AddOption("Spams button messages on screen", menuId, "Button Spam", ::Do_ButtonSpam);
        break;

        case "messant_hint_print":
        AddOption("All players see this", menuId, "Random Yes", ::Display_yes_message, "hint");
        AddOption("All players see this", menuId, "Random No", ::Display_no_message, "hint");
        AddOption("All players see this", menuId, "Random Maybe", ::Display_maybe_message, "hint");
        AddOption("All players see this", menuId, "Random Meme Msg", ::Display_Random_ModMessage, "hint");
        break;
        
        case "add_message_letter":
        AddOption("Add leter to custom text UI message", menuId, "A", ::Do_CustomMessage_UI, 0, "A");
        AddOption("Add leter to custom text UI message", menuId, "B", ::Do_CustomMessage_UI, 0, "B");
        AddOption("Add leter to custom text UI message", menuId, "C", ::Do_CustomMessage_UI, 0, "C");
        AddOption("Add leter to custom text UI message", menuId, "D", ::Do_CustomMessage_UI, 0, "D");
        AddOption("Add leter to custom text UI message", menuId, "E", ::Do_CustomMessage_UI, 0, "E");
        AddOption("Add leter to custom text UI message", menuId, "F", ::Do_CustomMessage_UI, 0, "F");
        AddOption("Add leter to custom text UI message", menuId, "G", ::Do_CustomMessage_UI, 0, "G");
        AddOption("Add leter to custom text UI message", menuId, "H", ::Do_CustomMessage_UI, 0, "H");
        AddOption("Add leter to custom text UI message", menuId, "I", ::Do_CustomMessage_UI, 0, "I");
        AddOption("Add leter to custom text UI message", menuId, "J", ::Do_CustomMessage_UI, 0, "J");
        AddOption("Add leter to custom text UI message", menuId, "K", ::Do_CustomMessage_UI, 0, "K");
        AddOption("Add leter to custom text UI message", menuId, "L", ::Do_CustomMessage_UI, 0, "L");
        AddOption("Add leter to custom text UI message", menuId, "M", ::Do_CustomMessage_UI, 0, "M");
        AddOption("Add leter to custom text UI message", menuId, "N", ::Do_CustomMessage_UI, 0, "N");
        AddOption("Add leter to custom text UI message", menuId, "O", ::Do_CustomMessage_UI, 0, "O");
        AddOption("Add leter to custom text UI message", menuId, "P", ::Do_CustomMessage_UI, 0, "P");
        AddOption("Add leter to custom text UI message", menuId, "Q", ::Do_CustomMessage_UI, 0, "Q");
        AddOption("Add leter to custom text UI message", menuId, "R", ::Do_CustomMessage_UI, 0, "R");
        AddOption("Add leter to custom text UI message", menuId, "S", ::Do_CustomMessage_UI, 0, "S");
        AddOption("Add leter to custom text UI message", menuId, "T", ::Do_CustomMessage_UI, 0, "T");
        AddOption("Add leter to custom text UI message", menuId, "U", ::Do_CustomMessage_UI, 0, "U");
        AddOption("Add leter to custom text UI message", menuId, "V", ::Do_CustomMessage_UI, 0, "V");
        AddOption("Add leter to custom text UI message", menuId, "W", ::Do_CustomMessage_UI, 0, "W");
        AddOption("Add leter to custom text UI message", menuId, "X", ::Do_CustomMessage_UI, 0, "X");
        AddOption("Add leter to custom text UI message", menuId, "Y", ::Do_CustomMessage_UI, 0, "Y");
        AddOption("Add leter to custom text UI message", menuId, "Z", ::Do_CustomMessage_UI, 0, "Z");
        break;


        case "give_options":
        AddOption("Open AAT debug UI to help with tweaking", menuId, "Toggle AAT debug UI", ::do_aat_slider, 0, 1);
        //AddOption(undefined, menuId, "No AAT Cooldown", ::do_aat_cooldown);
        AddOption(undefined, menuId, "Reset AAT stats", ::do_aat_slider, 0, 0);
        AddOption(undefined, menuId, "Activation Chance --", ::do_aat_slider, 1, 0);
        AddOption(undefined, menuId, "Activation Chance ++", ::do_aat_slider, 1, 1);
        AddOption(undefined, menuId, "Attacker Cooldown --", ::do_aat_slider, 2, 0);
        AddOption(undefined, menuId, "Attacker Cooldown ++", ::do_aat_slider, 2, 1);
        AddOption(undefined, menuId, "Global Cooldown --", ::do_aat_slider, 3, 0);
        AddOption(undefined, menuId, "Global Cooldown ++", ::do_aat_slider, 3, 1);
        AddOption(undefined, menuId, "Entity Cooldown --", ::do_aat_slider, 4, 0);
        AddOption(undefined, menuId, "Entity Cooldown ++", ::do_aat_slider, 4, 1);
        break;

        case "powerup_chance":
        AddOption(undefined, menuId, "Reset Drop Chance", ::DoPowerup_DropChance, 0, 0);
        AddOption("Set powerup drop chance to selected value", menuId, "100 Percent Chance", ::DoPowerup_DropChance, 1, 1);
        AddOption("Set powerup drop chance to selected value", menuId, "50 Percent Chance", ::DoPowerup_DropChance, 1, 2);
        AddOption("Set powerup drop chance to selected value", menuId, "33 Percent Chance", ::DoPowerup_DropChance, 1, 3);
        AddOption("Set powerup drop chance to selected value", menuId, "25 Percent Chance", ::DoPowerup_DropChance, 1, 4);
        AddOption("Set powerup drop chance to selected value", menuId, "20 Percent Chance", ::DoPowerup_DropChance, 1, 5);
        AddOption("Set powerup drop chance to selected value", menuId, "17 Percent Chance", ::DoPowerup_DropChance, 1, 6);
        AddOption("Set powerup drop chance to selected value", menuId, "14 Percent Chance", ::DoPowerup_DropChance, 1, 7);
        AddOption("Set powerup drop chance to selected value", menuId, "13 Percent Chance", ::DoPowerup_DropChance, 1, 8);
        AddOption("Set powerup drop chance to selected value", menuId, "11 Percent Chance", ::DoPowerup_DropChance, 1, 9);
        AddOption("Set powerup drop chance to selected value", menuId, "10 Percent Chance", ::DoPowerup_DropChance, 1, 10);
        AddOption("Set powerup drop chance to selected value", menuId, "9 Percent Chance", ::DoPowerup_DropChance, 1, 11);
        AddOption("Set powerup drop chance to selected value", menuId, "7 Percent Chance", ::DoPowerup_DropChance, 1, 12);
        AddOption("Set powerup drop chance to selected value", menuId, "6 Percent Chance", ::DoPowerup_DropChance, 1, 15);
        AddOption("Set powerup drop chance to selected value", menuId, "5 Percent Chance", ::DoPowerup_DropChance, 1, 18);
        break;

        case "zod_progress":
        AddOption(undefined, menuId,"Power All Transformers", ::soe_enable_transformers);
        AddOption(undefined, menuId,"Give Summoning Key", ::SKeyGrab, self);
        AddOption(undefined, menuId, "Ready Civil Protector", ::CivilProtector, self); 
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

        case "zombie_health":
        AddOption("Set zombie health back to normal", menuId, "Reset AI Health", ::SetZombHealth, 0, 1);
        AddSubmenu(menuId, "zombe_health_amount", "[ ^5Health Amount^7 ]");
        break;

        case "zombe_health_amount":
        for(a = 0; a <= 5000; a += 100)
        {
            AddOption("Zombies will have health of selected value", menuId, "Set AI Health to " + a, ::SetZombHealth, a, 0);
        }
        break;

        case "bullet_dp":
        for(a = 0; a <= 20; a += 1)
        {
            string1 = "default";
            AddOption(undefined, menuId, "Change Bullet to " + a, ::SetProjectiles, string1, 2, a);
        }
        break;
        
        case "dvar_riotshield_fling_damage_shield":
        for(a = 0; a <= 1010; a += 10)
        {
            string = (a == 0 ? "Default" : a );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "riotshield_fling_damage_shield", 0, a);
        }
        break;

        case "dvar_perk_bulletDamageSlide":
        for(a = 0; a <= 210; a += 10)
        {
            string = (a == 0 ? "Default" : a );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "perk_bulletDamage", 0, a);
        }
        break;
        
        case "dvar_player_backSpeedScale":
        for(a = 0; a <= 30; a += 5)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "player_backSpeedScale", 0, a);
        }
        break;
        
        case "dvar_player_clipSizeMultiplier":
        for(a = 1; a <= 11; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "player_clipSizeMultiplier", 0, a);
        }
        break;
        
        case "dvar_purchase_perks":
        AddOption(undefined, menuId, "Reset", ::do_perklimitslider, 0, 1);
        for(a = 5; a <= 20; a += 1)
        {
            AddOption(undefined, menuId, "Set to ^1" + a, ::do_perklimitslider, a);
        }
        break;
        
        case "dvar_perk_weapRateMultiplier":
        AddOption(undefined, menuId, ".01", ::do_dvar_slider, "perk_weapRateMultiplier", 0, .01);
        for(a = 1; a <= 30; a += 5)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "perk_weapRateMultiplier", 0, a);
        }
        break;
        
        case "dvar_perk_weapReloadMultiplier":
        AddOption(undefined, menuId, ".01", ::do_dvar_slider, "perk_weapReloadMultiplier", 0, .01);
        for(a = 0; a <= 30; a += 5)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "perk_weapReloadMultiplier", 0, a);
        }
        break;
        
        case "dvar_player_lastStandBleedoutTime":
        for(a = 50; a <= 600; a += 10)
        {
            string = (a == 50 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "player_lastStandBleedoutTime", 0, a);
        }
        break;
        
        case "dvar_timescale":
        for(a = 1; a <= 8; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "timescale", 0, a);
        }
        break;
        
        case "dvar_gun_y":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "cg_gun_y", 0, a);
        }
        break;
        
        case "dvar_gun_z":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "cg_gun_z", 0, a);
        }
        break;
        
        case "dvar_gun_x":
        for(a = 0; a <= 8; a += 1)
        {
            string = (a == 0 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "cg_gun_x", 0, a);
        }
        break;

        case "weapon_damage_custom_self":
        AddOption(undefined, menuId, "Default", ::ice_custom_damage, self, 0);
        for(a = 150; a <= 2400; a += 200)
        {
            AddOption("Set your weapon damage to value", menuId, "Set to " + a, ::ice_custom_damage, self, a);
        }
        break;

        case "weapon_damage_mult_global":
        AddOption(undefined, menuId, "Default", ::ice_custom_damage, self, 0, 1);
        for(a = 5; a <= 900; a += 5)
        {
            AddOption("Set weapon damage multiplier to value\nThis multiplier applies to all players", menuId, "Set to " + a, ::ice_custom_damage, self, a, 1);
        }
        break;
        
        case "dvar_speed":
        for(a = 1; a <= 8; a += 1)
        {
            string = (a == 1 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, 0, 1, a);
        }
        break;
        
        case "dvar_bg_gravity":
        for(a = 100; a <= 800; a += 100)
        {
            string = (a == 800 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "bg_gravity", 0, a);
        }
        break;

        case "cg_fov_default_thirdperson":
        for(a = 10; a <= 800; a += 10)
        {
            string = (a == 10 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "cg_fov_default_thirdperson", 0, a);
        }
        break;

        case "cg_thirdPersonRange":
        for(a = 120; a <= 800; a += 10)
        {
            string = (a == 120 ? "Default" : ("Set Dvar to " + a) );
            AddOption(undefined, menuId, string, ::do_dvar_slider, "cg_thirdPersonRange", 0, a);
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
            if(!player IsTestClient()) { AddOption(undefined, menu, "Bots Follow Player", ::ice_BotFollow_Player, player); }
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
            #ifdef ZM AddOption(undefined, menu, "Revive Player", serious::ZM_RevivePlayer, player); #endif
            AddOption(undefined, menu, "Spawn Player", serious::RespawnPlayer, player);
            AddOption(undefined, menu, "Kick Player", serious::KickWrapper, player GetEntityNumber());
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
                AddOption("\nSpawn selected FX on player", menu, MakeLocalizedString(v), ::ice_playfx, k, player);
            }   
            break;
            
            case "set_prestige_player":
            for (e = 0; e < 16; e++) {
                AddOption("Give player selected Prestige", menu,"Set Prestige ^1" + e, ::AdjustPrestige, player, e);
            }    
            break;
            
        case "basic":
        AddOption("Apply option to player", menu, "Godmode", serious::SimpleToggle, "Godmode", sys::EnableInvulnerability, sys::DisableInvulnerability, player);
        AddOption("Apply option to player", menu, "Spoof Godmode", ::uem_godmode, player);
        AddOption("Apply option to player", menu, "DMG Cancel Godmode", ::dmg_cancel_godmode, player);
        AddOption("Apply option to player", menu, "Demigod", ::toggle_demi_reduced, player);
        AddOption("Apply option to player", menu, "Toggle NoClip", ::ANoclipBind, player);
        AddOption("Apply option to player", menu, "Give Ammo", ::RefilAmmo, player);
        AddOption("Apply option to player", menu, "Toggle Free Shopping", ::FreeShopping, player);
        AddOption("Apply option to player", menu, "Toggle Ammo Loop", ::RefilAmmoToggle, player);
        AddOption("Apply option to player", menu, "Toggle Invisible", ::toggle_invis, player);
        AddOption("Apply option to player", menu, "Toggle No Target", ::ice_player_ignore, player);
        AddOption("Apply option to player", menu, "Toggle Kill Aura", ::zmb_killaura, player);
        AddOption("Apply option to player", menu, "Lose No GobbleGums", ::LoseNoGums, player);
        AddOption("Apply option to player", menu, "Infinite Ammo", serious::SimpleToggle, "Infinite Ammo", serious::InfiniteAmmo, undefined, player);
        AddOption("Apply option to player", menu, "Infinite Sprint", ::UnlimitedSprint, player);
        AddOption("Apply option to player", menu, "Super Speed", serious::SimpleToggle, "Super Speed", serious::SpeedToggle, serious::SpeedToggle, player);
        break;

        case "player_advanced":
        AddOption("Spawns zombie that protects/follows the player\nWill respawn if it dies", menu, "Toggle Zombie BodyGuard", ::toggle_body_guard, player);
        AddOption("Apply option to player", menu, "Toggle Far Revive", ::FarRevive, player);
        AddOption("Apply option to player", menu, "Toggle Grenade Magnet", ::uem_ammo_yeet, player);
        AddOption("Apply option to player", menu, "Toggle UEM Ammo Magnet", ::uem_ammo_yeet, player);
        AddOption("Apply option to player", menu, "Toggle Powerup Magnet", ::powerup_magnet, player);
        AddOption("Apply option to player", menu, "Toggle Destract Nades", ::super_nades, player);
        AddOption("Apply option to player", menu, "Toggle Snail Aura", ::ice_snail_zombies, player);
        break;
        
        case "player_weapons":
            AddSubmenu(menu, mToClient("give_custom_standard_other", client), "[ ^5Non-Updgraded^7 ]", player);
            AddSubmenu(menu, mToClient("give_custom_upgraded_other", client), "[ ^5Upgraded^7 ]", player);
            AddSubmenu(menu, mToClient("weapon_damage_custom_player", client), "[ ^5Set Weapon Damage^7 ]", player);
            AddSubmenu(menu, mToClient("player_hmColor", client), "[ ^5Set HitMarker Color^7 ]", player);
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

            AddOption(undefined, menu, name, serious::award_weapon_other, weapon, player);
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

            AddOption(undefined, menu, name, serious::award_weapon_other, weapon, player);
        }
        break;
        
        case "give_gobble":
            foreach(bgb in getArrayKeys(level.bgb))
            {
                #ifdef ZM AddOption("give player selected bgb", menu, MakeLocalizedString(bgb), serious::award_bgb_other, bgb, player); #endif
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
        AddOption("Crazy Visuals on player's screen", menu, "Toggle LSD Mode", ::ToggleLSDVision, player);
        AddOption("Blind Player's Screen", menu, "Toggle Black Screen", ::do_blackscreen, player, 1);
        //AddOption(undefined, menu, "Toggle Blur Screen", ::ContentBlur, player);
        AddOption("Zombies only target this player", menu, "Toggle Zombie Target", ::set_p_target, player);
        AddOption(undefined, menu, "Spawn a Zombie", serious::SpawnZombieArray, player, 1);
        AddOption(undefined, menu, "Spawn 20 Zombies", serious::SpawnZombieArray, player, 20);
        #endif
        AddOption("Player is unable to use their weapons", menu, "Toggle Disable Weapon", ::ice_player_disable_weapon, player);
        AddOption("Take ammo for player's current weapon", menu, "Take Ammo", ::PlayerTakeAmmo, player);
        AddOption("Take player's current weapon", menu, "Take Weapon", ::Player_takeweapon, player);
        AddOption("Reset player's prestige and level", menu, "Derank Player", ::DerankPlayer, player);
        #ifdef ZM AddOption(undefined, menu, "Down Player", serious::DownPlayer, player); #endif
        AddOption(undefined, menu, "Kill Player", serious::KillPlayer, player);
        AddOption(undefined, menu, "Kill Loop", serious::SimpleToggle, "Kill Loop", serious::KillLoop, undefined, player);
        AddOption(undefined, menu, "Trip Balls", serious::SimpleToggle, "Trip Balls", serious::TripBalls, undefined, player);
        AddOption(undefined, menu, "RubberBand", ::ice_rubberband, player);
        AddOption(undefined, menu, "Puppet Mode", serious::SimpleToggle, "Puppet Mode", serious::Puppet, undefined, player, self);
        AddOption(undefined, menu, "Lag Switch", serious::SimpleToggle, "Lag Switch", serious::LagSwitch, undefined, player);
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
            AddOption(undefined, menu, "+500 Points", serious::cli_AdjustPoints, player, 500);
            AddOption(undefined, menu, "+2000 Points", serious::cli_AdjustPoints, player, 2000);
            AddOption(undefined, menu, "+Max Points", serious::cli_AdjustPoints, player, 10000000);
            AddOption(undefined, menu, "-Max Points", serious::cli_AdjustPoints, player, -10000000);
            AddOption(undefined, menu, "-2000 Points", serious::cli_AdjustPoints, player, -2000);
            AddOption(undefined, menu, "-500 Points", serious::cli_AdjustPoints, player, -500);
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
                AddOption("Give player menu access", menu, "Status: " + level.status_strings[i], serious::SetAccess, i, player);
            break;
        case "stats":
            AddSubmenu(menu, mToClient("set_prestige_player", client), "[^5 Set Prestige ]", player);
            AddOption(undefined, menu, "Max Rank", serious::SetMaxRank, player);
            AddOption(undefined, menu, "Unlock All", serious::UnlockAll, player);
            AddOption(undefined, menu, "All Achievements", serious::GiveAllAchievements, player);
            AddSubmenu(menu, mToClient("clancolor", client), "[ ^5ClanTag Color^7 ]", player);
            AddSubmenu(menu, mToClient("clantext", client), "[ ^5ClanTag Text^7 ]", player);
            AddOption(undefined, menu, "Reset Clan Tag", serious::ClanTagMod, player, "{IL}");
            if(isdefined(GetModeCurrency()))
            {
                AddOption(undefined, menu, "Award 200 " + GetModeCurrency(), serious::AdjustCurrency, player, 200);
                AddOption(undefined, menu, "Give " + GetModeCurrency() + " Loop", serious::AdjustCurrency, player, -1);
            }
            if(SessionModeIsMultiplayerGame())
            {
                AddOption(undefined, menu, "Reset Pending Keys", serious::ResetPendingKeys, player);
            }
            break;
            
        case "clancolor":
            AddOption(undefined, menu, "Red Clan Tag", serious::ClanTagMod, player, "^1");
            AddOption(undefined, menu, "Green Clan Tag", serious::ClanTagMod, player, "^2");
            AddOption(undefined, menu, "Yellow Clan Tag", serious::ClanTagMod, player, "^3");
            AddOption(undefined, menu, "Blue Clan Tag", serious::ClanTagMod, player, "^4");
            AddOption(undefined, menu, "Cyan Clan Tag", serious::ClanTagMod, player, "^5");
            AddOption(undefined, menu, "Pink Clan Tag", serious::ClanTagMod, player, "^6");
        break;
        
        case "clantext":
            AddOption(undefined, menu, "Box Clan Tag", serious::ClanTagMod, player, "^B^");
            AddOption(undefined, menu, "Fucked Box Tag", serious::ClanTagMod, player, "^I\x7F\x7F");
            AddOption(undefined, menu, "3arc", serious::ClanTagMod, player, "3arc");
            AddOption(undefined, menu, "JTAG", serious::ClanTagMod, player, "JTAG");
            AddOption(undefined, menu, "RGH", serious::ClanTagMod, player, "RGH");
            AddOption(undefined, menu, "Fuck", serious::ClanTagMod, player, "FUCK");
            AddOption(undefined, menu, "Shit", serious::ClanTagMod, player, "SHIT");
            AddOption(undefined, menu, "hack", serious::ClanTagMod, player, "HACK");
            AddOption(undefined, menu, "slut", serious::ClanTagMod, player, "SLUT");
            AddOption(undefined, menu, "1337", serious::ClanTagMod, player, "1337");
            AddOption(undefined, menu, "FaZe", serious::ClanTagMod, player, "FaZe");
            AddOption(undefined, menu, "'_'", serious::ClanTagMod, player, "'_'");
            AddOption(undefined, menu, "cunt", serious::ClanTagMod, player, "CUNT");
            AddOption(undefined, menu, "sex", serious::ClanTagMod, player, "SEX");
            AddOption(undefined, menu, "^5IL", serious::ClanTagMod, player, "^5IL");
            AddOption(undefined, menu, "^5YT", serious::ClanTagMod, player, "^5YT");
            break;
    }
}