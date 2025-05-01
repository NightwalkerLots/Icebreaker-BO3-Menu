ice_add_bot_player() {
    bot = AddTestClient();
    Weapon = GetWeapon("ar_damage_upgraded");
    //SetDvar("bot_difficulty","3");
    //SetDvar("player_meleeRangeDefault","24");
    wait 1;
    foreach( bot in level.players )
    {
        if(!bot IsTestClient())
            continue;
        if(bot.ice_isbot == 1)
            continue;
        RespawnPlayer(bot);
        ClientGivePerk(bot, "specialty_quickrevive");
        bot thread ice_custom_damage(bot, 999999);
        bot thread ice_protection_toggles(bot, "melee", "killaura");
        wait 1;
        bot EnableInvulnerability();
        bot zm_weapons::weapon_give(GetWeapon("bowie_knife"));
        wait 0.1;
        bot zm_weapons::weapon_give(Weapon);
        bot SwitchToWeapon(Weapon);
        bot.ice_isbot = 1;
        wait 1.5;
        bot thread ice_BotRevive_Listener(bot); //on by default
    }
    return bot;
}

AutoReplacePlayers_toggle( ) { // logic handled/triggered by the player disconnect overide in main.gsc 
    if( !isDefined( level.ice_autoreplaceplayers ) ) {
        level.ice_autoreplaceplayers = true;
        S("Players Auto-Replaced by Bots ^2ON");
    } else {
        level.ice_autoreplaceplayers = undefined;
        S("Players Auto-Replaced by Bots ^1OFF");
    }
}

ice_bot_revive_loop(bot, player) {
    bot.is_reviving_player = true;
    while(bot.is_reviving_player == true) {
        wait 0.025;
        if( !player laststand::player_is_in_laststand() ) {
            S(bot.name + " revived " + player.name);
            bot.is_reviving_player = undefined;
            return;
        }
        Kill_Aura_Callback(bot);
        bot bot::revive_player(player);
        bot.ice_iscamping = undefined;
    }
}

ice_BotRevive_Listener(bot) { //overides all bot behavior
    while(1) {
        wait 0.025;
        bot EnableInvulnerability();
        bot setweaponammostock( bot getcurrentweapon(), 9999);
        bot.health = 999;
        foreach(i in level.players) {
            if(i laststand::player_is_in_laststand()) {
                if(!isDefined(bot.is_reviving_player)) {
                    ice_bot_revive_loop(bot, i);
                }
            } else {
                if(isDefined(bot.custom_hunt_goal) && bot.ice_bot_hunting == true) {
                    if( isDefined(level.ice_bot_folower) || bot.is_reviving_player == true ) {} else {
                        if( level.active_powerups.size >= 1 && isDefined(level.active_powerups)) {
                            ice_bot_pathto_powerup(bot);
                        } else {
                            bot BotSetGoal(bot.custom_hunt_goal, 20);
                        }
                    }
                }
            }
        }
    }
}

ice_MoveBot_toPOS(bot, player, distance = 200) {
    posb = bot.origin;
    posp = player.origin;

    if(!isDefined(bot)) return;
    if(bot CanPath(posb, posp)) {
        bot BotSetGoal(posp, distance);
        player iPrintLnBold(bot.name + " is pathing to you...");
    } else {
        player SD("Bot Could Not find Path");
    }
}

ice_BotFollow_Player(player = self, distance = 80000) {
    if(!isDefined(player.ice_botgoal)) {
        SR("Making Player Bot Goal");
        wait 0.025;
        foreach(i in level.players) {
            i.ice_botgoal = undefined;
        }
        thread ice_bot_BotStopFollowing_DebugFunc();
        foreach( p in level.players ) {
            ice_Bot_StopCurrent_Activity(p);
        }
        wait 0.5;
        level.ice_bot_folower = player;
        player.ice_botgoal = true;
        S(player.name + " is now followed by bots");

        level endon("Clear_Bot_Follow_Goal");
        while(isDefined(level.ice_bot_folower)) {
            if(!isDefined(level.ice_bot_folower)) return;
            if(player laststand::player_is_in_laststand()) {} else {
                foreach(bot in level.players) {
                    if(!bot IsTestClient()) continue;
                    if(isDefined(bot.is_reviving_player)) return;
                    stray_distance = distancesquared(player.origin, bot.origin);
                    if(stray_distance > distance) {
                        ice_MoveBot_toPOS(bot, player);
                    }
                }
            }
            wait 5;
        }
    }
    else {
        player.ice_botgoal = undefined;
        level.ice_bot_folower = undefined;
        level notify("Clear_Bot_Follow_Goal");
        S("Bots No Longer Follow " + player.name);
    }
}

