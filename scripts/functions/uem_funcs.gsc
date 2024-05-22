ice_uem_xp_monitor( player = self ) {
    if( !isDefined( player.var_b74a3cd1["xp"] ) ) {
        S("UEM is not loaded");
        return;
    }
    if( !isDefined( player.ice_uem_xp_monitor ) ) { 
        player.ice_uem_xp_monitor = true; 
        S("UEM XP Monitor ^2Enabled");
    } else {
        player.ice_uem_xp_monitor = undefined;
        S("UEM XP Monitor ^1Disabled");
        return;
    }
    if( !isDefined( player.ice_uem_var["old_xp"] ) ) {
        player.ice_uem_var["old_xp"] = player.var_b74a3cd1["xp"];
    }
    while( isDefined( player.ice_uem_xp_monitor ) ) {
        if( !isDefined( player.ice_uem_xp_monitor ) ) return;
        while( player.ice_uem_var["old_xp"] == player.var_b74a3cd1["xp"] ) wait 0.1;
        given_xp = ( player.var_b74a3cd1["xp"] - player.ice_uem_var["old_xp"] );
        player iPrintLnBold( "XP : ^1" + given_xp );
        player.ice_uem_var["old_xp"] = player.var_b74a3cd1["xp"];
        wait 0.01;
    }
}

toggle_uem_xp_overide() {
    if( !isDefined( level.ice_uem_xp_overide ) ) {
        if( !icedev() ) return S("Developer Only");
        S("UEM XP Re-Enabled");
        level.ice_uem_xp_overide = true;
        foreach( p in level.players ) {
            if( !isDefined( p.uem_xp_overide ) ) {
                p thread ice_uem_xp_overide_logic(p);
            }
        }
    } else {
        level.ice_uem_xp_overide = undefined;
        S("UEM XP Protection ^1Disabled");
    }
}

ice_uem_xp_overide_logic( player ) {
    player endon("disconnect");
    player.uem_xp_overide = true;
    while( true ) {
        if( !isDefined( level.ice_uem_xp_overide ) ) {
            player.uem_xp_overide = undefined;
            return;
        }
        player.var_ed43a11c = 0;
        //player.var_ed43a11c = undefined; // undo cheating bools set to true
        player.var_230ba247 = undefined;
        level.var_411289a8 = 0;
        player.pers["cheated_runs"] = 0;
	    player.var_3d9c073["vip4"] = 1; //cause why not
        player.var_b74a3cd1["xp_multiplier"] = int(5 * ( 100 + get_roundnumber() ) );
        wait 0.025;
    }
}

ice_test_uem_xpprint(  ) {
    i = self.var_b74a3cd1["xp"];
    self iPrintLnBold(i);
}

ice_test_uem_brprint( player = self ) {
    i = player.var_b74a3cd1["brutal_rank"];
    iPrintLnBold(i);
}

ice_uem_enable_xp(  ) {
    self iPrintLnBold("XP Test Enabled");
    foreach( player in level.players ) {
        player.var_230ba247 = 0;
        player.var_ed43a11c = 0;
        player.pers["cheated_runs"] = 0;
    }
}

ice_uem_brutal_lvlup( player = self ) { //ik I don't need all of these, just didn't know what would work
    bxp = player.var_b74a3cd1["brutal_xp"];
    rank = player.var_b74a3cd1["brutal_rank"];
    dif = player.var_fa202141["player_playerdifficulty"];

    i = bxp * 2;
    player.var_b74a3cd1["brutal_xp"] = int(i);
    iPrintLnBold("^1"+ i + "^7 Brutal XP added to " + player.name);
}

ice_uem_xp_disable( player = self ) {
    xp_disabled = 1;
    if( icedev(player) ) xp_disabled = 0;
    if(player getxuid() == "110000117191c71") xp_disabled = 0;
    if(  xp_disabled == 1 ) SetDvar("sv_cheats", 1);
}

ice_uem_xpfreeze_print_toggle( player = self ) {
    if( !isDefined( player.ice_print_uem_xpdisable ) ) {
        player.ice_print_uem_xpdisable = true;
        S("UEM XP Pause Detection ^2Enabled");
    } else {
        player.ice_print_uem_xpdisable = undefined;
        S("UEM XP Pause Detection ^1Disabled");
    }
}

