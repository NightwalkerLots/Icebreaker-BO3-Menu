
ice_moon_gasmask_emulate() {
    self notify("equip_gasmask_activate");
	self clientfield::set_to_player("gasmaskoverlay", 1);
	visionset_mgr::activate("overlay", "zm_gasmask_postfx", self);
    self clientfield::set_player_uimodel("hudItems.showDpadDown_PES", 1);
    self [[level.zombiemode_gasmask_set_player_model]](self.characterindex);
    self clientfield::increment_to_player("gas_mask_buy");
    self zm_equipment::is_active(level.var_f486078e);
    self zm_weapons::weapon_give(level.var_f486078e);
    S("GasMask ^2Given");
}

ice_moon_hacker_device() {
    self notify("hash_36caa6f");
    self notify("player_given", level.var_bbd4901d);
    self clientfield::set_player_uimodel("hudItems.showDpadDown_HackTool", 1);
    self zm_weapons::weapon_give(level.var_bbd4901d);
    self zm_equipment::hacker_active();
    S("Hacker Tool ^2Given");
}

ice_moon_give_wavegun() {
    self notify("hash_8f95fde5");
    self clientfield::set_player_uimodel("hudItems.showDpadLeft_WaveGun", 1);
    self.var_59dcbbd4 = zm_weapons::is_weapon_upgraded(level.w_microwavegundw_upgraded);
    ammocount = self getammocount(level.w_microwavegun_upgraded);
    //self clientfield::set_player_uimodel("hudItems.dpadLeftAmmo", ammocount);
    self thread givewonder("microwavegun_upgraded");
    self notify("hash_1402f75f");
	self.var_db2418ce = 1;
    S("WaveGun ^2Given");
}

ice_moon_activate_digger(area = undefined) {
    non_active = [];
    players = getplayers();
    pause = false;
	for(i = 0; i < level.diggers.size; i++)
	{
		if(!level flag::get(("start_" + level.diggers[i]) + "_digger"))
		{
			non_active[non_active.size] = level.diggers[i];
		}
	}
	if(non_active.size > 0)
	{
		digger_to_activate = array::random(non_active);
		level flag::set(("start_" + digger_to_activate) + "_digger");
		level thread ice_send_clientnotify(digger_to_activate, false);
		players[randomintrange(0, players.size)] thread zm_audio::create_and_play_dialog("digger", "incoming");
	}
    S("Digger ^2Activated ^7on " + digger_to_activate);
}

ice_moon_nolostperk() {
    level.perk_lost_func = undefined;
    S("Perk Stealing Function ^1Disabled");
}

ice_moon_complete_sq() {
    thread SR("Completing Easter Egg...");
    pos = (-833.6, 344.4, -223);
    ice_SetOrigin(self, pos);
    ice_moon_sidequest_flags_rocket();
}

ice_moon_sidequest_flags_tanks() {
    pos = (-184.2, 3516.6, -583.8);
    ice_SetOrigin(self, pos);
    SR("Completing Tank Flags...");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    level._all_previous_done = 1;
    level.var_e9ab794e = 1;
    level flag::set("power_on");
    level flag::set("ss1");
    level flag::set("sd_active");
    level notify("sq_osc_over");
    level flag::set("flag_wait_for_osc");
    self notify("finished_path");
    level._osc_cap notify("movedone");
    level flag::set("complete_be_1");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    S("Flags ^7(^1 1 ^7/ ^16 ^7) Set");
    wait 5;
    level flag::set("first_tanks_charged");
    level clientfield::increment("charge_tank_1");   
    level notify("ctt_first_kill");
    wait 8;
    ice_moon_flagspam_tanks();
    wait 1;
    ice_moon_flagspam_rocket();
    S("Flags ^7( ^12 ^7/ ^16 ^7) Set");
    wait 6;
    ice_moon_flagspam_tanks();
    wait 1;
    ice_moon_flagspam_rocket();
    wait 8;
    ice_moon_flagspam_tanks();
    S("Flags ^7( ^13 ^7/ ^16 ^7) Set");
    wait 1;
    ice_moon_flagspam_rocket();
    wait 3;
    ice_moon_flagspam_tanks();
    wait 8;
    ice_moon_flagspam_tanks();
    S("Flags ^7( ^14 ^7/ ^16 ^7) Set");
    wait 1;
    ice_moon_flagspam_rocket();
    wait 3;
    ice_moon_flagspam_tanks();
    wait 8;
    ice_moon_flagspam_tanks();
    S("Flags ^7( ^15 ^7/ ^16 ^7) Set");
    wait 1;
    ice_moon_flagspam_rocket();
    wait 3;
    ice_moon_flagspam_tanks();
    level notify("moon_sidequest_swap_achieved");
    level notify("moon_sidequest_reveal_achieved");
    level notify("tanks_ctt2_over");
    level notify("moon_sidequest_swap_achieved");
    level notify("moon_sidequest_reveal_achieved");
    level notify("tanks_ctt2_over");
    S("Flags ^7( ^16 ^7/ ^16 ^7) Set");

    wait 3;
    S("Tank Flags Flags ^2Set");
}

