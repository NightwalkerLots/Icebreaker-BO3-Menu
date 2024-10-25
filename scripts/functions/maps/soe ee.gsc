#include scripts\shared\ai\margwa;

seo_egg()
{
        locker = level.var_ca7eab3b;
        locker.var_116811f0 = 3;
        foreach(var_22f3c343 in locker.var_5475b2f6)
        var_22f3c343 ghost();
            
        for(i = 0; i < 10; i++)
        {
            if(isdefined(locker.var_2c51c4a[i]))
            [[locker.var_2c51c4a[i]]]();
        }

        foreach(correct in locker.var_75a61704)
        {
            correct notify("trigger", self);
        }
}

SOEShowCode()
{
	S((level.o_canal_beastcode.m_a_codes[0][0] + 1) + " " + (level.o_canal_beastcode.m_a_codes[0][1] + 1) + " " + (level.o_canal_beastcode.m_a_codes[0][2] + 1));
}

soe_swords()
{
            foreach(player in level.players)
            {
                if(player.sessionstate == "spectator")
                {
                    if (isDefined(player.spectate_hud))
                    {
                        player.spectate_hud destroy();
                    }
                    player [[ level.spawnplayer ]]();
                    wait 1;
                }
                AdjustPlayerSword(player, "Upgraded", true);
            }
            level flag::set("ee_begin");
}

AdjustPlayerSword(player, type, noprint=false)
{
    if(!isdefined(level.var_15954023.weapons))
        level.var_15954023.weapons = [];

    if(!isDefined(level.var_15954023.weapons[player.originalindex]))
    {
        return;
    }
    
    weapon = level.var_15954023.weapons[player.originalindex][1];
    switch(type)
    {
        case "Normal":
             weapon = level.var_15954023.weapons[player.originalindex][1];
        break;

        case "Upgraded":
            weapon = level.var_15954023.weapons[player.originalindex][2];
        break;

        default:
            player takeWeapon(level.var_15954023.weapons[player.originalindex][1]);
            player takeWeapon(level.var_15954023.weapons[player.originalindex][2]);
            if(!noprint)
                S("Sword Updated");
            return;
    }

    player.sword_power = 1;
    player notify("hash_b29853d8");
    if(isdefined(player.var_c0d25105))
    {
        player.var_c0d25105 notify("returned_to_owner");
    }
    player.var_86a785ad = 1;
    player notify("hash_b29853d8");
    player zm_weapons::weapon_give(weapon, 0, 0, 1);
    player GadgetPowerSet(0, 100);
    player.current_sword = player.current_hero_weapon;

    if(!noprint)
        S("Sword Updated");
}

complete_sword_quest( upgrade )
{
    if( isDefined( self.complete_sword_quest ) || level clientfield::get("keeper_quest_state_" + self.characterindex) == 8 )
        return;

    if( self.var_15954023.var_b8ad68a0 != 0 )
    {
        self thread upgrade_sword_quest();
        return;
    }

    level flag::set("keeper_sword_locker");
    self.complete_sword_quest = true;
    wait 2;
    self.var_15954023.var_b8ad68a0 = 1;

    if( isDefined( upgrade ) )
        self thread upgrade_sword_quest();

    self.complete_sword_quest = undefined;
}

upgrade_sword_quest()
{
    self.complete_sword_quest = true;
    //pickup egg 
    level clientfield::set("keeper_quest_state_" + self.characterindex, 2);
    self clientfield::set_player_uimodel("zmInventory.player_sword_quest_completed_level_1", 1);
    self clientfield::set_player_uimodel("zmInventory.player_sword_quest_egg_state", 1);

    wait 1;
    //complete circles
    placements = struct::get_array("sword_quest_magic_circle_place", "targetname")[1].unitrigger_stub;

    for(i=0;i<4;i++)
        self.var_fdda19d8.var_db999762[i] = 1;
    
    wait 2;
    margwa = GetAIArchetypeArray("margwa", level.zombie_team);
    for(e=0;e<margwa.size;e++)
        margwa[e] kill();
    
    self flag::clear("magic_circle_wait_for_round_completed");  

    level clientfield::set("keeper_quest_state_" + self.characterindex, 8);
    wait 1;

    self.complete_sword_quest = undefined;
}

