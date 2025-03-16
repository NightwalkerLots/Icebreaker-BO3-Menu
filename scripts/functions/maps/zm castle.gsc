// Misc Map Options

ice_castle_lowgrav() {
    
    if( level.script == "zm_irondragon" ) //good map btw
        return S("^1ERROR: ^7May not work for this map");
    if( !isDefined( level.ice_castle_lowgrav ) ) {
        level.ice_castle_lowgrav = true;
        S("Low Gravity Mode ^2Enabled");
        level endon("end_game");
        while( isDefined( level.ice_castle_lowgrav ) ) {
            if( !isDefined( level.ice_castle_lowgrav ) ) return;
            
            level clientfield::set("snd_low_gravity_state", 2);
            level clientfield::set("sndUEB", 0);
            level flag::clear("low_grav_countdown");
	        level flag::set("low_grav_on");
            setdvar("doublejump_enabled", 1);
            setdvar("playerEnergy_enabled", 1);
            setdvar("wallrun_enabled", 1);
            wait 5;
        }
    } else{ 
        level.ice_castle_lowgrav = undefined;
        setdvar("doublejump_enabled", 0);
        setdvar("playerEnergy_enabled", 0);
		level clientfield::set("snd_low_gravity_state", 1);
		level clientfield::set("sndUEB", 1);
	    level flag::clear("low_grav_on");
        setdvar("wallrun_enabled", 0);
        S("Low Gravity Mode ^1Disabled");
    }
}


// Dragon Shit

FeedDragons() //made by CF4 - Modified by Nightwalker
{
    if(level flag::get("soul_catchers_charged"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.FeedingDragons))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");

    if( !isDefined( level.soul_catchers ) )
        return S("^1ERROR: ^7May not work for this map");

    //if( level.script == "zm_irondragon" ) 
        //return S("^1ERROR: ^7May not work for this map");

    level.FeedingDragons = true;
	//var_14ea0734 = struct::get("base_bow_pickup_struct", "targetname");

    foreach(catcher in level.soul_catchers){
        catcher thread FeedDragon(self);
    }
    
    while(!level flag::get("soul_catchers_charged"))
        wait 0.1;


    //level notify("hash_1deaef05");
    //var_14ea0734 function_bb60c970();
    //level flag::set("ee_start_done");
    //level flag::set("wolf_howl_spawned");
    //level flag::set("elemental_storm_spawned");
    //level flag::set("demon_gate_spawned");
    //level flag::set("rune_prison_spawned");
    S("All Dragons ^2Fed");
}

ice_soul_catcher() 
{
	self.is_charged = 0;
    self.var_98730ffa = 8;
    wait 8;
	while(true)
	{
		if(self.var_98730ffa >= 8)
		{
			level.n_soul_catchers_charged++;
			self.is_charged = 1;
			self notify("fully_charged");
			break;
		}
		wait(0.05);
	}
	if(level.n_soul_catchers_charged == 1)
	{
		self thread function_54af3e05();
	}
	else if(level.n_soul_catchers_charged >= level.soul_catchers.size)
	{
		level flag::set("soul_catchers_charged");
		self thread function_b7dd8bb3();
	}
}

FeedDragon(player = self) //made by CF4 - Modified by Nightwalker
{
    self notify("first_zombie_killed_in_zone", player);
    
    wait GetAnimLength("rtrg_o_zm_dlc1_dragonhead_intro");
    
    for(b = 0; b < 8; b++)
    {
        self.var_98730ffa++;
        self.var_dc72b72b++;
        wait 0.01;
    }
    wait 0.1;
    level notify("hash_af77a804");
}

function_54af3e05() {}
function_b7dd8bb3() {}
function_bb60c970()
{
    foreach(e_player in level.players)
	{
		e_player clientfield::set_to_player("bow_pickup_fx", 0);
	}
	s_unitrigger = spawnstruct();
	s_unitrigger.origin = self.origin;
	s_unitrigger.angles = self.angles;
	s_unitrigger.script_unitrigger_type = "unitrigger_radius_use";
	s_unitrigger.radius = 100;
	s_unitrigger.cursor_hint = "HINT_NOICON";
	s_unitrigger.require_look_at = 1;
	self.var_67b5dd94 = s_unitrigger;
}

// Most functions are from CF4's Apparition Menu  
// Ported / Modified to work for this menu and double up as options for The Iron Dragon custom map

// WolfBow Shit

wolf_painting_func() {
    if( level.script == "zm_castle" ) { ice_castle_painting_flags(); }
    if( level.script == "zm_irondragon" ) { ice_irondragon_painting_flags(); }
}