ice_BotHunting_Callback(bot) {
    if(!isDefined(bot.ice_bot_hunting)) return;
    if(!isDefined(bot)) return;
    if( level.ice_on_default_map == true ) {
        ice_ChooseHuntOrigin(bot);
    } else {
        ice_ChooseHuntOrigin_2(bot);
    }
}

ice_ChooseHuntOrigin_2(bot) {
    wait 0.025;
    if(!isDefined(bot.ice_bot_hunting)) return;
    self SD("M2 Bot is searching...");
    r = RandomInt(3);
    //spawns = struct::get_array("player_respawn_point", "targetname");
    perk_random = getentarray("perk_random_machine", "targetname");
    perks = getentarray("zombie_vending", "targetname"); 

    if(r == 0) { poi = perks; }
    if(r == 1) { poi = perk_random; }
    if(r == 2) { poi = perks; }

    //iPrintLnBold("R : ^1" + r);
    zone1 = zm_zonemgr::get_zone_from_position(bot.origin + vectorscale((0, 0, 1), 32), 0);
    zone2 = level.zones[zone1];
    outcomes = [];

    foreach(custon_origin in poi)
	{
		if(zm_utility::is_point_inside_enabled_zone(custon_origin.origin, zone2))
		{
			outcomes[outcomes.size] = custon_origin;
		}
	}
    //outcome_random = array::random(outcomes);
    outcome_random = outcomes[RandomInt(outcomes.size)];
    //t = outcome_random.trigger;
    //outcome_random_target = struct::get_array(outcome_random.target, "targetname");
    d_pos = GetClosestPointOnNavMesh(outcome_random.origin, 300, 100);
    distance = DistanceSquared(bot.origin, d_pos);
    self SetOrigin(d_pos);

    if(bot CanPath(bot.origin, d_pos)) {
        if( (distance / 1000 ) <= 20 ) {
            ice_BotHunting_Callback(bot);
            return;
        }
         else {
            if( zm_utility::is_point_inside_enabled_zone(d_pos) ) {
                
                bot.custom_hunt_goal = d_pos;
                SD(bot.name + " ^2Bot Chose Custom Origin");
                return;
            } else {
                ice_BotHunting_Callback(bot);
            }
        }
    } else { 
        ice_BotHunting_Callback(bot);
    }
}

ice_ChooseHuntOrigin(bot) {
    wait 0.025;
    if(!isDefined(bot.ice_bot_hunting)) return;
    self SD("M1 Bot is searching...");
    var_a6abcc5d = zm_zonemgr::get_zone_from_position(bot.origin + vectorscale((0, 0, 1), 32), 0);
    var_c30975d2 = level.zones[var_a6abcc5d];
    var_97786609 = struct::get_array("player_respawn_point", "targetname");
    var_bbf77908 = [];
    foreach(custon_origin in var_97786609)
	{
		if(zm_utility::is_point_inside_enabled_zone(custon_origin.origin, var_c30975d2))
		{
			var_bbf77908[var_bbf77908.size] = custon_origin;
		}
	}
    var_90551969 = array::random(var_bbf77908);
	var_46b9bbf8 = struct::get_array(var_90551969.target, "targetname");
    foreach(var_dbd59eb2 in var_46b9bbf8)
    {
        n_script_int = bot getentitynumber() + 1;
        if(var_dbd59eb2.script_int == n_script_int)
        {
            custon_origin = var_dbd59eb2;
        }
    }
    i = custon_origin.origin;
    distance = DistanceSquared(bot.origin, i);
    if(bot CanPath(bot.origin, i)) {
        if( (distance / 1000 ) <= 20 ) {
            ice_BotHunting_Callback(bot);
        } else {
            if( TestSpawnPoint(i) && zm_utility::is_point_inside_enabled_zone(i) ) {
                
                bot.custom_hunt_goal = i;
                SD(bot.name + " ^2Bot Chose Custom Origin");
                return;
            } else {
                ice_BotHunting_Callback(bot);
            }
        }
    } else { 
        ice_BotHunting_Callback(bot);
    }
}