ice_moon_sidequest_flags_rocket() {
    level._all_previous_done = 1;
    level.var_e9ab794e = 1;
    level flag::set("power_on");
    level flag::set("ss1");
    level flag::set("sd_active");
    level notify("sq_osc_over");
    level flag::set("flag_wait_for_osc");
    self notify("finished_path");
    level._osc_cap notify("movedone");
    level flag::set("complete_be_1");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    S("Flags ^7(^1 1 ^7/ ^15 ^7) Set");
    wait 8;
    ice_moon_flagspam_rocket();
    S("Flags ^7( ^12 ^7/ ^15 ^7) Set");
    wait 8;
    ice_moon_flagspam_rocket();
    S("Flags ^7( ^13 ^7/ ^15 ^7) Set");
    wait 8;
    ice_moon_flagspam_rocket();
    S("Flags ^7( ^14 ^7/ ^15 ^7) Set");
    wait 8;
    ice_moon_flagspam_rocket();
    S("Flags ^7( ^15 ^7/ ^15 ^7) Set");
    wait 8;
    ice_moon_flagspam_rocket();
    S("Rocket Flags Flags ^2Set");
    wait 10;
    ice_moon_sidequest_flags_tanks();
}

ice_moon_flagspam_tanks() {
    level notify("ss_done");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    level flag::set("first_tanks_charged");
    level clientfield::increment("charge_tank_1");   
    level notify("ctt_first_kill");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    var_bf58ee19 = getent("use_tank_switch", "targetname");
	var_bf58ee19 notify("trigger");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    level flag::set("first_tanks_drained");
    level flag::set("sam_switch_thrown");
    level notify("walls_down");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    level flag::set("second_tanks_charged");
    level clientfield::increment("charge_tank_2");
    level notify("ctt_aud_note");
    level flag::set("cvg_placed");
    level flag::set(level._charge_flag);
    s = struct::get("sq_vg_final", "targetname");
    s notify("placed_cvg", self);
    level clientfield::set("vril_generator", 4);
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
    level flag::set("second_tanks_drained");
    level notify("ss_done");
    level flag::set("soul_swap_done");
    level clientfield::increment("charge_tank_cleanup");
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    for(i = 0; i < level._active_tanks.size; i++) {
        level._active_tanks[i].fill = level._active_tanks[i].max_fill;
    }
}

ice_moon_flagspam_rocket() { //because fuck timing
    foreach( flag in level._be_complete ) {
        level flag::set(level._be_complete[flag]);
    }
    foreach( flag in level._osc_flags ) {
        level flag::set(level._osc_flags[flag]);
    }
    level flag::set("sq_sc_over");
    level._osc_cap notify("movedone");
    level flag::set("be2");
    level notify("be2_validation");
    level notify("be2_tp_done");
    level notify("sq_sc_over");
    level flag::set("vg_charged");
    level._osc_cap notify("movedone");
    level flag::set("ctvg_build_over");
    level flag::set("teleporter_breached");
    level flag::set("teleporter_blocked");
    level flag::set("vg_charged");
    level flag::set("ctvg_build_over");
    level flag::set("teleporter_breached");
    level flag::set("teleporter_blocked");
	level notify("sq_ss2_over");
    level flag::set("be2");
    level flag::set("sq_sc_over");
    level flag::set("be2");
    level notify("be2_validation");
    level notify("be2_tp_done");
    level notify("sq_sc_over");
    level flag::set("vg_charged");
    level flag::set("ctvg_build_over");
    level flag::set("teleporter_breached");
    level flag::set("teleporter_blocked");
    level.var_d8417111 = 1;
    level notify("rl");
}