ice_irondragon_painting_flags( ) {
    if( isDefined( level.ice_wolfpaintings ) ) { S("^1! ^7Wolf Paintings already done"); }
    thread SR("Completing Wolf Paintings...");
    struct1 = GetEnt("wolf_howl_painting1", "targetname");
    struct2 = GetEnt("wolf_howl_painting2", "targetname");
    struct3 = GetEnt("wolf_howl_painting3", "targetname");
    struct4 = GetEnt("wolf_howl_painting4", "targetname");
    paintings = array( struct1, struct2, struct3, struct4  );

    magicBullet( GetWeapon( "elemental_bow" ), struct1.origin, struct1.origin );
    wait 0.3;
    level.var_3eb44809 = 1;
    level.var_9bb4b51c = 1;
    level.var_bd72592b = 1;
	level.var_f80aeba6 = 1;
    wait 0.3;
    foreach( p in paintings ) {
        p notify("trigger", self);
        wait 0.3;
    }
    S("All paintings ^2Done");
    level.ice_wolfpaintings = 1;
}

ice_castle_painting_flags( player = self ) {
    if( level flag::get("wolf_howl_paintings") ) return S("^1! ^7Paintings Already Done");
    if( isDefined( level.ice_paintings_done ) ) return S("^1! ^7Paintings in Progress");

    level.ice_paintings_done = true;
    self givewonder("elemental_bow");
    ice_SetOrigin( player, ( -1160.7, 2897.8, 280.2 ) );
    level endon("wolf_howl_paintings");
    //level flag::set("wolf_howl_paintings");
    while( !level flag::get("wolf_howl_paintings") ) {
        ice_painting_flags_1();
        if( level flag::get("wolf_howl_paintings") ) return S("All Paintings ^2Done");
        wait 0.1;
    }
    S("All Paintings ^2Done");
}

ice_painting_flags_1() {
    //S("Attempt Ran");
    var_18f50dca = struct::get_array("aq_wh_painting_struct", "script_noteworthy");
	var_18f50dca = array::randomize(var_18f50dca);
    foreach( i in var_18f50dca ) {
        //if( i != level.var_f1193c94 ) continue;
        i.var_67b5dd94 notify("trigger", level.players[0]);
        i.var_b5b31795 clientfield::set("painting_symbol_reveal", 1);
    }
    if( level flag::get("wolf_howl_paintings") ) return S("All Paintings ^2Done");
}

wolf_shrine_func() {
    if( level.script == "zm_castle" ) { Ice_WolfShootShrine(); }
    if( level.script == "zm_irondragon" ) { ice_irondragon_wolfshrine(); }
}

ice_irondragon_wolfshrine() {
    if( isDefined( level.ice_wolfshrine ) ) { return S("^1! ^7Wolf Shrine already done"); }
    thread SR( "Completing Wolf Shrine Step..." );
    e_model = GetEnt("wolf_howl_skull_model", "script_noteworthy");
    e_model notify("trigger", self);
    magicBullet( GetWeapon( "elemental_bow" ), e_model.origin, e_model.origin );
    wait 7;
	level.var_e8be345b = 1;
    skull = GetEntArray("key_door_wolf_howl_skull", "targetname");
    foreach( s in skull ) {
        s notify("trigger", self);
    }
    level.ice_wolfshrine = 1;
    S("Wolf Shine ^2Completed");
    wait 1;
    level.var_f05de42c = 1;
    level.var_478b09cf = 1;
    placement = GetEntArray("key_door_wolf_howl_skull_place", "targetname");
    placement notify("trigger", self);
    level.var_bf6a3068 = 1;
    S("Wolf Shovel ^2Collected");
    wait 3;
    grave = GetEntArray("key_door_wolf_howl_grave", "targetname");
    foreach( g in grave ) {
        g notify("trigger", self);
    }
    level.var_a2bde937 = 1;
    level.var_d372e700 = 1;
    key = GetEnt("wolf_howl_quest_soul", "targetname");
    wait 0.4;
    key notify("trigger", self);
    wait 0.2;
    level.var_125d500b = 1;
    level.var_3ed5214e = 1;
    S("Wolf Arrow ^2Completed");
}

Ice_WolfShootShrine()
{
    if( isDefined( level.ice_skull_collected ) ) return S("^1! ^7Skull already collected");
    if( !level flag::get("wolf_howl_paintings") ) return S("^1! ^7Paintings not done yet");
    if( level.script == "zm_irondragon" ) return S("^1! ^7May not work for this map");
    if(level.var_52978d72 != self) level.var_52978d72 = self;
    shrine = GetEnt("aq_wh_skull_shrine_trig", "targetname");
    self notify("projectile_impact", GetWeapon("elemental_bow"), (5334.59, -1685.42, -1247.15), 0, undefined, (-0.817539, -0.298289, 0.492599));
    skull = GetEnt("wolf_skull_roll_down", "targetname");
    wait 0.1;
    while(!IsDefined(skull.var_67b5dd94)) wait 0.05;
    wait 1;
    skull.var_67b5dd94 notify("trigger", self);
    level.ice_skull_collected = true;
    S("Dog Skull ^2Collected");
}