do_soe_flags()
{
    level.var_421ff75e = 1;
    level.var_ad555b99 = 1;
    level flag::set("ee_begin");

    level flag::set("ee_book");
    level clientfield::set("ee_keeper_boxer_state", 1);
    level clientfield::set("ee_keeper_detective_state", 1);
    level clientfield::set("ee_keeper_femme_state", 1);
    level clientfield::set("ee_keeper_magician_state", 1);

    
    level notify("hash_a881e3fa");
    level notify("hash_fbc505ba");
    level flag::set( "ee_boss_started" );
    wait 3; 
    level flag::set("ee_boss_defeated");
    if(isdefined(level.var_dbc3a0ef) && isdefined(level.var_dbc3a0ef.var_93dad597))
    {
        level.var_dbc3a0ef.var_93dad597 delete();
    }
    foreach(person in Array("boxer", "detective", "femme", "magician"))
    {
        level flag::set("ee_keeper_" + person + "_resurrected");
        level clientfield::set("ee_keeper_" + person + "_state", 3);
    }
    level.o_zod_train.var_65323906 = 1;
    level.o_zod_train.var_d621a979 = 1;
    
    level flag::set("ritual_pap_complete");
    level flag::set("ee_superworm_present");
	level flag::set("ee_final_boss_beam_active");
	level flag::set("ee_final_boss_defeated");
	level flag::set("ee_final_boss_midattack");
	level flag::set("ee_final_boss_staggered");
    level flag::set("ee_final_boss_defeated");
	level flag::set("ee_complete");
	level flag::set("ee_ending_flash");
	level flag::set("ee_ending_fade");
	level flag::set("totem_placed");
    thread do_soe_final_flags();
}

set_soe_beam(val) {
    level clientfield::set("ee_keeper_beam_state", val);
    S("Beam state set to ^2" + val);
}

toggle_soe_ee_portal() {
    if(!isdefined(level.ending_portal)) {
        level.ending_portal = 1;
        level clientfield::set("portal_state_ending", 1);
        S("EE Portal ^2Revealed");
    }
    else {
        level.ending_portal = undefined;
        level clientfield::set("portal_state_ending", 0);
        S("EE Portal ^1Hidden");
    }
}

do_soe_final_flags() { 
    level.var_a6e16eb2 = 4;
    level clientfield::set("ee_superworm_state", 4);
    level clientfield::set("ee_quest_state", 4);
    level clientfield::set("ee_final_boss_shields", 0);
    level clientfield::set("portal_state_ending", 1);
    level clientfield::set("ee_keeper_beam_state", 2);
    level clientfield::set("sndEndIGC", 1);
    level notify("hash_b1c56287");
    level flag::set("ritual_pap_complete");
    level flag::set("ee_superworm_present");
	level flag::set("ee_final_boss_beam_active");
	level flag::set("ee_book");
	level flag::set("ee_final_boss_defeated");
	level flag::set("ee_final_boss_midattack");
	level flag::set("ee_final_boss_staggered");
    level flag::set("ee_final_boss_defeated");
    level flag::set("totem_placed");
    level flag::set("ee_complete");
	level flag::set("ee_ending_flash");
	level flag::set("ee_ending_fade");
}

do_soe_complete_ee() //worst ee script ever made -> but pasting is for pussies
{
  SR("Running EE Script...");
  wait 1;
  if(!isDefined(self.has_godmode))
  {
      thread godmode_toggle();
  }
  if(!isDefined(self.did_soe_ee))
  {
    SR("Running EE Script...");
    self.did_soe_ee = true;
    self thread progress_bar("Setting up Starter Flags...", 0.2);
    thread SoloEE();
    thread SKeyGrab();
    thread CollectParts();
    thread OpenTheDoors();
    thread giveallbuildable();
    thread seo_egg();
    thread AllPower();
    thread KillAllZombies();
    thread soe_ee_pap();
    thread soe_ee_eggs();
    thread soe_swords();
    thread soe_ee_swords();
    thread complete_sword_quest();
    thread rail_flags();
    thread do_soe_flags();
    thread do_boss_flags();
    thread SKeyGrab();
    thread do_soe_flags();
    thread rail_flags();
    thread do_boss_flags();
    thread KillAllZombies();
    thread do_soe_final_flags();
    thread SKeyGrab();
    thread complete_super_worm();
    wait 1;
    SR("Running EE Script...");
    wait 20;
    self thread progress_bar("Completing Boss Flags...", 0.1);
    thread rail_flags();
    thread do_boss_flags();
    thread KillAllZombies();
    thread do_soe_final_flags();
    thread SKeyGrab();
    thread complete_super_worm();
    SR("Running EE Script...");
    wait 1;
    SR("Running EE Script...");
    wait 7;
    SR("Running EE Script...");
    thread KillAllZombies();
    thread SKeyGrab();
    self thread progress_bar("Finishing Easter Egg", 0.5);
    wait 1.5;
    self notify("kill_sr");
    S("Easter Egg ^2Completed");
  }
  else 
  {
    S("^5Easter Egg ^1Already Completed");
  }
}

