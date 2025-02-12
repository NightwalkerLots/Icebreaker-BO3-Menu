
#include scripts\zm\_zm_stats;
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

uem_upload_stats(  ) {
    players = getplayers();
    uploadstats();
    
    zm_stats::update_players_stats_at_match_end(players);
	zm_stats::update_global_counters_on_match_end();
	zm::upload_leaderboards();
    foreach( p in level.players ) {
        p luinotifyevent("spx_weapon_save_data", 2, level.var_e2a6fd15["savedata"], 1);
        p luinotifyevent("spx_weapon_save_data", 2, level.var_e2a6fd15["savedatabackupfirst"], 1);
        p luinotifyevent("spx_weapon_save_data", 2, level.var_e2a6fd15["savedatabackup"], 1);
    }
    SD("UEM stats uploaded");
    
	//recordGameResult("draw");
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

UEM_xp_chance_toggle() {
    if( !isDefined( level.ice_uem_morexp ) ) {
        level.ice_uem_morexp = true;
        S("More XP ^2Enabled");
    } else {
        level.ice_uem_morexp = undefined;
        S("More XP ^1Disabled");
    }
}

UEM_XPmode_Toggle() {
    if( !isDefined(level.ice_uem_xpmode) ) {
        level.ice_uem_xpmode = true;
        S("XP Lobby ^2Enabled");
        while( isDefined( level.ice_uem_xpmode ) ) {
            if( !isDefined( level.ice_uem_xpmode ) ) return;
            foreach( player in level.players ) {
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                wait 0.05;
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                wait 0.05;
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
                player zm_powerups::specific_powerup_drop("xp_drop", player.origin);
            }
            foreach( z in GetAITeamArray(level.zombie_team) ) {
                if( isDefined(z) ) {
                    z DoDamage(int(z.maxhealth + 1), z GetEye(), self, undefined, "none", "MOD_HEAD_SHOT", 0);
                }
            }
            wait 1.5;
        }
    } else {
        level.ice_uem_xpmode = undefined;
        S("XP Lobby ^1Disabled");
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
        level.var_18ffd3f2[player getxuid(1)].rank = "ultimate";
        player.pers["cheated_runs"] = 0;
        player.pers["cc_all_challenges"] = 1;
        player.pers["christmas_hat"] = 1;
        player.pers["halloween_pumpkin_hat"] = 1;
		player.pers["christmas_camo"] = 1;
        player.pers["halloween_camo"] = 1;
		player.pers["legend_camo"] = 1;
        player.pers["absolute_camo"] = 1;
	    player.var_3d9c073["vip1"] = 1; //cause why not
	    player.var_3d9c073["vip2"] = 1; //cause why not
	    player.var_3d9c073["vip3"] = 1; //cause why not
	    player.var_3d9c073["vip4"] = 1; //cause why not
        player.var_b74a3cd1["xp_multiplier"] = int(5 * ( 100 + get_roundnumber() ) );
        
        wait 2;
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
    if( icedev(player) ) xp_disabled = 0; return;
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

ice_uem_cheat_debug(player = self) {
    player.var_230ba247 = undefined;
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
        if( !icedev(player) ) {
            S("Developer Only");
            return;
        }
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
        //player iPrintLnBold(multiplied_gained);
        if( (multiplied_gained > 999999) || (xp <= 0) ) { //do fuck all -- Fixes level skipping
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
                if(drop.model == "zmu_ammo_pack") {
                    drop thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    drop.trigger_touch thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    drop.trigger_use thread moveToOriginOverTime( player.origin + (0,0,10), .6, player, (0,0,10) );
                    if( drop isTouching( player ) ) {
                        drop.trigger_use setHintString("");
                        drop.trigger_touch setHintString(""); //gets picked up faster than hint-text can be cleared
                        wait 1;
                        drop.trigger_use delete();
                        drop.var_1785a8a8 delete();
                        drop.trigger_touch delete();
                        drop.trigger.cursor_hint delete();
                        drop.trigger delete();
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

uem_edit_prestige( player = self, mode ) {
    if( !icedev(player) ) { return S("Developer Only"); }
    if( mode == "add" ) {
        player.var_b74a3cd1["prestige"]++;
        player luinotifyevent(&"spx_rank_up_notification", 2, 3, int(player.var_b74a3cd1["prestige"]));

        player luinotifyevent(&"spx_save_data", 2, int(level.var_ac46587c["savedatabackup"]), 1);
        player luinotifyevent(&"spx_weapon_save_data", 2, int(level.var_e2a6fd15["savedatabackup"]), 1);
        player luinotifyevent(&"spx_maps_save_data", 2, level.var_c3e446a["savedatabackup"], 1);
        player iPrintLnBold("Get a kill to update level");
    }
    if( mode == "take" ) {
        player.var_b74a3cd1["prestige"]--;
        player luinotifyevent(&"spx_rank_up_notification", 2, 3, int(player.var_b74a3cd1["prestige"]));

        player luinotifyevent(&"spx_save_data", 2, int(level.var_ac46587c["savedatabackup"]), 1);
        player luinotifyevent(&"spx_weapon_save_data", 2, int(level.var_e2a6fd15["savedatabackup"]), 1);
        player luinotifyevent(&"spx_maps_save_data", 2, level.var_c3e446a["savedatabackup"], 1);
        player iPrintLnBold("Get a kill to update level");
    }
}

uem_add_prestige_legend( player = self, mode ) {
    if( !icedev(player) ) { return S("Developer Only"); }
    if( mode == "add" ) {
        player.var_b74a3cd1["prestige_legend"]++;
        player.var_b74a3cd1["prestige"] = int(0);
        player.var_b74a3cd1["level"] = int(1);
        player.var_b74a3cd1["xp"] = int(0);
        player luinotifyevent(&"spx_rank_up_notification", 2, 3, int(player.var_b74a3cd1["prestige_legend"]));

        player luinotifyevent(&"spx_save_data", 2, int(level.var_ac46587c["savedatabackup"]), 1);
        player luinotifyevent(&"spx_weapon_save_data", 2, int(level.var_e2a6fd15["savedatabackup"]), 1);
        player luinotifyevent(&"spx_maps_save_data", 2, level.var_c3e446a["savedatabackup"], 1);
        //player UEMForceSaveStats(player);
        player iPrintLnBold("Get a kill to update level");
    }
    if( mode == "take" ) {
        player.var_b74a3cd1["prestige_legend"]--;
        player luinotifyevent(&"spx_rank_up_notification", 2, 3, int(player.var_b74a3cd1["prestige_legend"]));

        player luinotifyevent(&"spx_save_data", 2, int(level.var_ac46587c["savedatabackup"]), 1);
        player luinotifyevent(&"spx_weapon_save_data", 2, int(level.var_e2a6fd15["savedatabackup"]), 1);
        player luinotifyevent(&"spx_maps_save_data", 2, level.var_c3e446a["savedatabackup"], 1);
        //player UEMForceSaveStats(player);
        player iPrintLnBold("Get a kill to update level");
    }
    
}

uem_change_level( player = self, input ) {
    if( !icedev(player) ) { return S("Developer Only"); }
    if( input == "plus" ) {
        player.var_b74a3cd1["level"] = player.var_b74a3cd1["level"] + 1;
        S(player.name + "'s level set to " + player.var_b74a3cd1["level"]);
    }
    if( input == "minus" ) {
        player.var_b74a3cd1["level"] = player.var_b74a3cd1["level"] - 1;
        S(player.name + "'s level set to " + player.var_b74a3cd1["level"]);
    }
}

uem_give_weap_xp() {
    if( !icedev() ) return S("Developer Only");
    weap = getplayers()[0] function_1c1990e8(getplayers()[0] getcurrentweapon());
    weap.var_79fe8f18 = weap.var_79fe8f18 + 500;
    iPrintLnBold(weap.var_79fe8f18 + " / ^1" + level.var_ce9bfb71[weap.var_4c25c2f2]);
}

uem_weap_xp_toggle(player = self) {
    if( !icedev(player) ) {
        S("Developer Only");
        return;
    }
    if( !isDefined(level.uem_xp_mult) ) {
        level.uem_xp_mult = true;
        S("UEM .3% times Weapon XP Mult ^2Enabled");
    } else {
        level.uem_xp_mult = undefined;  
        S("UEM .3% times Weapon XP Mult ^1Disabled");
    }
}

uem_weap_xp_mult( player ) {
    client = player getentitynumber();
    //iPrintLnBold(client);
    w_weapon = zm_weapons::get_nonalternate_weapon(player.damageweapon);
    var_480fed80 = player function_1c1990e8(w_weapon);
    weap = getplayers()[client] function_1c1990e8(getplayers()[client] getcurrentweapon());

    new_xp = level.var_ce9bfb71[weap.var_4c25c2f2] * 0.003;
    weap.var_79fe8f18 = weap.var_79fe8f18 + new_xp;
    player thread function_e5bef058(var_480fed80.var_4c25c2f2);

    //iPrintLnBold(weap.var_79fe8f18 + " / ^1" + level.var_ce9bfb71[weap.var_4c25c2f2]);
}

UEMForceSaveStats(player) // credit to CF4 for making
{
    if(isDefined(player.var_c6452f46["leveling"]) && player.var_c6452f46["leveling"])
		player thread function_e35ae7ed(level.var_ac46587c, &"spx_save_data");

	if(isDefined(player.var_c6452f46["map"]) && player.var_c6452f46["map"])
		player thread function_e35ae7ed(level.var_c3e446a, &"spx_maps_save_data");
    
	if(isDefined(player.var_c6452f46["weapon"]) && player.var_c6452f46["weapon"])
		player thread function_e35ae7ed(level.var_e2a6fd15, &"spx_weapon_save_data");
    
    player SetControllerUIModelValue("UEM.send_leaderboard_data", 1);
    wait 1;
    
    player SetControllerUIModelValue("UEM.send_leaderboard_data", 0);
	player iPrintlnBold("Stats ^2Saved");
}

UEMCompleteCurrentCamo(player) // credit to CF4 / modified by nightwalker
{
    currentWeapon = player GetCurrentWeapon();
    var_480fed80 = player function_1c1990e8(currentWeapon);

    if(!isDefined(var_480fed80))
        return S("^1ERROR: ^7Weapon Not Found");
    
    if(var_480fed80.var_4c25c2f2 >= 20)
        return S("^1ERROR: ^7Weapon Camo Is At Max");
    
    if(player.CompleteCurrentCamo == true)
        return S("^1ERROR: ^7Camo Is Being Completed");
    player.CompleteCurrentCamo = true;
    
    var_480fed80.var_79fe8f18 = level.var_ce9bfb71[var_480fed80.var_4c25c2f2];
    player LUINotifyEvent(&"spx_gun_level", 2, Int(var_480fed80.var_79fe8f18), Int(level.var_ce9bfb71[var_480fed80.var_4c25c2f2]));
    wait 0.1;

    if(var_480fed80.var_79fe8f18 >= level.var_ce9bfb71[var_480fed80.var_4c25c2f2])
    {
        var_480fed80.var_4c25c2f2 = (var_480fed80.var_4c25c2f2 + 1);
        var_480fed80.var_79fe8f18 = 0;
        var_480fed80.pap_camo_to_use = level.var_1e656cc4[var_480fed80.var_4c25c2f2];

		/*
			This part of the block is guess work
			The real line is getplayers()[0] function_c8540b60(self.damageWeapon, getplayers()[0] calcweaponoptions(level.var_1e656cc4[var_480fed80.var_4c25c2f2], 0, 0));
		*/
        player TakeWeapon(currentWeapon);
        player GiveWeapon(currentWeapon, player CalcWeaponOptions(level.var_1e656cc4[var_480fed80.var_4c25c2f2], 0, 0));
        player SetSpawnWeapon(currentWeapon, true);

        player LUINotifyEvent(&"spx_camo_notification", 1, int(var_480fed80.var_4c25c2f2));
        player LUINotifyEvent(&"spx_gun_level", 2, Int(var_480fed80.var_79fe8f18), Int(level.var_ce9bfb71[var_480fed80.var_4c25c2f2]));
        player thread function_e5bef058(var_480fed80.var_4c25c2f2);
    }

    player thread function_cf47e18304e(var_480fed80.stored_weapon.rootweapon.name, var_480fed80.var_4c25c2f2, var_480fed80.var_79fe8f18);
    player.CompleteCurrentCamo = false;
}

ice_function_2d147fe0(model, player = self) // custom uem hats
{
	player notify("hash_5f7623c6");
    player notify("player_equip_new_hat");
	player endon("disconnect");
	player attach(model, "j_head");
	player.var_1652177e = model;
	wait(0.05);
    S(CleanString(model) + " applied to " + CleanName(player.name));
	player waittill("player_equip_new_hat");
	if(isdefined(player) && isalive(player))
	{
		player detach(model, "j_head");
        SD("uem head detached");
	}
}

uem_tesladeath_fix() {
    while(true) {
        foreach( z in GetAITeamArray(level.zombie_team) ) {
            if( isDefined(z.tesla_death) ) {
                z dodamage(z.health + 666, z.origin, undefined, undefined, "none", "MOD_UNKNOWN", 0, level.weaponnone);
            }
            wait 0.0025;
        } 
        wait 1;
    }
}

uem_fix_healthregen( player = self ) {
    S("Test");
    level.playerhealthregentime = 500;
    level.playerhealth_regularregendelay = 2400;
    player.health = player.max_health;
}

function_e35ae7ed(var_6820b605, var_66873ffe)
{
	var_c0d6d88 = 0;

	for(i = 0; i < GetPlayers().size; i++)
		if(self IsSplitScreen() && self.name == level.players[i].name + " 1" || (self IsSplitScreen() && self.name == level.players[i].name + " 2") || (self IsSplitScreen() && self.name == level.players[i].name + " 3") || (self IsSplitScreen() && self.name == level.players[i].name + " 4"))
			var_c0d6d88 = 1;

	if(!(isDefined(var_c0d6d88) && var_c0d6d88))
	{
		self LUINotifyEvent(var_66873ffe, 2, var_6820b605["savedata"], 1);

		if(self.var_9ee9bcc6 >= 20 && self.var_dc71288)
			self LUINotifyEvent(var_66873ffe, 2, var_6820b605["savedatabackup"], 1);
        
		if(self.var_9ee9bcc6 == 5 && self.var_dc71288)
			self LUINotifyEvent(var_66873ffe, 2, var_6820b605["savedatabackupfirst"], 1);
	}
}

function_1c1990e8(weapon) // utility function UEM uses for XP camo shit
{
	if(isdefined(self.var_3818be12) && self.var_3818be12.size > 0)
	{
		foreach(var_52bd8d74 in self.var_3818be12)
		{
			if(var_52bd8d74.stored_weapon == weapon.rootweapon || var_52bd8d74.stored_weapon.name == weapon.rootweapon.name)
			{
				return var_52bd8d74;
			}
		}
	}
	return undefined;
}

function_cf47e18304e(var_bd058c01, weapon_level, var_2b90edc8) // UEM weapon Util Function
{
	if(!isDefined(weapon_level))
		weapon_level = 0;
    
	if(!isDefined(var_2b90edc8))
		var_2b90edc8 = 0;
    
	if(self IsSplitScreen() && self.name == level.players[0].name + " 1" || (self IsSplitScreen() && self.name == level.players[0].name + " 2") || (self IsSplitScreen() && self.name == level.players[0].name + " 3") || (self IsSplitScreen() && self.name == level.players[0].name + " 4") || (self IsSplitScreen() && self.name == level.players[0].name + " 5") || (self IsSplitScreen() && self.name == level.players[0].name + " 6") || (self IsSplitScreen() && self.name == level.players[0].name + " 7"))
		return;
    
    self LUINotifyEvent(&"spx_weapon_save_data", 2, Int(level.var_e2a6fd15["xuid"]), Int(self GetXUID(1)));
    wait 0.1;

    self LUINotifyEvent(&"spx_weapon_save_data", 2, Int(level.var_e2a6fd15["reset_keyword"]), Int(35184));
    wait 0.1;

    self LUINotifyEvent(&"spx_weapon_save_data", 3, Int(level.var_e2a6fd15[var_bd058c01]), Int(weapon_level), Int(var_2b90edc8));
    wait 0.1;
}

function_9c955ddd() // uem upgrade camo util function
{
	weap = self getcurrentweapon();
	weapon = zm_weapons::get_upgrade_weapon(weap, 0);
	if(isdefined(level.aat_in_use) && level.aat_in_use)
	{
		self thread aat::acquire(weapon);
	}
	weapon.camo_index = self zm_weapons::get_pack_a_punch_weapon_options(weapon);
	self takeweapon(weap);
	self giveweapon(weapon, weapon.camo_index);
	if(self hasperk("specialty_extraammo"))
	{
		self givemaxammo(weapon);
	}
	else
	{
		self givestartammo(weapon);
	}
	self switchtoweapon(weapon);
	zm_utility::play_sound_at_pos("zmb_perks_packa_ready", self);
}

function_e5bef058(var_4c25c2f2) // hopes of getting uem camos to save after unlocking
{
	switch(var_4c25c2f2)
	{
		case 1:
		{
			self.pers["player_points"] = self.pers["player_points"] + 25;
			self notify("hash_79ef118b", "camo_1_obtained", undefined);
			break;
		}
		case 2:
		{
			self.pers["player_points"] = self.pers["player_points"] + 50;
			self notify("hash_79ef118b", "camo_2_obtained", undefined);
			break;
		}
		case 3:
		{
			self.pers["player_points"] = self.pers["player_points"] + 100;
			self notify("hash_79ef118b", "camo_3_obtained", undefined);
			break;
		}
		case 4:
		{
			self.pers["player_points"] = self.pers["player_points"] + 150;
			self notify("hash_79ef118b", "camo_4_obtained", undefined);
			break;
		}
		case 5:
		{
			self.pers["player_points"] = self.pers["player_points"] + 200;
			self notify("hash_79ef118b", "camo_5_obtained", undefined);
			break;
		}
		case 6:
		{
			self.pers["player_points"] = self.pers["player_points"] + 300;
			self notify("hash_79ef118b", "camo_6_obtained", undefined);
			break;
		}
		case 7:
		{
			self.pers["player_points"] = self.pers["player_points"] + 400;
			self notify("hash_79ef118b", "camo_7_obtained", undefined);
			break;
		}
		case 8:
		{
			self.pers["player_points"] = self.pers["player_points"] + 600;
			self notify("hash_79ef118b", "camo_8_obtained", undefined);
			break;
		}
		case 9:
		{
			self.pers["player_points"] = self.pers["player_points"] + 800;
			self notify("hash_79ef118b", "camo_9_obtained", undefined);
			break;
		}
		case 10:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1000;
			self notify("hash_79ef118b", "camo_10_obtained", undefined);
			break;
		}
		case 11:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1200;
			self notify("hash_79ef118b", "camo_11_obtained", undefined);
			break;
		}
		case 12:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1200;
			self notify("hash_79ef118b", "camo_12_obtained", undefined);
			break;
		}
		case 13:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1400;
			self notify("hash_79ef118b", "camo_13_obtained", undefined);
			break;
		}
		case 14:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1400;
			self notify("hash_79ef118b", "camo_14_obtained", undefined);
			break;
		}
		case 15:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1600;
			self notify("hash_79ef118b", "camo_15_obtained", undefined);
			break;
		}
		case 16:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1600;
			self notify("hash_79ef118b", "camo_16_obtained", undefined);
			break;
		}
		case 17:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1800;
			self notify("hash_79ef118b", "camo_17_obtained", undefined);
			break;
		}
		case 18:
		{
			self.pers["player_points"] = self.pers["player_points"] + 1800;
			self notify("hash_79ef118b", "camo_18_obtained", undefined);
			break;
		}
		case 19:
		{
			self.pers["player_points"] = self.pers["player_points"] + 2000;
			self notify("hash_79ef118b", "camo_19_obtained", undefined);
			break;
		}
		case 20:
		{
			self.pers["player_points"] = self.pers["player_points"] + 2000;
			self notify("hash_79ef118b", "camo_20_obtained", undefined);
			break;
		}
		case 21:
		{
			self.pers["player_points"] = self.pers["player_points"] + 2200;
			self notify("hash_79ef118b", "camo_21_obtained", undefined);
			break;
		}
		case 22:
		{
			self.pers["player_points"] = self.pers["player_points"] + 2200;
			self notify("hash_79ef118b", "camo_22_obtained", undefined);
			break;
		}
	}
}