Ice_WolfEscortWolf()
{
    if( level flag::get("wolf_howl_escort") ) return S("^1! ^7Wolf Escort Already Completed");
    while(IsDefined(GetEnt("wolf_skull_roll_down", "targetname"))) wait 0.1;
    if(level.var_52978d72 != self) level.var_52978d72 = self;
    wait 1;
    skull = GetEnt("aq_wh_skadi_skull", "targetname");
    skull.var_67b5dd94 notify("trigger", self);
    wait 0.1;
    level notify("hash_e168806b");
    level flag::set("wolf_howl_escort");
    S("Wolf Escort ^2Completed");
}

Ice_WolfForgeArrow()
{
    if( !level flag::get("wolf_howl_escort") ) return S("^1! ^7Wolf Escort Not Yet Completed");
    if( isDefined( level.ice_wolf_arrow_forged ) ) return S("^1! ^7Arrow Already Forged");
    SR("Forging Arrow");
    wait 15;
    S("Now Forging Arrow");
    if(level.var_52978d72 != self) level.var_52978d72 = self;
    level notify("stop_skip_scene");
    damage_trig = GetEnt("aq_wh_burial_chamber_damage_trig", "targetname");
    self.var_374fd3ef = 1;
    damage_trig notify("damage", 1, self, (-7.44025, 13.5862, 21.2339), (478.44, 2314.41, 441.766), "MOD_EXPLOSIVE", "", "", "", GetWeapon("elemental_bow"));
    wait 3;
    arrow = struct::get("quest_reforge_wolf_howl", "targetname");
    arrow.var_67b5dd94 notify("trigger", self);
    while(!IsDefined(arrow.var_67b5dd94)) wait 0.05;
    wait 4;
    arrow.var_67b5dd94 notify("trigger", self);
    wait 3;
    arrow.var_67b5dd94 notify("trigger", self);
    wait 3;
    arrow.var_67b5dd94 notify("trigger", self);
    level.ice_wolf_arrow_forged = true;
    S("Wolf Arrow ^2Forged");
}

Ice_WolfBuildBow()
{
    soulbox = struct::get("upgraded_bow_struct_wolf_howl", "targetname");
    while(!IsDefined(soulbox.var_67b5dd94)) wait 0.05;
    if(level.var_52978d72 != self) level.var_52978d72 = self;
    soulbox.var_67b5dd94 notify("trigger", self);
    level flag::set("wolf_howl_upgraded");
    wait 4;
    soulbox.var_67b5dd94 notify("trigger", self);
    wait 4;
    soulbox.var_67b5dd94 notify("trigger", self);
    S("Wolf Bow ^2Built");
}


// functions from zomboss


InitFireBow()
{
    if(isDefined(level.var_714fae39))
        return;
    
    if(isDefined(level.InitFireBow))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.InitFireBow = true;
    


    clock = GetEnt("aq_rp_clock_wall_trig", "targetname");

    if(isDefined(clock))
        MagicBullet(GetWeapon("elemental_bow"), clock.origin, clock.origin + (0, 5, 0), self);

    while(!isDefined(level.var_714fae39) || !level.var_714fae39)
        wait 0.1;
        
       
        


}

MagmaRock()
{
    if(isDefined(level.MagmaRock))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    if(level flag::get("rune_prison_obelisk"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    level.MagmaRock = true;
    


    level flag::set("rune_prison_obelisk_magma_enabled");

    wait 0.1;

    rock = GetEnt("aq_rp_obelisk_magma_trig", "targetname");

    if(isDefined(rock))
        MagicBullet(GetWeapon("elemental_bow"), rock.origin, rock.origin + (0, 5, 0), level.var_c62829c7);
    
    while(!level flag::get("rune_prison_obelisk"))
        wait 0.1;
    
    wait 9;

    level.MagmaRock = undefined;
}

RunicCircles()
{
    if(!level flag::get("rune_prison_obelisk"))
        return S("^1ERROR: ^7Magma Rock Step Must Be Completed First");
    
    if(isDefined(level.MagmaRock))
        return S("^1ERROR: ^7Magma Rock Is Still Being Completed");
    
    if(AllRunicCirclesCharged())
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.ChargingCircles))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.ChargingCircles = true;
    


    level.var_c62829c7.var_122a2dda = true;

    wait 1;

    circles = GetEntArray("aq_rp_runic_circle_volume",
"script_noteworthy");

    if(isDefined(circles))
    {
        for(a = 0; a < circles.size; a++)
        {
            if(!isDefined(circles[a]) || circles[a] flag::get("runic_circle_activated"))
                continue;
            
            cirTarget = GetEnt(circles[a].target + "_trig", "targetname");

            if(isDefined(cirTarget))
                MagicBullet(GetWeapon("elemental_bow"), cirTarget.origin, cirTarget.origin, level.var_c62829c7);
            
            wait 0.05;
        }
    }

    wait 1;

    level.var_c62829c7.var_122a2dda = false;

    array::thread_all(circles, ::ChargeRunicCircle);

    while(!AllRunicCirclesCharged())
        wait 0.1;
    


    wait 3;

    level.ChargingCircles = undefined; //Allows buffer time between this, and the next step.
    

}

