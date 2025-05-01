ActivateEventListener() {
    //iPrintLnBold("listeners active");
    foreach( player in level.players ) {
        thread ice_ConsumeEventListener(player);
        thread ice_DownPlayerListener(player);
        thread ice_PurchaseListener(player);
        if( level.script == "zm_zod" ) thread ice_beast_listener(player);
    }
    if( level.script == "zm_theater" ) thread ice_power_listener();
}

ice_bo4_maxammo(  ) {

    if( !isDefined( level.ice_bo4_maxammo ) ) {
        level.ice_bo4_maxammo = true;
        S("BO4 Style MaxAmmo ^2Enabled");

        while( isDefined(level.ice_bo4_maxammo) ) {
            level waittill("zmb_max_ammo_level");
            if(!isDefined(level.ice_bo4_maxammo)) return;
            SD("bo4 max triggered");
            foreach( p in level.players ) { // same code for unlimited ammo 
                w = p GetCurrentWeapon();
                offhand = p GetCurrentOffhand();
                if(offhand != level.weaponNone) p givemaxammo(offhand);
                p SetWeaponAmmoClip(w, 9999);
                p givemaxammo(w);
                //p setWeaponAmmoClip( p.current_lethal_grenade, 99 );
                //p setWeaponAmmoClip( p.current_tactical_grenade, 99 );
            }
            wait 0.1;
        }
    } else {
        level.ice_bo4_maxammo = undefined;
        S("BO4 Style MaxAmmo ^1Disabled");
    }
}

weapon_bought_listener(  ) { // self will belong to the server in this case - players need to be defined
    level endon("game_ended");

    //self thread [[level.zombie_weapons_callbacks[weapon]]]();
    while( true ) {
        wait 0.025;
        level waittill("weapon_bought", player);

        if( !isDefined(player) ) continue;

        if( isDefined( player.ice_favorite_camo ) ) { // favorite camo logic
            if( !player IsHost() ) continue;
            wait 0.4;
            if( isDefined(player.beastmode) && player.beastmode == 1 ) continue;
            player thread GiveCamo(int(player.ice_favorite_camo_index));
        }

        if( isDefined(level.ice_host_notivs) &&  DvarData( "ice_weapon_buy_event", "int" ) == 1 ) { // weapon bought notifications
            wait 0.6;
            if( player ishost() ) continue;
            weap = player GetCurrentWeapon();
            foreach( p in level.players ) {
                if(p IsHost() ) {p thread HostHintText( player.name + " aquired " + MakeLocalizedString(weap.displayname) );}
            }
        }
        wait 0.5;
    }
}

ice_power_listener(player = self) {
    var_174ba740 = getent("use_elec_switch", "targetname");
    var_174ba740 waittill("trigger", user);
    if( DvarData( "ice_poweron_event", "int" ) == 1 ) HostHintText(user.name + " Turned on Power");
}

