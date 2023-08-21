// Dragon Shit

FeedDragons() //made by CF4 - Modified by Nightwalker
{
    if(level flag::get("soul_catchers_charged"))
        return S("^1ERROR: ^7This Step Has Already Been Completed");
    
    if(isDefined(level.FeedingDragons))
        return S("^1ERROR: ^7This Step Is Currently Being Completed");

    if( !isDefined( level.soul_catchers ) )
        return S("^1ERROR: ^7May not work for this map");

    if( level.script == "zm_irondragon" ) 
        return S("^1ERROR: ^7This will glitch the starter bow");

    level.FeedingDragons = true;
	var_14ea0734 = struct::get("base_bow_pickup_struct", "targetname");

    foreach(catcher in level.soul_catchers){
        catcher thread FeedDragon(self);
        catcher thread ice_soul_catcher(); //Secondary function for brute force purposes
    }
    
    while(!level flag::get("soul_catchers_charged"))
        wait 0.1;


    level notify("hash_1deaef05");
    var_14ea0734 function_bb60c970();
    level flag::set("ee_start_done");
    level flag::set("wolf_howl_spawned");
    level flag::set("elemental_storm_spawned");
    level flag::set("demon_gate_spawned");
    level flag::set("rune_prison_spawned");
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
    
    wait 8;
    
    for(b = 0; b < 10; b++)
    {
        self.var_98730ffa++;
        
        wait 0.01;
    }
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