do_boss_flags()
{
    level flag::set( "ee_boss_started" );
    
    level notify(#"hash_a881e3fa");
    level notify(#"hash_fbc505ba");
    wait 3; 
    level flag::set("ee_boss_defeated");
    if(isdefined(level.var_dbc3a0ef) && isdefined(level.var_dbc3a0ef.var_93dad597))
    {
        level.var_dbc3a0ef.var_93dad597 delete();
    }
}

rail_flags()
{
    S("Rail Flags ^2Completed");
    while(!(level flag::get("ee_superworm_present")))
                wait 1;
            wait 2;
            level clientfield::set("ee_superworm_state", 2);
            foreach(flag in Array("ee_district_rail_electrified_1", "ee_district_rail_electrified_2", "ee_district_rail_electrified_3", "ee_final_boss_keeper_electricity_0", "ee_final_boss_keeper_electricity_1", "ee_final_boss_keeper_electricity_2"))
            {
                level flag::set(flag);
            }
            level flag::clear("ee_superworm_present");
}

complete_super_worm()
{
    S("Worm ^2Completed");
    while(!level flag::get("ee_superworm_present"))
        wait 1;

    level.o_zod_train.var_65323906 = 1;
    level.o_zod_train.var_d621a979 notify( "trigger" );

    districts = Array("ee_district_rail_electrified_1", "ee_district_rail_electrified_2", "ee_district_rail_electrified_3", "ee_final_boss_keeper_electricity_0", "ee_final_boss_keeper_electricity_1", "ee_final_boss_keeper_electricity_2");
    foreach(district in districts)
    {
        trigger = GetEnt(district, "targetname");
        trigger.origin = self.origin;
        wait .1;
        trigger notify("trigger", self );
    }

    while(level flag::get("ee_superworm_present"))
        wait 1;

    for(i=0;i<3;i++)
        level.var_76c101df[i] notify("damage", 100, self, (0,0,0), (0,0,0), "MOD_BULLET", "tag_origin", "", "", GetWeapon("zombie_beast_lightning_dwl"));
}

entity_set_visible(player, onoff)
{
	if(onoff == 1)
	{
		self setvisibletoplayer(player);
	}
	else
	{
		self setinvisibletoplayer(player);
	}
}

function_96a57786(name)
{
	loadout = level.var_740d155e[name];
	if(isdefined(loadout))
	{
		self.get_player_weapon_limit = ::maxweaponschecker;
		self.var_67e131e7[name] = zm_weapons::player_get_loadout();
		self zm_weapons::player_give_loadout(loadout, 0, 1);
		if(!isdefined(self.var_8b5ec154))
		{
			self.var_8b5ec154 = [];
		}
		if(isdefined(self.var_8b5ec154[name]) && self.var_8b5ec154[name])
		{
			self SetEverHadWeaponAll(1);
		}
		self.var_8b5ec154[name] = 1;
		self util::waittill_any_timeout(1, "weapon_change_complete");
		self func_b47ed897();
	}
}

Beast_Return_Listener() {
    if(!isdefined(self.beast_return)) {
        self.beast_return = 0;
    }
    self endon("ice_beastreturn");
    while(self.beastmode == 1) {
        wait 0.05;
        if(self IsButtonPressed(SL_BUTTONS_STANCE)) {
            wait 0.25;
            self.beast_return ++;
        }
        if(self.beast_return == 3) {
            self thread BeastMode_SOE_Return();
            SR("Leaving BeastMode...");
            return;
        }
    }
}

SpawnMargwa(player, type)
{
    s_location = Array::random(level.zm_loc_types["margwa_location"]);
	if(isdefined(level.var_b398aafa[0]))
	{
		level.var_b398aafa[0].script_forcespawn = 1;
		ai = zombie_utility::spawn_zombie(level.var_b398aafa[0], "margwa", s_location);
		ai DisableAimAssist();
		ai.actor_damage_func = ::local_margwadmg;
		ai.canDamage = 0;
		ai.targetname = "margwa";
        ai.headAttached = 3;
		ai.holdFire = 1;
		e_player = zm_utility::get_closest_player(s_location.origin);
		v_dir = e_player.origin - s_location.origin;
		v_dir = VectorNormalize(v_dir);
		v_angles = VectorToAngles(v_dir);
		ai ForceTeleport(s_location.origin, v_angles);
		ai function_551e32b4();
        if(isdefined(level.var_7cef68dc))
		{
			ai thread function_8d578a58();
		}
		ai.ignore_round_robbin_death = 1;
		ai thread function_3d56f587();
        n_health = level.round_number * 100 + 100;
		ai MargwaServerUtils::margwaSetHeadHealth(n_health);
	    level.var_95981590 = ai;
	    level notify(#"hash_c484afcb");
		if(type == "Super")
			ai clientfield::set("supermargwa", 1);
		S("Margwa Spawned");
		return ai;
	}
	return undefined;
}

function_8d578a58()
{
	self waittill("death", attacker, mod, weapon);
	//level notify("hash_1a2d33d7");
	[[level.var_7cef68dc]]();
}

function_551e32b4()
{
	self.isFrozen = 1;
	self ghost();
	self notsolid();
	self PathMode("dont move");
}

function_3d56f587()
{
	util::wait_network_frame();
	self clientfield::increment("margwa_fx_spawn");
	wait 3;
	self function_26c35525();
	self.canDamage = 1;
	self.needSpawn = 1;
}

function_26c35525()
{
	self.isFrozen = 0;
	self show();
	self solid();
	self PathMode("move allowed");
}

local_margwadmg(inflictor, attacker, damage, dFlags, mod, weapon, point, dir, hitLoc, offsetTime, boneIndex, modelIndex)
{
    return self [[MargwaServerUtils::margwaDamage]](inflictor, attacker, damage, dFlags, mod, weapon, point, dir, hitLoc, offsetTime, boneIndex, modelIndex);
}