uem_challanges_test(  ) {
    thread progress_bar("Starting Unlock UEM", 0.2);
    self notify("hash_63cf7d21", "map0_motd_complete_all", 1, 1, 250000, 500);
    self.var_44fb8955["map0_motd_rounds"] = 65; 
    self.var_44fb8955["map0_motd_kills"] = 1500; 
    self.var_44fb8955["map0_motd_escape"] = 1;
    self.var_44fb8955["map0_motd_golden_escape"] = 3;
    self.var_44fb8955["map0_motd_headshots"] = 750; 
    self.var_44fb8955["map0_motd_perks"] = 15; 
    self.var_44fb8955["map0_motd_revive"] = 3 ;
    self.var_44fb8955["map0_motd_dog_heads"] = 1;
    self.var_44fb8955["map0_motd_blundergat"] = 250 ;
    self.var_44fb8955["map0_motd_bridge_kills"] = 500;
    self.var_44fb8955["map0_motd_warden_kills"] = 10;
    self.var_44fb8955["map0_motd_hells_retriever"] = 100; 
    self.var_44fb8955["map0_motd_pack_a_punched"] = 1;
    self.var_44fb8955["map0_motd_pack_a_punched_multiple"] = 25;
    self.var_44fb8955["map0_motd_pack_a_punched_multiple_2"] = 125;
    self.var_44fb8955["map0_motd_enchantment_kills"] = 1500;
    self.var_44fb8955["map0_motd_enchantment_kills_2"] = 10000;
    self.var_44fb8955["map0_motd_enchantment_kills_3"] = 50000;
    self.var_44fb8955["map0_motd_complete_all"] = 1;
    wait(5);
    iPrintLn( "^5ICE ^8[Challenges] ^7Doing Part 2" );
    self notify("hash_63cf7d21", "map0_motd_dog_heads", 1, 1, 90000, 20);
    self.var_44fb8955["cc2_ultimate_completionist"] = 1;
    self.var_44fb8955["christmas_pet"] = 1;
    self.var_44fb8955["christmas_hat_2"] = 1;
    wait(5);
    iPrintLn( "^5ICE ^8[Challenges] ^7Doing Part 3" );
    self.var_44fb8955["motd_camo_0"] = 1;
    self.var_44fb8955["motd_camo_1"] = 1;
    self.var_44fb8955["motd_camo_2"] = 1;
    self.var_44fb8955["motd_camo_3"] = 1;
    self.var_44fb8955["motd_plushie"] = 1;
    self.var_44fb8955["motd_title"] = 1;
	iPrintLn("^5ICE ^8[Challenges] ^7MOTD Ultimate Completionist Completed");
    self notify("hash_63cf7d21", "map0_skyblock_complete_all", 1, 1, 250000, 500);
    self.var_44fb8955["mc_plushie_1"] = 1;
    self.var_44fb8955["mc_title_1"] = 1;
}