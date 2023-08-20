ice_print_mround() {
    level flag::set("perk_bought");
    wait 0.025;
    if(!isdefined(level.next_monkey_round)) {
        return S("Next Monkey Round : ^1Not Set");
    }
    m = MakeLocalizedString(level.next_monkey_round);
    S("Next Monkey Round : ^1" + m);
}

ice_spawn_blackhole( player = self ) {
    if( !isDefined( player.ice_blackhole_bullets ) ) {
        player.ice_blackhole_bullets = true;
        player award_weapon_other(GetWeapon("black_hole_bomb"), player, false);
        level endon("game_ended");
        level endon("game_end");
        self endon("disconnect");
        S("BlackHole Bullets ^2Enabled ^7for " + player.name);
        while( isDefined( player.ice_blackhole_bullets ) ) {
            player waittill("weapon_fired"); 
            if( !isDefined( player.ice_blackhole_bullets ) ) return;
            trace = ( player GetTraceOrigin() + vectorScale((0, 0, 0.1), 180) );
            player MagicGrenadeType(GetWeapon("black_hole_bomb"), trace, (0, 0, 0), 1);
            wait 0.025;
        }
    } else {
        player.ice_blackhole_bullets = undefined;
        S("BlackHole Bullets ^1Disabled");
    }
}

ice_clear_lander_cooldown() { 
    level flag::clear("lander_cooldown");
    if(!isdefined(self.lui_alerts)) {
        S("Lander Ready to Use");
        wait 0.025;
        S("Hint Text May Not Update");
    }
    if(isdefined(self.lui_alerts)) {
        S("Lander Ready to Use \nHint Text May Not Update");
    }
}

ice_set_lander_cost(val) {
	level.lander_cost = val;
    if(!isdefined(self.lui_alerts)) {
        S("Lander Cost set to ^2" + val);
        wait 0.025;
        S("Hint Text May Not Update");
    }
    if(isdefined(self.lui_alerts)) {
        S("Lander Cost set to ^2" + val + "\n^7Hint Text May Not Update");
    }
}

ice_auto_end_monkey_round() {
    if(!isdefined(self.ice_end_monkey)) {
        self.ice_monkey_listener = true;
        self.ice_end_monkey = true;
        self thread ice_monkey_listener();
        S("Monkey Auto-Ender ^2Enabled");
    }
    else {
        self.ice_end_monkey = undefined;
        self.ice_monkey_listener = undefined;
        self notify("monkey_stop_listening");
        S("Monkey Auto-Ender ^1Disabled");
    }
}

ice_monkey_listener() {
    self endon("monkey_stop_listening");
    while(self.ice_monkey_listener == true) {
        wait 3;
        if(level flag::get("monkey_round")) {
            thread KillAllZombies();
            wait 0.025;
	        level flag::set("last_monkey_down");
            SR("Skipping Monkey Round...");
            //var_307510ba = level.round_number + 1;
            //hash_98efd7b6::func_8824774d(level.var_307510ba);
        }
    }
}

ice_trigger_monkey_round() {
    level.perk_bought_func = undefined;
    level flag::set("power_on");
    level flag::set("perk_bought");
    thread OpenTheDoors();
    if(!isdefined(self.ice_mperk_given)) {
        self thread GivePerk("specialty_armorvest");
        self.ice_mperk_given = true;
    }
    wait 0.25;
    if(!isdefined(level.next_monkey_round)) {
        return S("^1Must wait till after first Monkey Round");
    }
    if(level flag::get("monkey_round")) {
        return S("Current round is already Monkey Round");
    }
    SR("Triggering Monkey Round...");
    level.next_monkey_round = level.round_number + 1;
    hash_98efd7b6::func_8824774d(level.next_monkey_round);
    wait 1;
    SR("Ending Current Round");
    wait 4;
    self thread ice_print_mround();
}

activate_casimir_light(num) //made by cf4
{
	spot = struct::get("casimir_light_" + num, "targetname");

    alreadySpawned = false;

    foreach(ent in GetEntArray("script_model", "classname"))
        if(ent.model == "tag_origin" && ent.origin == spot.origin)
            alreadySpawned = true;

	if(isDefined(spot) && !alreadySpawned)
	{
		light = Spawn("script_model", spot.origin);
		light SetModel("tag_origin");

		light.angles = spot.angles;
		fx = PlayFXOnTag(level._effect["fx_light_ee_progress"], light, "tag_origin");
		level.casimir_lights[level.casimir_lights.size] = light;
	}
}

TeleportGenerator() //made by cf4
{
    if(level flag::get("target_teleported"))
        return S("^1ERROR: ^7Generator Has Already Been Teleported");
    
    self endon("disconnect");
    
    self award_weapon_other(GetWeapon("black_hole_bomb"), self, false);
    wait 0.01;
    self MagicGrenadeType(GetWeapon("black_hole_bomb"), (-1610, 2770, -203), (0, 0, 0), 1);

    while(!level flag::get("target_teleported"))
        wait 0.1;
    S("Generator ^2Teleported");
}

