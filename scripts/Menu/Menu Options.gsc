PopulateMenuOptions( menu ) {
    if(!isdefined(self.submenu) || self.submenu == "none")
       return;
        
    menuId = self GetMenu().i;

    switch(menuId) {
        
        case "menu_options":
        AddSubmenu(menuId, "menu_cosmetics", "[ ^5Cosmetic / Appearance^7 ]");
        AddSubmenu(menuId, "menu_when_open", "[ ^5Menu Features^7 ]");
        AddSubmenu(menuId, "menu_protections_while_open", "[ ^5While-Open Protections^7 ]");
        AddSubmenu(menuId, "edit_keybinds", "[ ^5Edit Quick Binds^7 ]");
        AddSubmenu(menuId, "edit_keybinds_fastmenu", "[ ^5Edit FastMenu Binds^7 ]");
        AddSubmenu(menuId, "menu_select_sounds", "[ ^5Set Selection Sound^7 ]");
        AddSubmenu(menuId, "menu_open_sounds", "[ ^5Set Open Sound^7 ]");
        AddSubmenu(menuId, "menu_close_sounds", "[ ^5Set Close Sound^7 ]");
        AddSubmenu(menuId, "draw_crosshair", "[ ^5Custom Crosshair^7 ]");
        AddSubmenu(menuId, "event_notifs", "[ ^5Event Notifications^7 ]");
        AddSubmenu(menuId, "mini_games", "[ ^5Mini Games^7 ]");
        //AddSubmenu(menuId, "save_menu_config", "[ ^5Save Menu States^7 ]");
        AddOption("No clue", menuId, "Toggle DoF Info", ::DoFInfo);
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

        case "event_notifs":
        AddOption("Notifications for player actions such as\nSpending points, Drinking Perks, Using GobbleGums, And more", menuId, "Toggle Event Notifications", ::ToggleHostNotivs);
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle BeastMode Events", ::ice_notification_type_toggles, "Beast Mode");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Weapon Buy Events", ::ice_notification_type_toggles, "Weapon Buy");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Weapon Pack Events", ::ice_notification_type_toggles, "Weapon Pack");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle PowerUp Grab Events", ::ice_notification_type_toggles, "PowerUp");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Perk Drink Events", ::ice_notification_type_toggles, "Perk");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Gobble Gum Events", ::ice_notification_type_toggles, "Gobble Gum");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Player Down Events", ::ice_notification_type_toggles, "Down");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Player Spectating Events", ::ice_notification_type_toggles, "Spectating");
        AddOption("Toggles the selected notification type \nAll are on by default", menuId, "Toggle Power On Events", ::ice_notification_type_toggles, "Power");
        break;

        case "edit_keybinds_fastmenu":
        for( i = 0; i <= level.ice_binds_array.size; i++ ) {
        AddOption("Set second bind for Fast Menu", menuId, MakeLocalizedString(level.ice_bind_string[i]), ::ChangeFastBind, level.ice_binds_array[i]);
        }
        break;

        case "menu_open_sounds":
        foreach( sound in level.ice_menusounds ) {
        AddOption("Set sound that plays when opening menu", menuId, CleanString(sound), ::ChangeOpenSound, sound);
        }
        break;

        case "menu_close_sounds":
        foreach( sound in level.ice_menusounds ) {
        AddOption("Set sound that plays when closing menu", menuId, CleanString(sound), ::ChangeCLoseSound, sound);
        }
        break;

        case "menu_select_sounds":
        foreach( sound in level.ice_menusounds ) {
        AddOption("Set sound that plays when selecting an option", menuId, CleanString(sound), ::ChangeSelectSound, sound);
        }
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
        AddOption("Toggle Menu title changing colors", menuId, "Rainbow Title", ::ice_dorainbow_title);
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

        case "menu_icon_shader_edit":
        AddSubmenu(menuId, "menu_shader_ranks", "[ ^5Rank Shaders^7 ]");
        AddSubmenu(menuId, "menu_shader_sights", "[ ^5Sight Shaders^7 ]");
        AddSubmenu(menuId, "menu_shader_icons", "[ ^5Icon Shaders^7 ]");
        AddSubmenu(menuId, "menu_shader_huds", "[ ^5Huds Shaders^7 ]");
        AddSubmenu(menuId, "menu_shader_various", "[ ^5Various Shaders^7 ]");
        break;

        case "menu_shader_various":
        foreach( s in level.shader_Various ) {
            AddOption("Changes Menu Title Icons to Selected Value", menuId, CleanString(s), ::ice_change_menu_shaders, s);
        }
        break;

        case "menu_shader_huds":
        foreach( s in level.shader_Huds ) {
            AddOption("Changes Menu Title Icons to Selected Value", menuId, CleanString(s), ::ice_change_menu_shaders, s);
        }
        break;

        case "menu_shader_icons":
        foreach( s in level.shader_Icons ) {
            AddOption("Changes Menu Title Icons to Selected Value", menuId, CleanString(s), ::ice_change_menu_shaders, s);
        }
        break;

        case "menu_shader_sights":
        foreach( s in level.shader_Sights ) {
            AddOption("Changes Menu Title Icons to Selected Value", menuId, CleanString(s), ::ice_change_menu_shaders, s);
        }
        break;

        case "menu_shader_ranks":
        foreach( s in level.shader_Ranks ) {
            AddOption("Changes Menu Title Icons to Selected Value", menuId, CleanString(s), ::ice_change_menu_shaders, s);
        }
        break;

        case "menu_when_open":
        AddOption("Auto Enable/Disable FreezeControls\nwhile the menu is open. On by default", menuId, "Freeze Controls when-open Toggle", ::Menu_Freeze_Controls);
        AddOption("Menu will fully close without Mini UI", menuId, "Toggle Minimize Menu", ::Toggle_Minimization);
        AddOption("On by default\nToggles this tooltip that you're reading right now", menuId, "Menu Instructions/Tips Toggle", ::Menu_Instructions);
        AddOption("On by default\nToggle the in-game UI disappearing when menu is open", menuId, "UI Hide when-open Toggle", ::Menu_Hide_UI);
        AddOption("Press Shift to Force Close the menu", menuId, "Toggle Shift to Close", ::ToggleShiftClose, self);
        AddOption("Toggle ability to activate quick-binds.\nYou can edit these quick binds", menuId, "Toggle Quick Binds", ::toggle_bind_listener);
        AddOption("Toggle ability to activate the mini fast menu", menuId, "Toggle Fast Menu", ::Toggle_FastMenu_Enabled);
        AddOption("On by default.\nChanges Menu Select Messages back to regular iPrint messages", menuId, "Toggle LUI Alerts", ::do_lui_toggle);
        AddOption("For weirdos that scroll the wrong way", menuId, "Toggle Invert Scrolling", ::SetMenuInverted, self);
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

        case "menu_pos":
        AddOption("Change Position of Mod Menu", menuId, "Reset Position", ::MoveMenuOffset, 0);
        AddOption("Change Position of Mod Menu", menuId, "Move Left", ::MoveMenuOffset, 1);
        AddOption("Change Position of Mod Menu", menuId, "Move Right", ::MoveMenuOffset, 2);
        AddOption("Change Position of Mod Menu", menuId, "Move Up", ::MoveMenuOffset, 3);
        AddOption("Change Position of Mod Menu", menuId, "Move Down", ::MoveMenuOffset, 4);
        break;
    }
}