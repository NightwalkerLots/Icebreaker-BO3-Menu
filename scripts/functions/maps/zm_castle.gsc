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
    //self iPrintLnBold("Attempt Ran");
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