ChargeRunicCircle()
{
    if(!isDefined(self) || self flag::get("runic_circle_charged"))
        return;
    
    while(!self flag::get("runic_circle_activated"))
        wait 0.1;
    
    while(!self flag::get("runic_circle_charged"))
    {
        self notify("killed");

        wait 0.1;
    }

}

AllRunicCirclesCharged()
{
    circles = GetEntArray("aq_rp_runic_circle_volume", "script_noteworthy");

    if(isDefined(circles))
    {
        for(a = 0; a < circles.size; a++)
        {
            if(!isDefined(circles[a]))
                continue;
            
            if(!circles[a] flag::get("runic_circle_activated") || !circles[a] flag::get("runic_circle_charged"))
                return false;
        }
    }

    return true;
    

}

ClockFireplaceStep()
{
    if(!AllRunicCirclesCharged() || isDefined(level.ChargingCircles))
        return S("^1ERROR: ^7Runic Circles Must Be Activated & Charged First");
    
    if(IsClockFireplaceComplete())
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.ClockFireplaceStep))
        return self
iPrintlnBold("^1ERROR: ^7This Step Is Currently Being Completed");

    level.ClockFireplaceStep = true;
    


    clock = struct::get("aq_rp_clock_use_struct", "targetname");
    clock.var_67b5dd94 notify("trigger", level.var_c62829c7);

    while(!isDefined(level.var_2e55cb98))
        wait 0.1;

    level.var_2e55cb98.origin = level.var_c62829c7.origin;
    level.var_2e55cb98 LinkTo(level.var_c62829c7.origin, "j_mainroot");

    wait 0.5;

    target = GetEnt(level.var_2e55cb98.var_336f1366.target, "targetname");
    firePlace = LocateFireplace(); //Need to find the fireplace before this part of the step is completed

    if(isDefined(target))
        for(a = 0; a < 2; a++) //Target must be hit twice
        {
            MagicBullet(GetWeapon("elemental_bow"), target.origin, target.origin + (0, 5, 0), level.var_c62829c7);

            wait 0.1;
        }

    if(isDefined(firePlace))
        firePlace.var_67b5dd94 notify("trigger", level.var_c62829c7);

    while(!IsClockFireplaceComplete())
        wait 0.1;
    

}

LocateFireplace()
{
    circles = GetEntArray("aq_rp_runic_circle_volume", "script_noteworthy");
    firePlaces = struct::get_array("aq_rp_fireplace_struct", "targetname");

    //By this point, only one runic circle should still be defined.
    //But, we're still gonna scan through just to be sure.

    if(isDefined(circles))
    {
        for(a = 0; a < circles.size; a++)
        {
            if(!isDefined(circles[a]))
                continue;
            
            for(b = 0; b < firePlaces.size; b++)
                if(circles[a].script_label == firePlaces[b].script_noteworthy)
                    return firePlaces[b];
        }
    }
     IsClockFireplaceComplete();       
}

IsClockFireplaceComplete()
{
    magmaBall = GetEnt("aq_rp_magma_ball_tag", "targetname");

    if(level flag::get("rune_prison_golf") && magmaBall flag::get("magma_ball_move_done"))
        return true;
    
   
return false;
    CollectRepairedFireArrows();
}