ice_ConsumeEventListener( player ) {
    level endon("stop_all_event_listeners");
    player endon("disconnect");
    while( isDefined(level.ice_host_notivs) ) {
        if( !isDefined(level.ice_host_notivs) ) return;
        if( !isDefined(player) ) return;
        if( player IsHost() ) return;
        while( player.is_drinking != 1 ) wait 0.2;
        if( player.is_drinking == 1 ) {
            bgb = MakeLocalizedString( GobblegumName(player.bgb) );
            wait 0.9;
            w = player getCurrentWeapon();
            w_name = MakeLocalizedString(w.name);
            if( w_name != "minigun" ) {
                if( w == GetWeapon("zombie_bgb_grab") ) {
                    wait 2.5;
                    if( DvarData( "ice_gobblegum_event", "int" ) == 1 ) HostHintText( player.name + " aquired " + MakeLocalizedString(GobblegumName(player.bgb))); 
                }
                if( w == GetWeapon("zombie_bgb_use") ) { 
                    if( DvarData( "ice_gobblegum_event", "int" ) == 1 ) HostHintText( player.name + " used their " + bgb ); 
                }
                if( DvarData( "ice_perk_event", "int" ) == 1 ) {
                    //I'd pay money to see a paster copy all this and wonder why it won't work for them
                    if( w == GetWeapon("zombie_perk_bottle_jugg") ) { HostHintText( player.name + " aquired Juggernog" ); }
                    if( w == GetWeapon("zombie_perk_bottle_marathon") ) { HostHintText( player.name + " aquired Staminup" ); }
                    if( w == GetWeapon("zombie_perk_bottle_doubletap") ) { HostHintText( player.name + " aquired DoubleTap" ); }
                    if( w == GetWeapon("zombie_perk_bottle_deadshot") ) { HostHintText( player.name + " aquired Deadshot" ); }
                    if( w == GetWeapon("zombie_perk_bottle_sleight") ) { HostHintText( player.name + " aquired SpeedCola" ); }
                    if( w == GetWeapon("zombie_perk_bottle_widows_wine") ) { HostHintText( player.name + " aquired Widows Wine" ); }
                    if( w == GetWeapon("zombie_perk_bottle_revive") ) { HostHintText( player.name + " aquired QuickRevive" ); }
                    if( w == GetWeapon("zombie_perk_bottle_cherry") ) { HostHintText( player.name + " aquired Electic Cherry" ); }
                    if( w == GetWeapon("zombie_perk_bottle_additionalprimaryweapon") ) { HostHintText( player.name + " aquired Mule Kick" ); }
                    while( player.is_drinking == 1 ) wait 0.1;
                }
            }
        }
        wait 0.1;
    }
}

ice_PurchaseListener ( player ) {
    level endon("stop_all_event_listeners");
    player endon("disconnect");
    while( isDefined(level.ice_host_notivs) ) {
        if( !isDefined(level.ice_host_notivs) ) return;
        if( !isDefined(player) ) return;
        
        if( !isDefined( player.ice_oldscore ) ) {
            player.ice_oldscore = player.score;
        }
        if( player.score > player.ice_oldscore ) player.ice_oldscore = player.score;
        if( player.score < player.ice_oldscore ) {
            cost = ( player.ice_oldscore - player.score );
            if( DvarData( "ice_weapon_pack_event", "int" ) == 1 ) { if( ( cost == int(5000) ) || ( cost == int(2500) ) ) thread HostHintText( player.name + " packed their weapon" ); }
            if( DvarData( "ice_weapon_buy_event", "int" ) == 1 ) { if( ( cost == int(10) ) || ( cost == int(950) ) ) thread ice_box_buy_listener( player ); }
            player.ice_oldscore = player.score;
        }

        wait 0.5;
    }
}

ice_box_buy_listener( player ) {
    if( isDefined(player.ice_waiting_for_box_weapon) ) return;
    player endon("disconnect");
    player.ice_waiting_for_box_weapon = true;
    player waittill("weapon_give", weapon);
    player.ice_waiting_for_box_weapon = undefined;
    if( isDefined( player.ice_favorite_camo ) ) {
        if( isDefined(player.beastmode) && player.beastmode == 1 ) return;
        wait 0.5;
        player thread GiveCamo(int(player.ice_favorite_camo_index));
        return;
    }
    if( DvarData( "ice_weapon_buy_event", "int" ) == 1 ) HostHintText( player.name + " aquired " + MakeLocalizedString(weapon.displayname) );
}

ice_beast_listener(player) {
    level endon("stop_all_event_listeners");
    player endon("disconnect");

    while( isDefined(level.ice_host_notivs) ) {
        if( !isDefined(level.ice_host_notivs) ) return;
        if( !isDefined(player) ) return;
        if( player IsHost() ) return;
        if( player.beastmode == 1 && DvarData( "ice_beastmode_event", "int" ) == 1 ) {
            thread HostHintText( player.name + " Entered Beast Form" );
            while ( player.beastmode == 1 ) wait 1;
            thread HostHintText( player.name + " Left Beast Form" );
        }
        wait 0.1;
    }
}