icebot_buydoor_callback(bot) {	//doesn't fukin work
    if( !isDefined(level.ice_dtargets) ) {
        doors1 = getEntArray("zombie_door","targetname");
        doors2 = getEntArray("zombie_debris","targetname");
        doors3 = getEntArray("zombie_airlock_buy","targetname");
        doors4 = arrayCombine(doors1, doors2, true, true);
        level.ice_dtargets = arrayCombine(doors3, doors4, true, false);

        foreach( i in level.ice_dtargets ) {
            if( i.zombie_cost < 10 ) {
                removeFromArray( level.ice_dtargets, i);
            }
        }
    }

    

    nearDoor = arrayGetClosest(bot.origin + (0,0,60), level.ice_dtargets);
    d_pos = GetClosestPointOnNavMesh(nearDoor.origin, 64, 2);
    //nearDoor.zombie_cost > bot.score || 
    if( !isDefined(nearDoor) || nearDoor._door_open == true || level.ice_dtargets.size < 1) { 
        S(bot.name + "^1! ^7Door Skipped");
        return; 
    } 
    //bot bot::approach_goal_trigger(d_pos);
    //self SetOrigin(d_pos);
    S(bot.name + " Pathing to door");
    if( bot CanPath(bot.origin, d_pos) ) {
        SD("bot has path");
        bot botsetgoal(d_pos, 64);
    }
}

ice_BotHunt(bot) {
    ice_Bot_StopCurrent_Activity(bot);
    if(!isDefined(bot.ice_bot_hunting)) {
        bot.ice_bot_hunting = true;
        S(bot.name + " set to hunt");
        bot thread bot::wait_bot_path_failed_loop(); //bugs tf out on kino's theater stairs
        while(bot.ice_bot_hunting == true) {
            if(!isDefined(bot.ice_bot_hunting)) return;
            SD("Bot is Choosing Custon Origin");
            if( level.active_powerups.size >= 1 && isDefined(level.active_powerups)) {
                ice_bot_pathto_powerup(bot);
                //S("Bot is pathing to a ^2Power UP");
            } else {
                ice_BotHunting_Callback(bot);
            }
            wait 15;
        }
    } else {
        bot.custom_hunt_goal = undefined;
        bot.ice_bot_hunting = undefined;
        S(bot.name + " no longer hunting");
    }
}

ice_bot_camp(bot) {
    ice_Bot_StopCurrent_Activity(bot);
    if(!isDefined(bot.ice_iscamping)) {
        bot.ice_iscamping = true;
        S(bot.name + " is now camping");
        while(isDefined(bot.ice_iscamping)) {
            if(!isDefined(bot.ice_iscamping)) return;
            if(bot.is_reviving_player == true) { continue; } 
            else {
                if(!isDefined(bot.is_reviving_player)) {
                    bot thread bot::camp();
                    wait 0.025;
                }
            }
        }
    }
}

ice_bot_pathto_powerup(bot) {   
    if(bot.is_reviving_player == true) return;
    if( level.active_powerups.size >= 1 && isDefined(level.active_powerups)) {
        p_target = ArrayGetClosest(bot.origin, level.active_powerups);
        wait 0.1;
        ice_MoveBot_toPOS(bot, p_target, 0);
        SD("Bot is pathing to power up");
    } else { SD("No Current Powerups"); }
}

ice_Bot_StopCurrent_Activity(bot) {
    ice_bot_BotStopFollowing_DebugFunc();
    bot.custom_hunt_goal = undefined;
    bot.ice_bot_hunting = undefined;
    bot.ice_iscamping = undefined;
}

ice_BotTestFire(bot) {
    bot bottapbutton(0);
}

ice_bot_BotStopFollowing_DebugFunc() {
    level.ice_bot_folower = undefined;
    level notify("Clear_Bot_Follow_Goal");
}

zbot_remove(  ) // made by serious - Modified by Nightwalker
{
    level.ice_bot_folower = undefined;
    foreach( bot in level.players )
    {
        if( isDefined( bot.ice_botgoal ) ) {
            bot.ice_botgoal = undefined;
        }
        if(bot IsTestClient()) {
            bot.ice_unfair_aimbot = undefined;
            bot.is_reviving_player = undefined;
            bot.custom_hunt_goal = undefined;
            bot.ice_bot_hunting = undefined;
            bot.ice_iscamping = undefined;
            ice_Bot_StopCurrent_Activity(bot);
            wait 0.25;
            bot [[level.onbotremove]]();
            bot botdropclient();
        }
        wait 1.5;
    }
    S("All bots ^2Removed");
}