CollectRepairedFireArrows()
{
    if(level flag::get("rune_prison_repaired"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(!IsClockFireplaceComplete())
        return S("^1ERROR: ^7The Fireplace Step Must Be Completed First");
    
    if(isDefined(level.CollectRepairedFireArrows))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");

    level.CollectRepairedFireArrows = true;


    
    MagmaBall = struct::get("quest_reforge_rune_prison", "targetname");

    if(isDefined(MagmaBall))
        MagmaBall.var_67b5dd94 notify("trigger", level.var_c62829c7);

    level waittill(#"hash_79d94608");

    wait 3;

    if(isDefined(MagmaBall))
        MagmaBall.var_67b5dd94 notify("trigger", level.var_c62829c7);
    
    while(!level flag::get("rune_prison_repaired"))
        wait 0.1;
    

}
    
 InitLightningBow()
{
    trig = GetEnt("aq_es_weather_vane_trig", "targetname");

    if(!isDefined(trig))
        return;

    if(isDefined(level.InitLightningBow))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.InitLightningBow = true;
    


    if(isDefined(trig))
        MagicBullet(GetWeapon("elemental_bow"), trig.origin, trig.origin + (0, 0, 5), self);

    while(isDefined(trig))
        wait 0.1;
        
        


}

LightningBeacons()
{
    if(AreBeaconsLit())
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.LightningBeacons))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.LightningBeacons = true;



    beacons = GetEntArray("aq_es_beacon_trig", "script_noteworthy");

    for(a = 0; a < beacons.size; a++)
    {
        if(!isDefined(beacons[a]))
            continue;
        
       
MagicBullet(GetWeapon("elemental_bow"), beacons[a].origin + (0, 0, 5), beacons[a].origin, level.var_f8d1dc16);

        wait 0.1;
    }

    while(!AreBeaconsLit())
        wait 0.1;


}

AreBeaconsLit()
{
    beacons = GetEntArray("aq_es_beacon_trig", "script_noteworthy");

    for(a = 0; a < beacons.size; a++)
    {
        if(!isDefined(beacons[a]))
            continue;
        
        s_beacon = struct::get(beacons[a].target);
        
        if(!s_beacon.var_41f52afd clientfield::get("beacon_fx"))
            return false;
    }

    return true;

}

LightningWallrun()
{
    if(level flag::get("elemental_storm_wallrun"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.LightningWallrun))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    if(!AreBeaconsLit())
        return S("^1ERROR: ^7Beacons Must Be Lit First");
    
    level.LightningWallrun = true;



    trigs = GetEntArray("aq_es_wallrun_trigger", "targetname");

    for(a = 0; a < trigs.size; a++)
    {
        if(!isDefined(trigs[a]) || level.var_f8d1dc16.var_a4f04654 >= 4)
            continue;
        
        trigs[a] notify("trigger", level.var_f8d1dc16);
    }

    while(!level flag::get("elemental_storm_wallrun"))
        wait 0.1;


}

LightningChargeBeacons()
{
    if(LightningBeaconsCharged())
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.LightningChargeBeacons))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    if(!level flag::get("elemental_storm_wallrun"))
        return S("^1ERROR: ^7Wallrun Step Must Be Completed First");
    
    level.LightningChargeBeacons = true;



    if(!level flag::get("elemental_storm_batteries"))
    {
        beacons = GetEntArray("aq_es_battery_volume",
"script_noteworthy");

        for(a = 0; a < beacons.size; a++)
        {
            if(!isDefined(beacons[a]))
                continue;
            
            while(!isDefined(beacons[a].b_activated) || !beacons[a].b_activated)
            {
                beacons[a] notify("killed");

                wait 0.1;
            }

            wait 0.1;
        }

        level.var_f8d1dc16 thread LightningMissileCharger();
    }


    bTrigs = GetEntArray("aq_es_beacon_trig", "script_noteworthy");

    for(a = 0; a < bTrigs.size; a++)
    {
        if(!isDefined(bTrigs[a]) || isDefined(bTrigs[a].var_d5d05f50) && bTrigs[a].var_d5d05f50)
            continue;
        
        MagicBullet(GetWeapon("elemental_bow"), bTrigs[a].origin + (0, 0, 500), bTrigs[a].origin, level.var_f8d1dc16);

        wait 0.1;
    }

    while(!LightningBeaconsCharged())
        wait 0.1;
    

}

LightningMissileCharger()
{
    used = [];

    while(!LightningBeaconsCharged())
    {
        self waittill("missile_fire", projectile, weapon);

        chosen = undefined;
        charged = GetEntArray("aq_es_battery_volume_charged", "script_noteworthy");

        for(a = 0; a < charged.size; a++)
        {
            if(!isDefined(charged[a]) || isInArray(used, a) || isDefined(chosen))
                continue;
            
            chosen = true;
            used[used.size] = a;
            projectile.var_8f88d1fd = charged[a];
            level.var_f8d1dc16.var_55301590 = charged[a];
        }

        projectile.var_e4594d27 = true;
    }

}

LightningBeaconsCharged()
{
    return (level flag::get("elemental_storm_batteries") && level flag::get("elemental_storm_beacons_charged"));
    ChargeLightningArrows();
}