ice_DownPlayerListener( player ) {
    level endon("stop_all_event_listeners");
    player endon("disconnect");
    while( isDefined(level.ice_host_notivs) ) {
        if( !isDefined(level.ice_host_notivs) ) return;
        if( !isDefined(player) ) return;
        if( player IsHost() ) return;
        if( player laststand::player_is_in_laststand() ) {
            if( DvarData( "ice_down_event", "int" ) == 1 ) HostHintText( player.name + " needs reviving" );
            while( player laststand::player_is_in_laststand() ) wait 0.5;
        }
        if( player.sessionstate == "spectator" ) {
            if( DvarData( "ice_spectating_event", "int" ) == 1 ) HostHintText( player.name + " is now spectating" );    
            while( player.sessionstate == "spectator" ) wait 0.5;
        }
        wait 0.1;
    }
}

toggle_bind_listener(  ) { // toggle quick binds
    if( !isDefined( self.ice_binds_enabled ) ) {
        self.ice_binds_enabled = true;
        thread ice_godbind_listener();
        ice_CrossGameCache("Menu Quick Binds", "ice_menu_binds_on_by_default", 3);
        ice_CrossGameCache("Menu Quick Binds", "ice_menu_binds", 1);
    } else {
        self.ice_binds_enabled = undefined;
        thread quickbind_instructions_draw(false);
        //self notify("stop_ice_godbinds");
        ice_CrossGameCache("Menu Quick Binds", "ice_menu_binds_on_by_default", 3);
        ice_CrossGameCache("Menu Quick Binds", "ice_menu_binds", 0);
    }
}

debug_keybind_current() { //shows what buttons it thinks it's currently set to 
    iPrintLnBold("bind3 " + self.ice_keybind3);
    iPrintLnBold("bind2 " + self.ice_keybind2);
    iPrintLnBold( "sbind3 " + get_dvar_val("ice_keybind3", "string") );
    iPrintLnBold( "sbind2 " + get_dvar_val("ice_keybind2", "string") );
}

init_saved_keybinds() { // replace defauts with any existing cached binds from previous game
    i = GetDvarString("ice_keybind3", "undefined");
    if( isDefined(i) && i != "undefined" ) {
        self.ice_keybind3 = get_dvar_val("ice_keybind3", "string");
    } else {
        self.ice_keybind3 = "godmode";
    }
    i = GetDvarString("ice_keybind2", "undefined");
    if( isDefined(i) && i != "undefined" ) {
        self.ice_keybind2 = get_dvar_val("ice_keybind2", "string");
    } else {
        self.ice_keybind2 = "boxrespin";
    }
}

ice_keybind_changer( bind, m ) { 
    
    S("Keybind ^1" + bind + " ^7Changed to " + m);
    if( bind == "3" ) {
        self.ice_keybind3 = undefined;
        self.ice_keybind3 = m;
        SetDvar("ice_keybind3", m);
    }
    if( bind == "2" ) {
        self.ice_keybind2 = undefined;
        self.ice_keybind2 = m;
        SetDvar("ice_keybind2", m);
    }

    elm = self.quickbindtext;
    elm SetText("^5QuickBinds ^7: ^5Press ^1[{+actionslot 4}] ^5for " + MakeLocalizedString(self.ice_keybind3) + " ^7/ ^1[{+actionslot 2}] ^5for " + MakeLocalizedString(self.ice_keybind2));
}

ice_keybind_selector( bind ) {
    if( bind == "2" ) i = self.ice_keybind2;
    if( bind == "3" ) i = self.ice_keybind3;
    if( i == "nuke" ) { self zm_powerups::specific_powerup_drop("nuke", self.origin); }
    if( i == "minigun" ) { self zm_powerups::specific_powerup_drop("minigun", self.origin); }
    if( i == "godmode" ) { godmode_toggle(); }
    if( i == "notarget" ) { NoTarget(); }
    if( i == "killaura" ) { thread zmb_killaura(self); }
    if( i == "points" ) { thread AdjustPoints(1000); }
    if( i == "phoenix" ) { thread PO_Trigger(7); }
    if( i == "noclip" ) { thread toggle_noclip(); }
    if( i == "refillammo" ) { thread RefilAmmo(self); }
    if( i == "boxrespin" ) { thread ice_magicbox_respin( ); }
    if( i == "refillammoall" ) { 
        S("All Players Max Ammo");
        foreach( player in level.players ) {
            player setweaponammostock( player getcurrentweapon(), 9999);
            player SetWeaponAmmoClip( player getcurrentweapon(), 9999);
            player GiveMaxAmmo( player getcurrentweapon() );
            wait 0.025;
        }
    }
}