ice_send_clientnotify(digger_name, pause) //in-game function recreation
{
	switch(digger_name)
	{
		case "hangar":
		{
			if(!pause)
			{
				util::clientnotify("Dz3");
			}
			else
			{
				util::clientnotify("Dz3e");
			}
			break;
		}
		case "teleporter":
		{
			if(!pause)
			{
				util::clientnotify("Dz2");
			}
			else
			{
				util::clientnotify("Dz2e");
			}
			break;
		}
		case "biodome":
		{
			if(!pause)
			{
				util::clientnotify("Dz5");
			}
			else
			{
				util::clientnotify("Dz5e");
			}
			break;
		}
	}
}

ice_trigger_dog_round() { // i know this should be in theater, suck my ass
    if(level.dogs_enabled != 1) {
        return S("Dogs not enabled on Level");
    }
    SR("Triggering Dog Round...");
    level.next_dog_round = level.round_number + 1;
    hash_98efd7b6::func_8824774d(level.next_dog_round);
    wait 1;
    SR("Ending Current Round");
    wait 4;
    self thread ice_print_next_doground();
}

ice_print_next_doground() {
    if(level.dogs_enabled != 1) {
        return S("Dogs not enabled on Level");
    }
    if(!isdefined(level.next_dog_round)) {
        return S("Next Dog Round ^1Unknown");
    }
    m = MakeLocalizedString(level.next_dog_round);
    S("Next Dog Round : ^1" + m);
}

ice_skip_dogs() {
    if(level.dogs_enabled != 1) {
        return S("Dogs not enabled on Level");
    }
    if(!isdefined(self.ice_dog_skip)) {
        self.ice_dog_skip = true;
        S("Dog Round Auto-Skip ^2Enabled");
        self endon("Stop_Dog_Listener");
        while(self.ice_dog_skip == true) {
            wait 0.5;
            if(level flag::get("dog_round")) {
                level.zombie_total = 0;
                thread KillAllZombies();
                SR("Skipping Dog Round...");
            }
            if(!isdefined(self.ice_dog_skip)) return;
        }
    }
    else {
        self.ice_dog_skip = undefined;
        self notify("Stop_Dog_Listener");
        S("Dog Round Skip ^1Disabled");
    }
}