ChargeLightningArrows()
{
    if(level flag::get("elemental_storm_repaired"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.ChargeLightningArrows))
       
return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    if(!LightningBeaconsCharged())
        return S("^1ERROR: ^7Urns Must Filled & Beacons Need To Be Charged First");

    level.ChargeLightningArrows = true;



    storm = struct::get("quest_reforge_elemental_storm");

    if(isDefined(storm))
        storm.var_67b5dd94 notify("trigger", level.var_f8d1dc16);

    wait 18;

    if(isDefined(storm))
        storm.var_67b5dd94 notify("trigger", level.var_f8d1dc16);

    while(!level flag::get("elemental_storm_repaired"))
        wait 0.1;
    

}

 InitVoidBow()
{
    if(IsDemonSymbolDestroyed())
        return;
    
    if(isDefined(level.InitVoidBow))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.InitVoidBow = true;



    symbol = GetEnt("aq_dg_gatehouse_symbol_trig", "targetname");

    if(isDefined(symbol))
        MagicBullet(GetWeapon("elemental_bow"), symbol.origin, symbol.origin + (0, 0, 5), self);

    while(!IsDemonSymbolDestroyed())
        wait 0.1;


}

IsDemonSymbolDestroyed()
{
    return (level clientfield::get("quest_state_demon") > 0 || isDefined(level.InitVoidBow));

}

ReleaseDemonUrn()
{
    if(level flag::get("demon_gate_seal"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.ReleaseDemonUrn))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.ReleaseDemonUrn = true;



    level flag::set("demon_gate_seal"); //Hate doing it this way. But, nothing will get skipped over by doing it like this.

    wait 5;

    urn = struct::get("aq_dg_urn_struct", "targetname");
    urn.var_67b5dd94 notify("trigger", level.var_6e68c0d8);

    while(!level flag::get("demon_gate_seal"))
        wait 0.1;
    


    wait 3;

    level.ReleaseDemonUrn = undefined;

}

TriggerDemonFossils()
{
   
if(!level flag::get("demon_gate_seal") || level clientfield::get("quest_state_demon") < 2)
        return S("^1ERROR: ^7The Demon Urn Must Be Released First");
    
    if(IsAllFossilsTriggered())
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.TriggerDemonFossils))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.TriggerDemonFossils = true;



    fossils = GetEntArray("aq_dg_fossil", "script_noteworthy");

    for(a = 0; a < fossils.size; a++)
    {
        if(!isDefined(fossils[a]))
            continue;
        
        fossils[a].var_67b5dd94 notify("trigger", level.var_6e68c0d8);

        wait 0.1;
    }

    while(!IsAllFossilsTriggered())
        wait 0.1;
    

}

IsAllFossilsTriggered()
{
    fossils = GetEntArray("aq_dg_fossil", "script_noteworthy");

    if(isDefined(fossils) && fossils.size)
        return false;
    
    return true;

}

PickFossilis()
{
    fossils = GetEntArray("aq_dg_fossil", "script_noteworthy");
    for(a = 0; a < fossils.size; a++)
    {
        if(!isDefined(fossils[a]))
            continue;
        
        if(isDefined(fossils[a].var_67b5dd94))
        {
            fossils[a].var_67b5dd94 notify("trigger", level.var_6e68c0d8);
            wait 0.1;
            S("Fossil Picked Up");
        }
    }
}

FeedDemonUrn()
{
    if(!IsAllFossilsTriggered() || level clientfield::get("quest_state_demon") < 3)
        return S("^1ERROR: ^7All Fossil Heads Must Be Triggered First");
    
    if(level flag::get("demon_gate_crawlers"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.FeedDemonUrn))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");
    
    level.FeedDemonUrn = true;



    urnTrig = GetEnt("aq_dg_trophy_room_trig",
"targetname");

    if(isDefined(urnTrig))
        urnTrig notify("trigger", level.var_6e68c0d8);

    wait 0.1;

    urn = GetEnt("aq_dg_demonic_circle_volume", "targetname");

    while(urn.var_e1f456ae < 6)
    {
        SpawnSacrificedZombie();

        wait 0.5;
    }

    while(!level flag::get("demon_gate_crawlers"))
        wait 0.1;
    
    if(isDefined(level.EESpawnedZM) && level.EESpawnedZM.size)
    {
        for(a = 0; a < level.EESpawnedZM.size; a++)
        {
            if(!isDefined(level.EESpawnedZM[a]) || !IsAlive(level.EESpawnedZM[a]))
                continue;
            
            level.EESpawnedZM[a] Hide();
            level.EESpawnedZM[a] DoDamage(level.EESpawnedZM[a].health + 666, level.EESpawnedZM[a].origin);
        }
    }
    

}

VoidName()
{
    level flag::set("demon_gate_runes");
}