ice_godbind_listener( player = self ) { // listens for when the binds are pushed, and executes the logic for the current set bind
    thread quickbind_instructions_draw();

    //player endon("stop_ice_godbinds");
    while( isDefined( self.ice_binds_enabled ) ) {
        if( !isDefined( self.ice_binds_enabled ) ) return;
        while( !IsButtonPressed( SL_BUTTONS_AS_4 ) && !IsButtonPressed( SL_BUTTONS_AS_2 ) ){
            if( !isDefined(self.ice_binds_enabled) ) return;
            wait 0.1;
        } 
        if( !isDefined( self.ice_binds_enabled ) ) return;
        if( IsButtonPressed( SL_BUTTONS_AS_4 ) ) { ice_keybind_selector( "3" ); }
        if( IsButtonPressed( SL_BUTTONS_AS_2 ) ) { ice_keybind_selector( "2" ); }
        wait 2;
    }
}

ice_notification_type_toggles( type ) { 
    switch (type) {
        case "Beast Mode":
            if( DvarData( "ice_beastmode_event", "int" ) != 1 ) {
                SetDvar("ice_beastmode_event", 1);
                S("Player Beast Event Notifications ^2ON");
            } else {
                SetDvar("ice_beastmode_event", 0);
                S("Player Beast Event Notifications ^1OFF");
            }
        break;

        case "Weapon Buy":
            if( DvarData( "ice_weapon_buy_event", "int" ) != 1 ) {
                SetDvar("ice_weapon_buy_event", 1);
                S("Player Weapon Buy Notifications ^2ON");
            } else {
                SetDvar("ice_weapon_buy_event", 0);
                S("Player Weapon Buy Notifications ^1OFF");
            }
        break;

        case "Weapon Pack":
            if( DvarData( "ice_weapon_pack_event", "int" ) != 1 ) {
                SetDvar("ice_weapon_pack_event", 1);
                S("Player Weapon Pack Notifications ^2ON");
            } else {
                SetDvar("ice_weapon_pack_event", 0);
                S("Player Weapon Pack Notifications ^1OFF");
            }
        break;

        case "Gobble Gum":
            if( DvarData( "ice_gobblegum_event", "int" ) != 1 ) {
                SetDvar("ice_gobblegum_event", 1);
                S("Player Gobble Gum Notifications ^2ON");
            } else {
                SetDvar("ice_gobblegum_event", 0);
                S("Player Gobble Gum Notifications ^1OFF");
            }
        break;

        case "Down":
            if( DvarData( "ice_down_event", "int" ) != 1 ) {
                SetDvar("ice_down_event", 1);
                S("Player Down Notifications ^2ON");
            } else {
                SetDvar("ice_down_event", 0);
                S("Player Down Notifications ^1OFF");
            }
        break;

        case "Spectating":
            if( DvarData( "ice_spectating_event", "int" ) != 1 ) {
                SetDvar("ice_spectating_event", 1);
                S("Player Spectating Notifications ^2ON");
            } else {
                SetDvar("ice_spectating_event", 0);
                S("Player Spectating Notifications ^1OFF");
            }
        break;

        case "Power":
            if( DvarData( "ice_poweron_event", "int" ) != 1 ) {
                SetDvar("ice_poweron_event", 1);
                S("Power On Notifications ^2ON");
            } else {
                SetDvar("ice_poweron_event", 0);
                S("Power On Notifications ^1OFF");
            }
        break;

        case "PowerUp":
            if( DvarData( "ice_powerup_event", "int" ) != 1 ) {
                SetDvar("ice_powerup_event", 1);
                S("Power Up Notifications ^2ON");
            } else {
                SetDvar("ice_powerup_event", 0);
                S("Power Up Notifications ^1OFF");
            }
        break;

        case "Perk":
            if( DvarData( "ice_perk_event", "int" ) != 1 ) {
                SetDvar("ice_perk_event", 1);
                S("Perk Notifications ^2ON");
            } else {
                SetDvar("ice_perk_event", 0);
                S("Perk Notifications ^1OFF");
            }
        break;
    } 
}