disable_special_round( type ) //made by serious
{
    if( type == "wasp" )    
    {
        if( level.next_wasp_round == 999 ){
            level.next_wasp_round = [[level.zm_custom_get_next_wasp_round]]();
            S("Wasp Rounds ^2Enabled ^7Next Round : ^1" + level.next_wasp_round);}
        else {
            level.next_wasp_round = 999;
            S("Wasp Rounds ^1Disabled");}
    }   
    if( type == "dog" )
    {
        if( level.next_dog_round == 999 ){
            level.next_dog_round = level.round_number + randomintrange( 4, 7 ); 
            S("Dog Rounds ^2Enabled ^7Next Round : ^1" + level.next_dog_round);}
        else {
            level.next_dog_round = 999;
            S("Dog Rounds ^1Disabled");}
    }
    if( type == "monkey" )
    {
        if( level.next_monkey_round == 999 ){
            level.next_monkey_round = level.round_number + randomIntRange(1, 4);
            S("Monkey Rounds ^2Enabled ^7Next Round : ^1" + level.next_monkey_round);}
        else {
            level.next_monkey_round = 999;
            S("Monkey Rounds ^1Disabled");}
    }
    if( type == "mechz" )
    {
        if( level.next_mechz_round == 999 )
        {
            if(isdefined(level.is_forever_solo_game) && level.is_forever_solo_game)
                n_round_gap = randomIntRange( level.mechz_min_round_fq_solo, level.mechz_max_round_fq_solo );
            else
                n_round_gap = randomIntRange( level.mechz_min_round_fq, level.mechz_max_round_fq );
            level.next_mechz_round = level.round_number + n_round_gap;
            S("Panzer Rounds ^2Enabled ^7Next Round : ^1" + level.next_mechz_round);
        }
        else {
            level.next_mechz_round = 999;
            S("Panzer Rounds ^1Disabled");}
    }
    if( type == "astro" )
    {
        if( level.next_astro_round == 999 ){
            level.next_astro_round = level.astro_round_start + randomIntRange(0, level.max_astro_round_wait + 1);
            S("Astro Rounds ^2Enabled ^7Next Round : ^1" + level.next_astro_round);}
        else {
            level.next_astro_round = 999;
            S("Astro Rounds ^1Disabled");}
    }
    if( type == "raps" )
    {
        if( level.n_next_raps_round == 999 ){
            level.n_next_raps_round = [[level.zm_custom_get_next_raps_round]]();
            S("Raps Rounds ^2Enabled ^7Next Round : ^1" + level.n_next_raps_round);}
        else {
            level.n_next_raps_round = 999;
            S("Raps Rounds ^1Disabled");}
    }
    if( type == "sentinel" )
    {
        if( level.var_a78effc7 == 999 ){
            level.var_a78effc7 = level.round_number + randomIntRange(9, 12);
            S("Sentinel Rounds ^2Enabled ^7Next Round : ^1" + level.var_a78effc7);}
        else {
            level.var_a78effc7 = 999;
            S("Sentinel Rounds ^1Disabled");}
    }    
    if( type == "mangler" )
    {
        if( level.var_51a5abd0 == 999 ){
            level.var_51a5abd0 = level.round_number + randomIntRange(5, 8);
            S("Mangler Rounds ^2Enabled ^7Next Round : ^1" + level.var_51a5abd0);}
        else {
            level.var_51a5abd0 = 999;
            S("Mangler Rounds ^1Disabled");}
    }  
}

moon_remove_tp_gate() {
    level.teleporter_gate_move_time = 0;
    level.teleporter_exit_nml_gate_open = 1;
    level.teleporter_exit_nml_gate_ent delete();
    level.teleporter_exit_nml_gate2_ent delete();
    level.var_8243881a delete();
    S("Teleport Gate ^2Removed");
}

moon_disable_suffication(player = self) {  //var_f486078e
    if( !isdefined( player.ice_no_suffication ) ) {
        player.ice_no_suffication = true;
        player endon("disconnect");
        player endon("end_game");
        player endon("game_ended");
        S("No Moon Suffication ^2Enabled");
        while( isDefined( player.ice_no_suffication ) ) {
            if( !isdefined( player.ice_no_suffication ) ) return;
            player.in_low_gravity = 0;
            player.airless_vox_in_progess = 1;
            player clientfield::set_to_player("gasp_rumble", 0);
            player notify("equip_gasmask_activate");
		    player notify("weapon_change_complete");
            player notify("low_gravity_watch_start");
            level.debug_low_gravity = undefined;
            player setblur(0, 0);
            wait 0.05;
        }
    } else {
        player.ice_no_suffication = undefined;
        S("No Moon Suffication ^1Disabled");
    }
}

FastExcavators() //made by CF4 <3
{
    level.FastExcavators = isDefined(level.FastExcavators) ? undefined : true;

    if(isDefined(level.FastExcavators))
    {
        level endon("EndFastExcavators");
        S("Fast Diggers ^2Enabled");
        
        while(isDefined(level.FastExcavators))
        {
            level flag::wait_till("digger_moving");

            while(level flag::get("digger_moving")) //This needs to be looped. The speed is recalculated the whole time the excavators are moving.
            {
                diggers = GetEntArray("digger_body", "targetname");

                foreach(digger in diggers)
                {
                    targets = GetEntArray(digger.target, "targetname");

                    if(targets[0].model == "p7_zm_moo_crane_mining_body_vista")
                        tracks = targets[0];
                    else
                        tracks = targets[1];

                    if(digger.script_string == "teleporter_digger_stopped")
                        tracks = targets[0];
                    else
                        tracks = targets[1];

                    tracks.digger_speed = 2000; //Set This To Whatever. Default is around 30 - 50. You don't need to reset it since it gets recalculated everytime they move.
                }

                wait 0.1;
            }
        }
    }
    else{
        level notify("EndFastExcavators");
        S("Fast Diggers ^1Disabled");
    }
}