ReforgeVoidArrow()
{
    if(level flag::get("demon_gate_repaired"))
        return self S("^1ERROR: ^7Void Arrow Has Already Been Reforged");
    
    if(isDefined(level.ReforgingVoidArrow))
        return self S("^1ERROR: ^7Void Arrow Is Currently Being Reforged");
    
    // Wait for the animation to complete (adjust this time if needed)
    wait 3;

    // Trigger the arrow reforging
    var_605e43a9 = struct::get("quest_reforge_demon_gate", "targetname");
    if(isDefined(var_605e43a9) && isDefined(var_605e43a9.var_67b5dd94))
    {
        var_605e43a9.var_67b5dd94 notify("trigger", level.var_6e68c0d8);
    }

    // Wait for the reforging to complete
    while(!level flag::get("demon_gate_repaired"))
        wait 0.1;

    level.ReforgingVoidArrow = undefined;
    S("Void Arrow Reforged");
    
    wait 3;
    
    var_605e43a9 = struct::get("quest_reforge_demon_gate", "targetname");
    var_605e43a9.var_67b5dd94 notify("trigger", self);
    S("Void Arrow Picked Up");
}

wolfpainting()
{
    level flag::set("wolf_howl_paintings");
}

ShootShrine()
{
    shrine =
GetEnt("aq_wh_skull_shrine_trig", "targetname");
    self notify("projectile_impact", GetWeapon("elemental_bow"), (5334.59, -1685.42, -1247.15), 0, undefined, (-0.817539, -0.298289, 0.492599));
    skull = GetEnt("wolf_skull_roll_down", "targetname");
    wait 0.1;
    while(!IsDefined(skull.var_67b5dd94)) wait 0.05;
    wait 1;
    skull.var_67b5dd94 notify("trigger", self);
    S("Wolf Skull Picked Up");
         
   
}

    skipDigs()
    {
        level flag::set("wolf_howl_escort");
        S("Dig Piles Skipped");
    }

    buildledge()
    {
        if(level.var_52978d72 != self) level.var_52978d72 = self;
        level notify("stop_skip_scene");
        
        var_dddbfe51 = getent("aq_wh_burial_chamber_damage_trig", "targetname");
        level flag::set("ledge_built");
        
        self.var_374fd3ef = 1;    
        
         if(isDefined(var_dddbfe51))
        var_dddbfe51 notify("damage", 1, self, (-7.44025, 13.5862, 21.2339), (478.44, 2314.41, 441.766), "MOD_EXPLOSIVE", "", "", "", GetWeapon("elemental_bow"));
        
         wait 3;
         
         arrow = struct::get("quest_reforge_wolf_howl", "targetname");
         arrow.var_67b5dd94 notify("trigger", self);
         
         while(!IsDefined(arrow.var_67b5dd94)) wait 0.05;
         
         wait 4;
         
         arrow.var_67b5dd94 notify("trigger", self);
         
         wait 3;
         
         arrow.var_67b5dd94 notify("trigger", self);
         
         wait 3;
         
         arrow.var_67b5dd94 notify("trigger", self);
         S("Arrow Forged Complete");
         
    }
    
    RepairWolf()
    {
        soulbox = struct::get("upgraded_bow_struct_wolf_howl", "targetname");
        while(!IsDefined(soulbox.var_67b5dd94)) wait 0.05;
        
        if(level.var_52978d72 != self) level.var_52978d72 = self;
        soulbox.var_67b5dd94 notify("trigger", self);
        
        level
flag::set("wolf_howl_upgraded");
        
        wait 4;
        
        soulbox.var_67b5dd94 notify("trigger", self);
        
        wait 4;
        
        soulbox.var_67b5dd94 notify("trigger", self);
        S("Wolf Bow Upgraded");
    }
    
RepairStorm()
{
    soulbox = struct::get("upgraded_bow_struct_elemental_storm", "targetname");
    while(!IsDefined(soulbox.var_67b5dd94)) wait 0.05;
    
    if(level.var_f8d1dc16 != self) level.var_f8d1dc16 = self;
    soulbox.var_67b5dd94 notify("trigger", self);
    
    level flag::set("elemental_storm_upgraded");
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    S("Storm Bow Upgraded");
}

RepairFire()
{
    soulbox = struct::get("upgraded_bow_struct_rune_prison", "targetname");
    while(!IsDefined(soulbox.var_67b5dd94)) wait 0.05;
    
    if(level.var_c62829c7 != self) level.var_c62829c7 = self;
    soulbox.var_67b5dd94 notify("trigger", self);
    
    level flag::set("rune_prison_upgraded");
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    S("Fire Bow Upgraded");
}

RepairVoid()
{
    soulbox = struct::get("upgraded_bow_struct_demon_gate", "targetname");
    while(!IsDefined(soulbox.var_67b5dd94)) wait 0.05;
    
    if(level.var_6e68c0d8 != self) level.var_6e68c0d8 = self;
    soulbox.var_67b5dd94 notify("trigger", self);
    
    level flag::set("demon_gate_upgraded");
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    
    wait 4;
    
    soulbox.var_67b5dd94 notify("trigger", self);
    S("Void Bow Upgraded");
}