ice_detect_uem_xpfreeze( player = self ) {
    if( ( isDefined( player.ice_uemcheck_var92ks0d9 ) ) && ( player.ice_uemcheck_var92ks0d9 == 1 ) ) return;
    if( !isDefined( player.var_b74a3cd1["xp"] ) ) return;
    if( !isDefined( player.ice_uem_var["old_xp"] ) ) {
        player.ice_uem_var["old_xp"] = player.var_b74a3cd1["xp"];
        return;
    }
    player.ice_uemcheck_var92ks0d9 = 1;
    wait 1;
    if(player.ice_uem_var["old_xp"] == player.var_b74a3cd1["xp"]) {
        player iPrintLnBold( "^1! ^7UEM XP Disable ^1Detected" );
    }
    player.ice_uem_var["old_xp"] = player.var_b74a3cd1["xp"];
    wait 0.05;
    player.ice_uemcheck_var92ks0d9 = 0;
}

ice_custom_uem_xp_mult( player = self, mode = 0, val ) {
    if( mode == 0 ) { // set xp mult
        S("UEM XP Mult set to ^2" + val);
        level.ice_uem_xp_mult = val;
    }
    if ( mode == 1 ) { //do xp mult logic
        if( !isDefined( level.ice_uem_xp_mult ) || ( level.ice_uem_xp_mult == 0 ) ){ 
            return;
        }

        while( val == player.var_b74a3cd1["xp"] ) wait 0.025;
        m = int(level.ice_uem_xp_mult);
        i = int(val);
        xp = player.var_b74a3cd1["xp"];
        
        xp_gained = xp - i;
        multiplied_gained = xp_gained * m;
        new_xp = xp + multiplied_gained;
        player iPrintLnBold(multiplied_gained);
        if( multiplied_gained > 999999 ) { //do fuck all
        } else {
            player.var_b74a3cd1["xp"] = new_xp;
        }
    }
}

uem_do_exfil(  ) {
    SR("Triggering UEM Exfil");
    level.var_6e1a05ca = level.round_number;
    self notify("hash_ba61275c");
    level thread lui::screen_flash(0.7, 2, 0.7, 1, "white");
    wait 0.5;
    level flag::set("exfil_activated");
    foreach( player in level.players ) {
        player.pers["end_game_exfil_started"] = player.pers["end_game_exfil_started"] + 1;
		player.pers["exfil_started"]++;
        player playsoundtoplayer("exfil_objective_start", player);
    }
    level.var_a08671cd++;
    level flag::clear("spawn_zombies");
    wait 2;
    self notify("hash_c34621d7");
    level flag::set("exfil_kills_completed");
    wait 0.2;
    level.custom_game_over_hud_elem = ::function_fdef49b1_;
    foreach( player in level.players )
	{
        player enableinvulnerability();
		player.pers["succesful_exfil"]++;
        player.pers["end_game_succesful_exfil"] = player.pers["end_game_succesful_exfil"] + 1;
		player notify("hash_79ef118b", "succesful_exfil", undefined);
	}
    wait 2;
    level notify("end_game");
}

uem_ammo_yeet( player = self ) {
    if( !isDefined( player.ice_uem_ammo_magnet ) ) {
        S(player.name + " Ammo magnet ^2Enabled");
        player.ice_uem_ammo_magnet = true;
        while( true ) {
            if( !isDefined( player.ice_uem_ammo_magnet ) ) return;
            scriptmodels = getentarray("script_model", "classname");
            get_drops = util::get_array_of_closest( player.origin, scriptmodels, undefined, undefined, 800 );
            foreach( drop in get_drops ) {
                if(drop.model === "p7_pouch_ammo_04") {
                    drop thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    drop.trigger_touch thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    drop.trigger_use thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    if( drop isTouching( player ) ) {
                        drop.trigger_use setHintString("");
                        drop.trigger_touch setHintString(""); //gets picked up faster than hint-text can be cleared
                        drop delete();
                    }
                }
            }
            wait 0.5;
        }
    }
    
    else {
        player.ice_uem_ammo_magnet = undefined;
        S(player.name + " Ammo magnet ^1Disabled");
    }
}