ActivateComputer() //Made by CF4
{
    if(!level flag::get("target_teleported"))
        return S("^1ERROR: ^7Generator Must Be Teleported First");
    
    if(level flag::get("rerouted_power"))
        return S("^1ERROR: ^7Computer Has Already Been Activated");
    
    self endon("disconnect");
    location = struct::get("casimir_monitor_struct", "targetname");

    foreach(trigger in GetEntArray("trigger_radius", "classname"))
    {
        if(trigger.origin == location.origin)
        {
            trigger.origin = self.origin;
            wait 0.01;

            trigger notify("trigger", self);
            wait 0.01;

            if(isDefined(trigger))
                trigger.origin = location.origin;
            
            break;
        }
    }

    while(!level flag::get("rerouted_power"))
        wait 0.1;
    level thread activate_casimir_light(1);
    S("Computer ^2Activated");
}

ActivateSwitches() //made by cf4
{
    if(!level flag::get("rerouted_power"))
        return S("^1ERROR: ^7Computer Must Be Activated First");
    
    if(level flag::get("switches_synced"))
        return S("^1ERROR: ^7Switched Already Activated");
    
    ice_trigger_monkey_round();
    wait 5;

    if(!level flag::get("monkey_round"))
        return S("^1ERROR: ^7This Can Only Be Activated On A Monkey Round");

    switches = struct::get_array("sync_switch_start", "targetname");

    foreach(swtch in switches)
    {
        level notify("sync_button_pressed");
        swtch.pressed = true;
    }

    /*level flag::set("switches_synced"); //If you don't want to wait for a monkey round
    level notify("switches_synced");*/

    while(!level flag::get("switches_synced"))
        wait 0.1;
    level thread activate_casimir_light(2);
    S("Switches ^2Activated");
}

RefuelRocket() //made by cf4
{
    if(!level flag::get("switches_synced"))
        return S("^1ERROR: ^7Switches Must Be Activated First");
    
    if(level flag::get("lander_a_used") && level flag::get("lander_b_used") && level flag::get("lander_c_used") && level flag::get("launch_activated"))
        return S("^1ERROR: ^7Rocket Already Refueled");

    lander = GetEnt("lander", "targetname");
    
    if(!level flag::get("lander_a_used"))
    {
        level flag::set("lander_a_used");
        lander clientfield::set("COSMO_LAUNCH_PANEL_BASEENTRY_STATUS", 1);
        
        wait 0.1;
    }

    if(!level flag::get("lander_b_used"))
    {
        level flag::set("lander_b_used");
        lander clientfield::set("COSMO_LAUNCH_PANEL_CATWALK_STATUS", 1);

        wait 0.1;
    }

    if(!level flag::get("lander_c_used"))
    {
        level flag::set("lander_c_used");
        lander clientfield::set("COSMO_LAUNCH_PANEL_STORAGE_STATUS", 1);

        wait 0.1;
    }

    level flag::set("launch_activated");

    wait 0.1;

    panel = GetEnt("rocket_launch_panel", "targetname");

    if(isDefined(panel))
        panel SetModel("p7_zm_asc_console_launch_key_full_green");
    
    while(!(level flag::get("lander_a_used") && level flag::get("lander_b_used") && level flag::get("lander_c_used") && level flag::get("launch_activated")))
        wait 0.1;
    S("Rocket ^2Refueled");
}

LaunchRocket() //made by cf4
{
    if(!level flag::get("lander_a_used") || !level flag::get("lander_b_used") || !level flag::get("lander_c_used") || !level flag::get("launch_activated"))
        return S("^1ERROR: ^7Rocket Must Be Refueled First");
    
    trig = GetEnt("trig_launch_rocket", "targetname");
    
    if(level flag::get("launch_complete") || !isDefined(trig))
        return S("^1ERROR: ^7Rocket Has Already Been Launched");

    if(isDefined(trig))
        trig notify("trigger", self);
    
    while(!level flag::get("launch_complete"))
        wait 0.1;

    S("Rocket has been ^2Launched");
}

CompleteTimeClock() //made by CF4
{
    if(!level flag::get("launch_complete"))
        return S("^1ERROR: ^7Rocket Must Be Launched First");

    if(level flag::get("pressure_sustained"))
        return S("^1ERROR: ^7Time Clock Already Completed");


    level flag::set("pressure_sustained");
    
    foreach(model in GetEntArray("script_model", "classname"))
    {
        if(model.model == "p7_zm_kin_clock_second_hand")
            timer_hand = model;
        
        if(model.model == "p7_zm_tra_wall_clock")
            clock = model;
    }

    if(isDefined(clock))
        clock delete();
    
    if(isDefined(timer_hand))
        timer_hand delete();
    
    while(!level flag::get("pressure_sustained"))
        wait 0.1;
    
    level thread activate_casimir_light(3);
    S("TimeClock ^2Completed");
}