SpawnSacrificedZombie()
{
    if(!isDefined(level.EESpawnedZM))
        level.EESpawnedZM = [];
    
    zombie = zombie_utility::spawn_zombie(level.zombie_spawners[0]);

    if(isDefined(zombie))
  
{
        wait 0.1;

        zombie endon("death");

        level.EESpawnedZM[level.EESpawnedZM.size] = zombie;
        zombie zombie_utility::makezombiecrawler(true);

        goalEnt = GetEnt("aq_dg_demonic_circle_volume", "targetname");
        target = goalEnt.origin;

        linker = Spawn("script_origin", zombie.origin);
        linker.origin = zombie.origin;
        linker.angles = zombie.angles;

        zombie LinkTo(linker);
        linker MoveTo(target, 0.01);
        
        linker waittill("movedone");

        zombie Unlink();
        linker delete();

        zombie LinkTo(goalEnt);
        
        zombie.completed_emerging_into_playable_area = 1;
        zombie.find_flesh_struct_string = "find_flesh";
        zombie.ai_state = "find_flesh";
        zombie notify("zombie_custom_think_done", "find_flesh");
    }
}

forceSpawnTrippleBot() { // function by nbarudi
    level flag::set("three_robot_round");
    level flag::set("all_robot_hatch");
    S("Next Robot Cycle Will Be A Triple Bot");
    self iPrintLnBold("^1Does NOT work if last round was a Triple Bot");
}

createSuperTank() { // function by nbarudi
    if(!isDefined(self.isSuperTank)){
        self.isSuperTank = true;
        self thread setTankAlwaysMoving();
        self thread setConstantTankSpeed(256);
        S("Super Tank ^2Enabled");
    }
    else{
        self.isSuperTank = undefined;
        self.tankAlwaysMoves = true;
        self thread setTankAlwaysMoving();
        self.c_tank_speed = 0;
        self thread setConstantTankSpeed(0);
        level.vh_tank setSpeedImmediate(0);
        self notify("disableTank");
        S("Super Tank ^1Disabled");
    }
}

resetTank() { // function by nbarudi
    starting_points = getvehiclenode("tank_start", "targetname");
    level.vh_tank.origin = starting_points.origin;
    level.vh_tank.angles = starting_points.angles;
    level.vh_tank.var_78665041 = 0;
    self.c_tank_speed = 0;
    level.vh_tank setSpeedImmediate(0);
    self notify("disableTank");
    self notify("disableTankAlwaysMoving");
    self.tankAlwaysMoves = undefined;
    S("Reset Tank States");
}

setTankAlwaysMoving() { // function by nbarudi
    if(!isDefined(self.tankAlwaysMoves)){
        self.tankAlwaysMoves = true;
        self thread BeginTankAlwaysMoving();
        self iPrintLnBold("Tank Always Moving ^2Enabled");
    }
    else {
        self.tankAlwaysMoves = undefined;
        self notify("disableTankAlwaysMoving");
        self iPrintLnBold("Tank Always Moving ^1Disabled");
    }
}

setConstantTankSpeed(speed) { // function by nbarudi

    if(isDefined(self.superSpeedTank)){
        self.superSpeedTank = undefined;
        self notify("disableTank");
        level.vh_tank setSpeedImmediate(8);
        self.c_tank_speed = undefined;
        //self iPrintlnBold("Reset Tank Speed");
    }
    else{
        self.superSpeedTank = true;
        level.vh_tank setSpeedImmediate(speed);
        self.c_tank_speed = speed;
        level thread BeginTankSpeed();
        self iPrintlnBold("Changed Tank Speed To: ^2" + speed);
    }
}

BeginTankSpeed() { // function by nbarudi
    self endon("disableTank");
    self endon("game_ended");

    while(true){
        wait(0.05);
        if(isDefined(self.c_tank_speed)){
            level.vh_tank setSpeedImmediate(self.c_tank_speed);
        }
        
    }
}

BeginTankAlwaysMoving() { // function by nbarudi
    self endon("disableTankAlwaysMoving");
    self endon("game_ended");

    while(true){
        wait(0.05);
        if(!level.vh_tank flag::get("tank_activated")){
            level.vh_tank flag::set("tank_activated");
            if(isDefined(self.c_tank_speed)){
                level.vh_tank setSpeedImmediate(self.c_tank_speed);
            }else{
                level.vh_tank setSpeedImmediate(8);
            }
        }else{
            level.vh_tank flag::clear("tank_cooldown");
            if(isDefined(self.c_tank_speed)){
                level.vh_tank setSpeedImmediate(self.c_tank_speed);
            }else{
                level.vh_tank setSpeedImmediate(8);
            }
        }
    }
}