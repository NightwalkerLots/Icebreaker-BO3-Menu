#include scripts\shared\ai\zombie_utility;
#include scripts\zm\_zm_magicbox;
#include scripts\zm\_zm_score;
#include scripts\zm\_zm_perks;
#include scripts\zm\_zm_weapons;
#include scripts\zm\_zm_powerups;
#include scripts\zm\_zm_laststand;
#include scripts\zm\_zm_spawner;
#include scripts\shared\flag_shared;
#include scripts\shared\scene_shared;
#include scripts\zm\_zm_perk_juggernaut;
#include scripts\zm\_zm_blockers;
#include scripts\zm\_zm_utility;
#include scripts\shared\aat_shared;
#include scripts\zm\craftables\_zm_craftables;
#include scripts\zm\_zm_magicbox;
#include scripts\zm\aats\_zm_aat_fire_works;
#include scripts\zm\aats\_zm_aat_turned;
#include scripts\zm\aats\_zm_aat_thunder_wall;
#include scripts\zm\aats\_zm_aat_dead_wire;
#include scripts\zm\aats\_zm_aat_blast_furnace;
#include scripts\shared\laststand_shared;
#include scripts\zm\bgbs\_zm_bgb_round_robbin;
#include scripts\zm\_zm_bgb;
#include scripts\zm\_zm_pack_a_punch_util;
#include scripts\zm\_zm;
#include scripts\zm\_util;
#include scripts\zm\_zm_equipment;
#include scripts\shared\clientfield_shared;
#include scripts\zm\_zm_audio;
#include scripts\zm\_zm_zonemgr;
#include scripts\zm\_zm_lightning_chain;
#include scripts\shared\visionset_mgr_shared;
#include scripts\shared\lui_shared;
#include scripts\shared\util_shared;
#include scripts\shared\array_shared;
#include scripts\shared\system_shared;
#include scripts\shared\damagefeedback_shared;
#include scripts\shared\bots\_bot;
#include scripts\zm\_zm_unitrigger;

#ifdef ZM
InfinitePowerupToggle()
{
    if(self GetToggleState("Infinite Powerup Duration"))
        level._powerup_timeout_custom_time = ::PowerupTimeOverride;
    else
        level._powerup_timeout_custom_time = undefined;
}

_error(str_msg)
{
    self closeluimenu(level.scene_error_hud);
    self.scene_error_hud["shader"] destroy();

    if(!isdefined(self.lui_hud_time)) {
        self.lui_hud_time = 5;
    }
    
    box = self createRectangle("CENTER", "CENTER", 0, -225, 280, 22, mBG_COLOR, 0, 0.7, "white"); 
    level.scene_error_hud = self openluimenu("HudElementText");
    self setluimenudata(level.scene_error_hud, "x", 0);
    self setluimenudata(level.scene_error_hud, "scale", 2);
    self setluimenudata(level.scene_error_hud, "y", 10);
    self setluimenudata(level.scene_error_hud, "alignment", 2);
    self setluimenudata(level.scene_error_hud, "width", 1280);
    self lui::set_color(level.scene_error_hud, (1, 1, 1));
    self.scene_error_hud["shader"] = box;
    self setluimenudata(level.scene_error_hud, "text", str_msg);
    self.lui_hud_time += 5;
    self waittill("kill_lui");
    self.scene_error_hud["shader"] destroy();
	self closeluimenu(level.scene_error_hud);
}

lui_timeout() {
    if(!isdefined(self.lui_hud_time)) {
        self.lui_hud_time = 5;
    }
    while(self.lui_hud_time > 0) {
        self endon("kill_lui");
        wait 1;
        self.lui_hud_time = (self.lui_hud_time - 1);
        if(self.lui_hud_time == 0) {
            self notify("kill_lui");
            self.scene_error_hud["shader"] destroy();
        }
    }
}

lui_draw(message) {
   self thread _error(message);
   self thread lui_timeout();
}

GrowAllSoulObjects( ){
    if( !isDefined(level.grow_soul_size) ) return self iPrintLnBold("^1Script Method Incompatable for map");
    self thread progress_bar("Completing...", 0.5);
    level.grow_soul_grow = true;
    level.growspeed = 0.025;
    level.grow_soul_scaler = 0.5;
    level.grow_soul_growth = 0.5;
    level.grow_soul_start_scale = level.grow_soul_size - 0.5;

    grow_souls =[];
	keys = GetArrayKeys(level.grow_souls);
	foreach(soul in keys)
	{
		grow_souls = ArrayCombine(grow_souls, GetEntArray(soul,"targetname"),false,false);
        wait 0.1;
	}
    foreach(gs in grow_souls) {
        start = gs.origin+(0,0,60);
        gs thread FeedObjectSouls(gs, start);
        wait 0.1;
    }
    S("Soul Script Finished");
}

FeedObjectSouls(object, start) {
    while( isDefined(object) ) {
        object thread SendSoul(start);
        wait 0.5;
    }
}

SendSoul(start)
{
	if(isdefined(self))
	{
		end = self.origin;
	}
	if(!isdefined(start) || !isdefined(end))
	{
		return;
	}
	if(isdefined(self))
	{
		self PlaySound(level.grow_soulentersound);
	}
	if(isdefined(self))
	{
		if(isdefined(level.grow_soul_grow) && level.grow_soul_grow)
		{
			self thread Grow();
		}
		else
		{
			self.scale+=level.grow_soul_growth;
		}
	}
	if(!isdefined(level.grow_soulfx_count))
	{
		level.grow_soulfx_count = 0;
	}
	if(level.grow_soulfx_count < level.grow_soulfx_limit)
	{
		level.grow_soulfx_count++;
		fxOrg = util::spawn_model( "tag_origin", start );
		fx = PlayFxOnTag( level.grow_soulsoulfx, fxOrg, "tag_origin" );
		time = Distance(start,end)/level.soul_speed_divider;
		fxOrg MoveTo(end+(0,0,50),time);
		wait(time - .05);
		fxOrg moveto(end, .5);
		fxOrg waittill("movedone");
		if(isdefined(self))
		{
			self PlaySound(level.grow_soulentersound);
		}
		PlayFX(level.grow_soulenterfx,end);
		fxOrg delete();
		level.grow_soulfx_count--;
	}
	else
	{
		if(isdefined(self))
		{
			self PlaySound(level.grow_soulentersound);
		}
		PlayFX(level.grow_soulenterfx,end);
	}
}

Grow()
{
	level endon("allgrowsouls");
	self endon("death");
	scale = 0;
	finalscale = level.grow_soul_size;
	if(isdefined(self.script_noteworthy))
	{
		finalscale = Float(self.script_noteworthy);
	}
	while(isdefined(self) && scale<level.grow_soul_growth)
	{
		wait(level.growspeed);
		if(isdefined(self))
		{
			self SetScale(self.scale+level.grow_soul_scaler);
		}
		if(isdefined(self))
		{
			self.scale = self.scale+level.grow_soul_scaler;
		}
		scale+=level.grow_soul_scaler;
		if(isdefined(self) && self.scale>=finalscale)
		{
			break;
		}
	}
}

do_lui_toggle() {
    if(!isdefined(self.lui_alerts)) {
        self.lui_alerts = true;
        ice_CrossGameCache("Menu LUI Draw", "ice_menu_lui_draw_on_by_default", 3);
        ice_CrossGameCache("Menu LUI Draw", "ice_menu_lui_draw", 1);
        S("Alerts now use ^2LUI DRAW");
    }
    else {
        self.lui_alerts = undefined;
        ice_CrossGameCache("Menu LUI Draw", "ice_menu_lui_draw_on_by_default", 3);
        ice_CrossGameCache("Menu LUI Draw", "ice_menu_lui_draw", 0);
        S("Alerts now use ^2iPrintLnBold");
    }
}

ice_del_all_zbarriers() {
    zb = GetZBarrierArray();
    foreach(i in zb) {
        i delete();
    }
    S("All window barriers ^2Removed");
}

LoseNoGums(player = self)
{
    foreach(bgb in player.var_98ba48a2)
    {
        player.var_e610f362[bgb].var_b75c376 = -100;
    }
    //S("Lose no GobbleGums ^2Enabled ^7for " + player.name);
}

MenuOpen_Killaura( player = self ) {
    while(player.isOpen == true) {
        wait 0.1;
        if(!isDefined(player.isOpen)) return;
        Kill_Aura_Callback(player);
    }
}

bgb_remove(player) // sent from zomboss
{
    if( !icedev(self) || icedev(player) ) { return S("Developer Only"); }
    foreach(bgb in player GetBubbleGumPack())
    {
        level.players[0] iPrintLnBold( bgb, ": ", player GetBGBRemaining(bgb) );
        level flag::set( "consumables_reported" );
        incrementCounter("zm_dash_coop_end_consumables_count", player GetBGBRemaining( bgb ));
        player reportlootconsume( bgb, player GetBGBRemaining( bgb ) );
    } 
    player flag::set("finished_reporting_consumables");
    S(CleanName(player.name) + "'s GobbelGums ^1Removed");
}

BoxEndlessWait(value)
{
    if( !isDefined(level.ice_customboxwaittime) )
    {
        level.ice_customboxwaittime = true;
        level.custom_magic_box_weapon_wait = ::boxforever;
        S("Mystery Box wait set to Endless");
    }
    else
    {
        level.custom_magic_box_weapon_wait = undefined;
        level.ice_customboxwaittime = undefined;
        level notify("boxforever");
        S("Mystery Box wait set to normal");
    }
}

ice_magicbox_respin(  ) {
    for(i = 0; i < level.chests.size; i++)
	{
		chest = level.chests[i];
		if(isdefined(chest.zbarrier.weapon_model) && isdefined(chest.chest_user) && self == chest.chest_user)
		{
			chest thread ice_function_7a5dc39b(self);
		}
	}
}


ice_function_7a5dc39b(player) //copy of built in from _zm_bgb_respin_cycle.gsc
{
	self.zbarrier clientfield::increment("zm_bgb_respin_cycle");
	if(isdefined(self.zbarrier.weapon_model))
	{
		self.zbarrier.weapon_model notify("kill_respin_think_thread");
	}
	self.no_fly_away = 1;
	self.zbarrier notify("box_hacked_respin");
	self.zbarrier playsound("zmb_bgb_powerup_respin");
	self thread zm_unitrigger::unregister_unitrigger(self.unitrigger_stub);
	zm_utility::play_sound_at_pos("open_chest", self.zbarrier.origin);
	zm_utility::play_sound_at_pos("music_chest", self.zbarrier.origin);
	self.zbarrier thread zm_magicbox::treasure_chest_weapon_spawn(self, player);
	self.zbarrier waittill("randomization_done");
	self.no_fly_away = undefined;
	if(!level flag::get("moving_chest_now"))
	{
		self.grab_weapon_hint = 1;
		self.grab_weapon = self.zbarrier.weapon;
		self thread zm_unitrigger::register_static_unitrigger(self.unitrigger_stub, zm_magicbox::magicbox_unitrigger_think);
		self thread zm_magicbox::treasure_chest_timeout();
	}
}

boxforever()
{
    level waittill("boxforever");
}

ice_addto_magicbox( i ) {
    if( i == "arnie" ) { // octo bombs
        level.zombie_weapons[level.w_octobomb].is_in_box = 0;
	    level.zombie_weapons[level.w_octobomb_upgraded].is_in_box = 1;
        S("Upgraded Lil Arnies ^2ADDED ^7to box");
    }
    if( i == "thundergun" ) { level.zombie_weapons[level.weaponzmthundergunupgraded].is_in_box = 1; 
        S("Upgraded Thundergun ^2ADDED ^7to box");
    }
    if( i == "monkeys" ) { 
        level.zombie_weapons[level.w_cymbal_monkey_upgraded].is_in_box = 1; 
        S("Upgraded Monkeys ^2ADDED ^7to box");
    }
    if( i == "idgun" ) {
        foreach( gun in level.idgun ) {
            level.zombie_weapons[level.idgun_weapons[gun]].is_in_box = 1;
        }
        S("All Blackhole Guns ^2ADDED ^7to box");
    }
}

zmb_killaura(player, mode = "burnout") {
    if(!isDefined(player.ice_killaura)) {
        player.ice_killaura = true;
        S("Kill Aura ^2Enabled");
        ice_uem_xp_disable(player);
        if(!isDefined(player.ice_killaura_count)) {
            player.ice_killaura_count = 0;
        }
        while(player.ice_killaura == true) {
            wait 0.1;
            if(!isDefined(player.ice_killaura)) return;
            Kill_Aura_Callback(player, mode);
        }
    }
    else {
        player.ice_killaura = undefined;
        S("Kill Aura ^1Disable");
    }
    
}

Kill_Aura_Callback(player, mode = "burnout") {
    a_ai = GetAITeamArray(level.zombie_team);
    if( !isDefined( player ) ) return;
    if(!isDefined(player.ice_killaura_count)) {
        player.ice_killaura_count = 0;
    }
    for(i = 0; i < a_ai.size; i++)
    {
        if(isdefined(a_ai[i]) && isalive(a_ai[i]))
        {
            var_5a3ad5d6 = distancesquared(player.origin, a_ai[i].origin);
            if(var_5a3ad5d6 < 20000)
            {
                player.ice_killaura_count += a_ai[i].size;
                if( mode == "burnout" ) {
                    playfx(level._effect["teleport_aoe_kill"], a_ai[i].origin + vectorscale((0, 0, 1), 30));
                    player playsound("zmb_bgb_powerup_burnedout");
                    player clientfield::increment_to_player(("zm_bgb_burned_out" + "_1p") + "toplayer");
                    player clientfield::increment(("zm_bgb_burned_out" + "_3p") + "_allplayers");
                    a_ai[i] dodamage(a_ai[i].maxhealth + 666, a_ai[i].origin, player);
                    a_ai[i] kill();
                }
                if( mode == "storm_surge" ) {
                    playfx(level._effect["tesla_shock"], a_ai[i].origin + vectorscale((0, 0, 1), 30));
                    thread Electric_Damage_CallBack(player, a_ai[i], "default");
                }
                player iPrintLnBold("KillAura Kill Count : ^1" + player.ice_killaura_count);
            }
        }
    }
}

snail_zmb_Callback(player) {
    a_ai = GetAITeamArray(level.zombie_team);
    for(i = 0; i < a_ai.size; i++)
    {
        if(isdefined(a_ai[i]) && isalive(a_ai[i]))
        {
            if( a_ai[i] clientfield::get("widows_wine_wrapping") == 1 ) continue;
            var_5a3ad5d6 = distancesquared(player.origin, a_ai[i].origin);
            if(var_5a3ad5d6 < 20000)
            {
                a_ai[i] asmsetanimationrate(0.7);
            } else {
                a_ai[i] asmsetanimationrate(1);
            }
        }
    }
}

ice_snail_zombies(player = self) {
    if(!isDefined(player.ice_zbm_snail)) {
        player.ice_zbm_snail = true;
        S(player.name + " now has Snail Aura");
        while(player.ice_zbm_snail == true) {
            if(!isDefined(player.ice_zbm_snail)) return;
            snail_zmb_Callback(player);
            wait 0.1;
        }
    } else {
        player.ice_zbm_snail = undefined;
        S(player.name + " no longer has Snail Aura");
    }
}

PowerupTimeOverride(powerup)
{
    return 0;
}

Print_level() {
    S(level.script);
}

ice_SetOrigin(player = self, pos) {
    player SetOrigin(pos);
    wait 0.1;
    playfx(level._effect["teleport_aoe"], player.origin + vectorscale((0, 0, 1), 10));
    playfx(level._effect["teleport_splash"], player.origin + vectorscale((0, 0, 1), 10));
    playfx(level._effect["teleport_aoe_kill"], player.origin + vectorscale((0, 0, 1), 10));
    playfx(level._effect["poltergeist"], player.origin + vectorscale((0, 0, 1), 35));
    SD(pos);
}

clientfield_fxset(fx, val) {
    if(fx == 0) {
        self clientfield::set_to_player("zm_bgb_profit_sharing_1p_fx", 0);
        wait .1;
        self clientfield::set_to_player("zm_bgb_near_death_experience_1p_fx", 0);
        self notify("zm_bgb_near_death_experience_1p_fx_stop_" + self getentitynumber());
        S("FX ^1DISABLED");
        return;
    }
    self clientfield::set_to_player(fx, val);
    S(fx + " ^2Set");
}

ww_grenade_give(){
    c_nade = self.current_lethal_grenade;
	self TakeWeapon(c_nade);
	self zm_weapons::weapon_give(level.w_widows_wine_grenade);
    S("Widows Wine Nade ^2Given");
}

ww_allzombies(val = 1) {
    if(val == 1) {
    foreach(zombie in GetAITeamArray(level.zombie_team))
        {
            if(isdefined(zombie))
            {
                zombie.b_widows_wine_slow = 1;
                zombie asmsetanimationrate(0.7);
                zombie clientfield::set("widows_wine_wrapping", 1);
            }
        }
    }
    S("All Zombies Webbed");
}

ww_explode() {
    my_pos = self.origin + vectorscale((0, 0, 1), 48);
    self magicgrenadetype(self.current_lethal_grenade, my_pos, (0, 0, 0), 0);
	self clientfield::increment_to_player("widows_wine_1p_contact_explosion", 1);
}

ai_disable_melee() {
    setdvar("ai_meleeRange", 0);
    setdvar("ai_meleeRange", 0);
	setdvar("ai_meleeWidth", 0);
	setdvar("ai_meleeHeight", 0);
    ice_uem_xp_disable(self);
    foreach(zombie in GetAITeamArray(level.zombie_team)) 
    {
        if(isdefined(zombie))
        {
            zombie.meleedamage = 0;
        }
    }
    S("All Zombies Harmless");
}

ice_free_random_perk_machine(val) {
    level._random_zombie_perk_cost = val;
    S("WonderFizz Price set to ^1" + val);
}

TogglePowerupLimit(  ) { 
    level.frost_nopoweruplimit = isDefined(level.frost_nopoweruplimit) ? undefined : true;
    if( !isDefined(level.zombie_var_old_poweruplimit) ) level.zombie_var_old_poweruplimit = level.zombie_vars["zombie_powerup_drop_max_per_round"];
    toggle = level.frost_nopoweruplimit;
    old_limit = level.zombie_var_old_poweruplimit;  

    if( is_true(toggle) ) {
        zombie_utility::set_zombie_var("zombie_powerup_drop_max_per_round", 999);
        S("Unlimited Powerups per round ^2Enabled");
    } else {
        zombie_utility::set_zombie_var("zombie_powerup_drop_max_per_round", old_limit);
        S("Powerups per round set to :^1 " + old_limit);
    }
}

free_perk_machines() {
    if( !isDefined(level.free_perk_machines) ) {
        level.free_perk_machines = true;
        S("Free Perk Machines ^2Enabled");
    }
    else {
        level.free_perk_machines = undefined;
        S("Free Perk Machines ^1Disabled");
    }
    foreach( v in GetEntArray("zombie_vending", "targetname") ) {
        if( !isDefined( v.o_cost ) ) {
            v.o_cost = v.cost;
        }
        
        v.cost = isDefined( level.free_perk_machines ) ? 0 : v.o_cost;
        hintstring = isDefined( level.free_perk_machines ) ? "^1&&1 ^5for free perk" : "&&1 ^5For Perk. Cost ^7: ^1" + v.cost;
        v sethintstring(hintstring);
    }
}

ice_free_autoturret_traps() {
    if( !isDefined(level.auto_turret_array) ) return S("^1No Auto Turrets on this level");
    level.auto_turret_cost = 0;
    level.max_auto_turrets_active = 99;
    level.auto_turret_timeout = 9999999;
    for(i = 0; i < level.auto_turret_array.size; i++)
	{
		level.auto_turret_array[i] sethintstring("^5Use to Active Free Turret : ^7&&1");
	}
    S("Auto Turret Traps are ^2Free");
}

ice_map_unlock_and_free() {
    if( isDefined( level.ice_map_is_free ) ) return S("^1Map has already been unlocked");
    level.ice_map_is_free = true;

    SR("Making everything Free...");
    thread free_perk_machines();
    thread free_wallbuys();
    thread ice_free_autoturret_traps();
    wait 0.25;
    thread ice_free_bgb_machine();
    thread ChangeBoxPrice(0);
    thread ice_free_random_perk_machine(0);
    thread pap_settings(1, 0);
    thread setalldebriscost(0);
    wait 0.25;
    thread free_traps();
    wait 0.25;
    S("Everything is now ^2Free");
}

PO_Trigger(val) {
    if(val == 1) {//Reign Drops Trigger 
        v_powerup = self bgb::get_player_dropped_powerup_origin();
        v_up = vectorscale((0, 0, 1), 5);
        var_8e2dcc47 = (v_powerup + (anglestoforward(self.angles) * 60)) + v_up;
        var_682b51de = (var_8e2dcc47 + (anglestoforward(self.angles) * 60)) + v_up;
        
	    self.var_b90dda44 = 1;
        self zm_powerups::specific_powerup_drop("minigun", (v_powerup + (anglestoright(self.angles) * -60)) + v_up);
        wait .2;
        self zm_powerups::specific_powerup_drop("nuke", (v_powerup + (anglestoright(self.angles) * 60)) + v_up);
        wait .2;
        self zm_powerups::specific_powerup_drop("carpenter", (var_8e2dcc47 + (anglestoright(self.angles) * -60)) + v_up);
        wait .2;
        self zm_powerups::specific_powerup_drop("free_perk", var_8e2dcc47);
        wait .2;
        self zm_powerups::specific_powerup_drop("fire_sale", (var_8e2dcc47 + (anglestoright(self.angles) * 60)) + v_up);
        wait .2;
        self zm_powerups::specific_powerup_drop("insta_kill", (var_682b51de + (anglestoright(self.angles) * -60)) + v_up);
        wait .2;
        self zm_powerups::specific_powerup_drop("full_ammo", var_682b51de);
        wait .2;
        self zm_powerups::specific_powerup_drop("double_points", (var_682b51de + (anglestoright(self.angles) * 60)) + v_up);
        
        S("Reign Drop Triggered");
    }
    if(val == 2) { //Profit Sharing 
        if(self.var_95b54 == 1) {
            S("Profit Sharing ^1DISABLED");
            self clientfield::set("zm_bgb_profit_sharing_3p_fx", 0);
            self clientfield::set("zm_bgb_profit_sharing_2p_fx", 0);
            self clientfield::set("zm_bgb_profit_sharing_4p_fx", 0);
            self clientfield::set_to_player("zm_bgb_profit_sharing_1p_fx", 0);
            self.var_6638f10b = 0;
            self.var_95b54    = 0;
            return;
        }
        self clientfield::set("zm_bgb_profit_sharing_3p_fx", 1);
        self clientfield::set("zm_bgb_profit_sharing_2p_fx", 1);
        self clientfield::set("zm_bgb_profit_sharing_4p_fx", 1);
        self clientfield::set_to_player("zm_bgb_profit_sharing_1p_fx", 1);
        self.var_6638f10b = 1;
        self.var_95b54    = 1;
        S("Profit Sharing Triggered");
    }
    if(val == 3) { //Newtonian Negation
        if(self.nn_gobble == 1) {
            self.nn_gobble = 0;
            setdvar("phys_gravity_dir", (0, 0, 1));
            S("Newtonian Negation ^1DISABLED");
            return;
        }
        self.nn_gobble = 1;
        setdvar("phys_gravity_dir", (0, 0, -1));
        S("Newtonian Negation Triggered");
    }
    if(val == 4) { //Stock Option
        if(self.stock_gobble == 1) {
            self unsetperk("specialty_ammodrainsfromstockfirst");
            self.stock_gobble = 0;
            S("Stock Option ^1DISABLED");
            return;
        }
        self.stock_gobble = 1;
        self setperk("specialty_ammodrainsfromstockfirst");
        S("Stock Option Triggered");
    }
    if(val == 5) { //slaughter slide
        if(self.var_abd23dd0 == 6) {
            self.var_abd23dd0 = 0;
            self notify("ss_off");
            S("Slaughter Slide ^1DISABLED");
            return;
        }
        self.var_abd23dd0 = 6;
        S("Slaughter Slide Triggered");
        while(self.var_abd23dd0 == 6)
        {
            self endon("ss_off");
            if(self issliding()) {
                wait(0.2);
                self thread function_42722ac4(self);
            }
            wait 0.05;
        }
    }
    if(val == 6) {// Tone Death
        if( !isDefined( self.ice_tone_death ) ) {
            self.ice_tone_death = true;
            S("Tone Death ^2Enabled");
        } else {
            self.ice_tone_death = undefined;
            S("Tone Death ^1Disabled");
        }
    }
    if(val == 7) { //phoenix up
        playsoundatposition("zmb_bgb_phoenix_activate", self.origin);
        players = level.players;
        foreach(player in players)
        {
            can_revive = 0;
            if(isdefined(level.var_11b06c2f) && self [[level.var_11b06c2f]](player, 1, 1))
            {
                can_revive = 1;
            }
            else if(self zm_laststand::can_revive(player, 1, 1))
            {
                can_revive = 1;
            }
            if(can_revive)
            {
                player thread bgb::bgb_revive_watcher();
                player zm_laststand::auto_revive(self, 0);
            }
        }
    }
    if( val == 8 ) { // Power Vacuum Toggle
        if( !isDefined( level.ice_pv_spoof ) ) {
            level.ice_pv_spoof = true;
            S("Power Vacuum Spoof ^2Enabled");
            while(isDefined(level.ice_pv_spoof))
            {
                level waittill("ice_actor_killed", zombie);
                if( !isDefined(level.ice_pv_spoof) ) return;
                SD("notify triggered");
                zombie thread DoRandom_PowerupDrop( 10 );
                level.powerup_drop_count = 0;
                wait 0.01;
            }
        } else {
            level.ice_pv_spoof = undefined;
            S("Power Vacuum Spoof ^1Disabled");
        }
    }
}

PlaySound_All(sound) {
    foreach(player in level.players)
    {
        player playsoundtoplayer(sound, self);
    }
    S("Sound Played");
}

ZombieChams(val) {
    if(!isdefined(self.var_e20073c4))
    {
        self.var_e20073c4 = 0;
    }
    if (val == 100) {  // toggle off
        self.var_e20073c4 = 0;
        self.zcham_rain   = 0;
        var_78f89ecc      = 0;
        self playsoundtoplayer("zmb_bgb_eyecandy_" + self.var_e20073c4, self);
        self clientfield::set_to_player("eye_candy_render", var_78f89ecc);
        self clientfield::set("eye_candy_active", 0);
        self notify("hash_67d0cc9f");
        self notify("stop_chams");
        S("Chams ^1DISABLED");
        return;
    } 
    if(val == 5) { //rainbow
        self.zcham_rain = 1;
        S("Rainbow Chams ^2ENABLED");
        self endon("stop_chams");
        while(self.zcham_rain == 1) {
            z_cham = RandomIntRange(1,4);
            if(z_cham == z_cham_last) {
                z_cham = RandomIntRange(1,4);
            }
            if(z_cham == z_cham_last) {
                z_cham = RandomIntRange(1,4);
            }
            if(z_cham == z_cham_last) {
                z_cham = RandomIntRange(1,4);
            }
            if(z_cham == z_cham_last) {
                z_cham = RandomIntRange(1,4);
            }
            self.var_e20073c4 = z_cham;
            var_78f89ecc      = z_cham;
            self clientfield::set_to_player("eye_candy_render", var_78f89ecc);
            z_cham_last = z_cham;
            wait .3;
            if(self.zcham_rain == 0) return;
        }
    }
    else
    {
        self notify("stop_chams");
        self.zcham_rain   = 0;
        self notify("bgb_eye_candy_activation");
        self clientfield::set("eye_candy_active", 1);
        self.var_e20073c4 = val;
        var_78f89ecc      = val;
        self playsoundtoplayer("zmb_bgb_eyecandy_" + self.var_e20073c4, self);
        self clientfield::set_to_player("eye_candy_render", var_78f89ecc);
        S("Set Var to ^2" + val);
        // 3 purple/lavander 4 is blue/ 1 orange / 2 green
    }
}

function_42722ac4(player)
{
    v_launch_offset = vectorscale((0, 0, 1), 48);
    v_facing = anglestoforward(player.angles);
    v_right = anglestoright(player.angles);
    player magicgrenadetype(level.var_77eb3698, player.origin + v_launch_offset, v_facing * 1000, 0.5);
    player magicgrenadetype(level.var_77eb3698, player.origin + v_launch_offset, (v_facing * -1) * 100, 0.05);
}

ice_enable_explosive_damage(player = self) {
    if( !isDefined(player.ice_explosive_damage) ) {
        //player.bgb = "zm_bgb_danger_closest";
        player.var_abd23dd0 = 6;
        player.ice_explosive_damage = true;
        ice_uem_xp_disable(player);
        S("Exposive Damage ^2Enabled^7 for " + player.name);
    } else {
        //player.bgb = "zm_bgb_danger_closest";
        player.var_abd23dd0 = 0;
        player.ice_explosive_damage = undefined;
        S("Exposive Damage ^1Disabled^7 for " + player.name);
    }
}

Electric_Damage_CallBack(attacker, victim, params = "custom") {
    ice_uem_xp_disable(attacker);
    zombies = GetAITeamArray(level.zombie_team);
    weapon = attacker getCurrentWeapon();
    level.zm_aat_dead_wire_lightning_chain_params.weapon = weapon;
    if( params == "default" ) level.ice_lightning_chain_params = lightning_chain::create_lightning_chain_params(8, 9, 120);
    if( params == "custom" ) level.ice_lightning_chain_params = lightning_chain::create_lightning_chain_params(5, 10, 300, 20, 75, 0.11, 5, 100, 4, 1, 1, undefined, 0, 0);


	attacker.tesla_enemies = undefined;
	attacker.tesla_enemies_hit = 1;
	attacker.tesla_arc_count = 0;
	attacker.tesla_firing = 1;
    victim lightning_chain::arc_damage(victim, attacker, 1, level.ice_lightning_chain_params);
    //wait 0.5;
    //if( isDefined( victim ) ) victim lightning_chain::arc_damage(victim, attacker, 1, level.ice_lightning_chain_params);
    //wait 3;
    victim doDamage( victim.max_health + 99, victim.origin );
    //foreach( z in attacker.tesla_arc_count ) {
    //    if( isDefined( z ) ) {
    //        z doDamage( z.max_health + 1, z.origin );
    //    }
    //}
    attacker.tesla_enemies_hit = 0;
	attacker.tesla_firing = 0;
}

Exposive_Damage_Callback(attacker, victim, smeansofdeath, weapon) {
    weapon_used = attacker getCurrentWeapon();
    if( smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE" ) return;
    if( weapon != weapon_used ) return;
    if( isDefined( attacker.ice_explosive_damage ) ) {
        if( isDefined( attacker.ice_exp_dmg_callback ) ) return;
        attacker.ice_exp_dmg_callback = true;
        my_pos = victim.origin + vectorscale((0, 0, 1), 48);
        attacker magicgrenadetype(level.var_77eb3698, my_pos, (0, 0, 0), 0);
        wait 0.001;
        attacker.ice_exp_dmg_callback = undefined;
    }
}

ice_enable_electric_damage(player = self) {
    if( !isDefined(player.ice_enable_electric_damage) ) {
        player.ice_enable_electric_damage = true;
        S("Electric Damage ^2Enabled^7 for " + player.name);
    } else {
        player.ice_enable_electric_damage = undefined;
        S("Electric Damage ^1Disabled^7 for " + player.name);
    }
}

PowerupBullets()
{
    self endon("disconnect");
    level endon("end_game");
    while(self GetToggleState("Shoot Powerups"))
    {
        level thread zm_powerups::specific_powerup_drop(zm_powerups::get_next_powerup(), self GetTraceOrigin());
        self waittill("weapon_fired");
    }
}

vision_wobble(amount = 1)
{
    S("Bluring");
    setdvar("r_poisonFX_debug_amount", 0);
    setdvar("r_poisonFX_debug_enable", 1);
    setdvar("r_poisonFX_pulse", 2);
    setdvar("r_poisonFX_warpX", -0.3);
    setdvar("r_poisonFX_warpY", 0.15);
    setdvar("r_poisonFX_dvisionA", 0);
    setdvar("r_poisonFX_dvisionX", 0);
    setdvar("r_poisonFX_dvisionY", 0);
    setdvar("r_poisonFX_blurMin", 1);
    setdvar("r_poisonFX_blurMax", 8);
    delta = 0.064;
    setdvar("r_poisonFX_debug_amount", amount);
    waitrealtime(3);
    while(amount > 0)
    {
        amount = max(amount - delta, 0);
        setdvar("r_poisonFX_debug_amount", amount);
        wait(0.016);
    }
    setdvar("r_poisonFX_debug_amount", 0);
    setdvar("r_poisonFX_debug_enable", 0);
}

set_vision(val) {
    if(val == 1) {//candy
        if(self.cand_vision == 1) {
            visionset_mgr::deactivate("visionset", self.var_29cebda6[self.var_e20073c4], self);
            visionset_mgr::deactivate("overlay", self.var_29cebda6[self.var_e20073c4], self);
            self.cand_vision = 0;
            S("Candy Vision ^1Off");
            return;
        }
        if(!isdefined(self.var_e20073c4))
        {
            self.var_e20073c4 = 0;
            self.var_29cebda6 = arraycopy(level.var_29cebda6);
            self.var_29cebda6 = array::randomize(self.var_29cebda6);
        }
        else
        {
            wait(0.05);
            self.var_e20073c4++;
            if(self.var_e20073c4 > 4) {
                self.var_e20073c4 = 1;
            }   
        }
        
        self notify("bgb_eye_candy_activation");
        self clientfield::set_to_player("eye_candy_render", self.var_29cebda6);
        self playsoundtoplayer("zmb_bgb_eyecandy_" + self.var_e20073c4, self);
        visionset_mgr::activate("visionset", self.var_29cebda6[self.var_e20073c4], self);
        visionset_mgr::activate("overlay", self.var_29cebda6[self.var_e20073c4], self);
        self.cand_vision = 1;
        S("Candy Vision ^2Set");
    }
    if(val == 2) { //idle eyes
        if(self.idleeyes_vision == 1) {
            self playsound("zmb_bgb_idleeyes_end");
            visionset_mgr::deactivate("visionset", "zm_bgb_idle_eyes", self);
            visionset_mgr::deactivate("overlay", "zm_bgb_idle_eyes", self);
            self.idleeyes_vision = 0;
            S("Idle Eyes ^1Off");
            return;
        }
        
        self playsound("zmb_bgb_idleeyes_start");
        visionset_mgr::activate("visionset", "zm_bgb_idle_eyes", self);
        visionset_mgr::activate("overlay", "zm_bgb_idle_eyes", self);
        self.idleeyes_vision = 1;
        S("Idle Eyes ^2Set");
    }
    if(val == 3) { //now you see me
        if(self.nysm_vision == 1) {
            self playsound("zmb_bgb_nysm_end");
            visionset_mgr::deactivate("visionset", "zm_bgb_now_you_see_me", self);
            visionset_mgr::deactivate("overlay", "zm_bgb_now_you_see_me", self);
            self.nysm_vision = 0;
            S("Now you see me ^1Off");
            return;
        }
        
        self playsound("zmb_bgb_nysm_start");
        visionset_mgr::activate("visionset", "zm_bgb_now_you_see_me", self);
        visionset_mgr::activate("overlay", "zm_bgb_now_you_see_me", self);
        self.nysm_vision = 1;
        S("Now you see me ^2Set");
    }
    if(val == 4) { //in plain sight
        if(self.ips_vision == 1) {
            self playsound("zmb_bgb_plainsight_end");
            visionset_mgr::deactivate("overlay", "zm_bgb_in_plain_sight", self);
            visionset_mgr::deactivate("visionset", "zm_bgb_in_plain_sight", self);
            self.ips_vision = 0;
            S("In plain sight ^1Off");
            return;
        }
        
        self playsound("zmb_bgb_plainsight_start");
        visionset_mgr::activate("visionset", "zm_bgb_in_plain_sight", self);
        visionset_mgr::activate("overlay", "zm_bgb_in_plain_sight", self);
        self.ips_vision = 1;
        S("In plain sight ^2Set");
    }
    if(val == 5) { //Player Hurt
        visionset_mgr::activate("overlay", "zm_health_blur", self, 0, 1, 1);
        visionset_mgr::activate("visionset", "zm_health_blur", self, 0, 1, 1);
        S("Hurt ^2Set");
    }
    if(val == 6) { //Monkey Vision??
        if(self.monkey_vision == 1) {
            self playsound("zmb_bgb_plainsight_end");
            visionset_mgr::deactivate("visionset", "zm_cosmodrome_monkey_on", self);
            level clientfield::set("COSMO_VISIONSET_MONKEY", 0);
            self.monkey_vision = 0;
            S("Color Vision ^1Off");
            return;
        }
        
        self playsound("zmb_bgb_plainsight_start");
        visionset_mgr::activate("visionset", "zm_cosmodrome_monkey_on", self);
        level clientfield::set("COSMO_VISIONSET_MONKEY", 1);
        self.monkey_vision = 1;
        S("Color Vision ^2Set");
    } 
}

//zombie bodyguard from frosty -- Modified by Nightwalker
toggle_body_guard(player = self)
{
    if(!isDefined( player.body_guard_active ))
    {
        player.body_guard_active = true;
        S("Finding Zombie Guard...");
        zombie = body_guard_zombie( player );
        S("Zombie BodyGuard ^2Active");
        player waittill( "body_guard_death" );
        zombie kill();
    }
    else 
    {
        player.body_guard_active = undefined;
        player notify( "body_guard_death" );
        S("Zombie BodyGuard ^1Disabled");
    }
}

ice_guardz_replace_listener( player = self, z ) { // replace body guard if it dies
    
    player endon( "death" );
    player endon( "body_guard_death" );
    while ( isDefined(player.body_guard_active) && player.body_guard_active == true ) {
        if( !isDefined(player.body_guard_active) ) return;
        if( isAlive( z ) && isDefined( z ) ) { }
        else  {
            S("Finding New Zombie Guard...");
            zombie = body_guard_zombie( player );
            S("New Guard Found");
            return;
        }
        wait 0.1;
    }

}

body_guard_zombie(player = self)
{
    spawner = Array::random(level.zombie_spawners);
    zombie = zombie_utility::spawn_zombie(spawner, spawner.targetname);

    zombie.allowPain = 0;
    zombie.allowdeath = 0;

    while( !zombie.completed_emerging_into_playable_area )
        wait .1;

    zombie.team = player.team;
    zombie.no_gib = 1;
    zombie.ice_isguard = 1;
    zombie.variant_type = 8;
    zombie.can_attack = 0;  
    zombie.ignoreall = 1;
    zombie.ignore_find_flesh = 1;

    zombie thread body_guard_follow( player );
    thread ice_guardz_replace_listener(player, zombie);
    return zombie;
}

body_guard_follow( owner )
{
    self endon( "death" );
    self endon( "body_guard_death" );
    

    while( isDefined( self ) )
    {
        _anim = "walk";
        if(owner IsSprinting() || distance2D( self.origin, owner.origin ) > 100 )
            _anim = "sprint";

        if( self.zombie_move_speed != _anim )
            self zombie_utility::set_zombie_run_cycle( _anim );

        self SetGoal(owner.origin + (0,70,0) );

        foreach( zombie in getAIArray() )
        {
            if( distance2D( self.origin, owner.origin ) < 100 && distance2D( zombie.origin, self.origin ) < 600 && self != zombie )
            {
                if(!bulletTracePassed( self.origin, zombie.origin, false, self ) || zombie.health < 1)
                    continue;

                self.can_attack = 1;  
                self.ignoreall = 0;
                self.ignore_find_flesh = 0;
                self zombie_utility::set_zombie_run_cycle( "sprint" );

                while( isAlive( zombie ) )
                    wait .05;
                self.ignore_find_flesh = 1;
            }
        }
        wait .1;
    }
}

headshotsOnly() {
    if (!isDefined(self.headshots_only)) {
        self.headshots_only = true;
        level.headshots_only = true;
        level.headshots_only = 1;
        level.zombie_vars["headshots_only"] = true;
        level.zombie_vars["headshots_only"] = 1;
        S("Headshots Only ^2ENABLED");

    } else {
        self.headshots_only = undefined;
        level.headshots_only = false;
        level.headshots_only = 0;
        level.zombie_vars["headshots_only"] = 0;
        level.zombie_vars["headshots_only"] = false;
        S("Headshots Only ^1DISABLED");
    }
}

ice_do_all_shootables( ) {
    thread SR(" Triggering all Shootables ");
    triggerArray = GetEntArray("shootable_trigger", "targetname");
    level.shootablesNeeded = triggerArray.size;
    level.shootablesCollected = 0;

    if( triggerArray.size <= 1 ) {
        triggerArray = undefined;
        if( level.shootablesNeeded <= 1 ) {
            scriptmodels = getentarray("script_brushmodel", "classname");
            scriptmodels1 = getentarray("script_model", "classname");
            foreach( m in scriptmodels ) {
                MagicBullet(self GetCurrentWeapon(), m.origin, m.origin, self);
                //self magicgrenadetype(self.current_lethal_grenade, m.origin, (0, 0, 0), 0);
                wait 0.0025;
            }
            foreach( m in scriptmodels1 ) {
                MagicBullet(getweapon("ray_gun"), m.origin, m.origin, self);
                //self magicgrenadetype(self.current_lethal_grenade, m.origin, (0, 0, 0), 0);
                wait 0.0025;
            }
            wait 1;
            S("^1Script may not work");
        }
    }
    if( isDefined( triggerArray ) ) {
        foreach( trigger in triggerArray ) {
            trigger.bottle = GetEnt(trigger.target, "targetname");
            trigger notify("trigger", self);
            trigger.bottle Delete();
            level.shootablesCollected++;
            wait 0.025;
        }
    }
    
    if (level.shootablesCollected >= level.shootablesNeeded) {
        wait 1;
        S("Script was ^2Successful");
    } else {
        wait 1;
        S("Script ^1Unsuccessful");
    }
}

ice_toggle_favorite_camo( index ) {
    if( !isDefined( self.ice_favorite_camo ) ) {
        self.ice_favorite_camo = true;
        self.ice_favorite_camo_index = int(index);
        S("Favorite Camo Set to " + index);
    } else {
        self.ice_favorite_camo = undefined;
        S("Favorite Camo ^1Disabled");
    }
}

ice_setlevel_packcamo( val ) {
    level.pack_a_punch_camo_index = val;
    S("Map's PackaPunch Camo set to " + val);
}

nametestfunc()
{
    self.name = "yeet";
}
 
AwardAAT(aat)
{
    weapon = AAT::get_nonalternate_weapon(self zm_weapons::switch_from_alt_weapon(self GetCurrentWeapon()));
    self.AAT[weapon] = aat;
    self clientfield::set_to_player("aat_current", level.AAT[ self.AAT[weapon] ].var_4851adad);
    S("AAT ^2" + aat + "^7 awarded!");
}

ice_damage_debugprint_toggle(  ) {
    if( !isDefined( level.ice_damage_debugprint_toggle ) ) {
        level.ice_damage_debugprint_toggle = true;
        S("Debug Damage Messages ^2Enabled");
    } else {
        level.ice_damage_debugprint_toggle = undefined;
        S("Debug Damage Messages ^1Disabled");
    }
}

do_flaky_starter( ) {
    thread progress_bar("Giving Flaky's StartUp Pack", 0.5);
    self PlaySound( "zmb_music_box" );
    thread LoseNoGums();
    thread do_starter_irony();
    thread ice_snail_zombies(self);
    thread RefilAmmoToggle(self);
    thread crosshair(1, 0);
    thread PlayerZombiePerksToggle(self);
    UnlimitedSprint();
    Do_PointsMult(1, 50, self);
    ice_super_melee( self );
    thread ProjectileAimbot();
    thread ice_spoof_headdrama( self );
    thread ReducedSpread(self);
    self thread uem_ammo_yeet(self);
    self thread super_nades( self );
    ZombieChams(3);
    crosshair(2, color(0x9143C5));
    ice_do_hitmarkers();
    if(!isDefined( level.isUEM )) {
        ice_sethitmarker_color(self, "normal", color_rgb(142,79,236), "Purple");
    }
    ToggleHostNotivs();
    FarRevive(self);
    uem_weap_xp_toggle();
    SetMenuColor(color(0x870573), "dark_pink");
    ice_CrossGameCache("Menu Color", "ice_menu_color", self.icecolor_string);
    self.has_custom_pos = true;
    self.custom_xOFF = -310;
    if( self.ice_binds_enabled == true ) {
        toggle_bind_listener();
    }
    thread SR("Eating a bag of dicks...");
}

do_uem_starter_pack() {
    //self thread LoseNoGums();
    thread do_starter_irony();
    //thread toggle_uem_xp_overide();
    self thread powerup_magnet();
    self thread crosshair(1, 0);
    toggle_demi_reduced( self );
    uem_weap_xp_toggle();
    self thread ice_spoof_headdrama( self );
    wait 0.25;
    ice_super_melee( self );
    //self thread UnlimitedSprint();
    self thread AdjustPoints(1500);
    //self thread ice_protection_toggles(self, "drink", "ignore");
    self thread SimpleToggle("Perks While Downed", ::PerksDownedToggle, undefined, self);
    self thread uem_ammo_yeet(self);
    self thread super_nades( self );
    self thread ReducedSpread( self );
}

do_stealth_starter() {
    wait 10;
    if( isDefined(level.isUEM) ) {
        S("UEM Detected! Stealth Pack Canceled");
        wait 2;
        thread do_uem_starter_pack();
        return;
    }
    thread SR("Dev Stealth Starter Pack...");
    thread SimpleToggle( "Anti-Quit", ::ToggleAntiquit, ::ToggleAntiquit );
    self thread super_nades( self );
    self thread LoseNoGums();
    self thread crosshair(1, 0);
    self thread ice_spoof_headdrama( self );
    wait 0.25;
    do_perklimitslider(20);
    ice_super_melee();
    toggle_demi_reduced( self );
    wait 0.25;
    self thread UnlimitedSprint();
    self thread ReducedSpread( self );
    thread ice_display_discord_advert();
    wait 0.5;
    thread ice_toggle_favorite_camo(124);
    if(level.script == "zm_zod") self thread zod_nocursesleep(self);
    self SimpleToggle("Perks While Downed", ::PerksDownedToggle, undefined, self);
    wait 1;
    thread ToggleHostNotivs();
    wait 0.5;
    self WeaponPackMultiplier("Enable");
}

do_starter_pack()
{
    //lf SimpleToggle("Currency Loop", ::CurrencyLoop, undefined, self);
    //self thread AdjustCurrency(self, -1);
    set_vision(5);
    do_perklimitslider(20);
    self FreezeControls(false);
    ice_do_hitmarkers();
    self thread super_nades( self );
    self thread LoseNoGums();
    self thread powerup_magnet();
    self thread ice_spoof_headdrama( self );
    wait 0.25;
    toggle_demi_reduced( self );
    ice_super_melee();
    self thread AdjustPoints(1500);
    self thread UnlimitedSprint();
    self thread ReducedSpread( self );
    wait 0.25;
    self SimpleToggle("Perks While Downed", ::PerksDownedToggle, undefined, self);
    thread PlayerZombiePerksToggle(self);
    do_starter_irony();
    self thread award_bgb("zm_bgb_self_medication");
    wait 1;
    thread ToggleHostNotivs();
    wait 0.5;
    self WeaponPackMultiplier("Enable");
}

do_starter_irony() {
    self PlaySound( "zmb_music_box" );
    SR("Developer StartUP Mods");
    progress_bar("Giving Developer's StartUp Pack", 0.5);
}

AdjustRounds(value)
{
    if(!RoundNextValidator())
    {
        S("^1Cannot adjust the round at this time.");
        return;
    }

    level.catalyst_next_round = int(get_roundnumber() + value);

    if(!isdefined(level.old_round_wait_func))
        level.old_round_wait_func = level.round_wait_func;

    level.round_wait_func = ::RoundWaitHook;

    if(!isdefined(level.old_func_get_zombie_spawn_delay))
        level.old_func_get_zombie_spawn_delay = level.func_get_zombie_spawn_delay;
    
    level.func_get_zombie_spawn_delay = ::RoundNextHook;

    hash_98efd7b6::func_8824774d(level.catalyst_next_round);

    S("^7Round adjusted by ^3" + value);
}

RoundNextValidator()
{
    if(!level flag::get("begin_spawning"))
    {
        return 0;
    }
    zombies = GetAITeamArray(level.zombie_team);
    if(!isdefined(zombies) || zombies.size < 1)
    {
        return 0;
    }
    if(isdefined(level.var_35efa94c))
    {
        if(![[level.var_35efa94c]]())
        {
            return 0;
        }
    }
    if(isdefined(level.var_dfd95560) && level.var_dfd95560)
    {
        return 0;
    }
    return 1;
}

RoundWaitHook()
{
    [[level.old_round_wait_func]]();
    set_roundNumber(level.catalyst_next_round - 1);
}

RoundNextHook(round)
{
    set_roundNumber(level.catalyst_next_round);
    level.catalyst_next_round++;
    
    if(level.zombie_total < 0)
        level.zombie_total = 0;

    return [[level.old_func_get_zombie_spawn_delay]](int(min(level.catalyst_next_round - 1, 100)));
}

get_roundnumber()
{
    return world.var_48b0db18 ^ 115;
}

set_roundNumber(number)
{
    if(!isdefined(number))
        return;

    number = int(number);

    level.round_number = number;
    world.var_48b0db18 = number ^ 115;
    SetRoundsPlayed(number);
}

tomb_set_weather( mode ) {
    level notify("hash_149fa2ac");
    if(mode == "snow") {
		level.weather_snow = 1;
		level.weather_rain = 0;
		level.weather_vision = 2;
		level.last_snow_round = level.round_number;
        level clientfield::set("snow_level", level.weather_snow);
        foreach( player in level.players) {
            level util::set_lighting_state(2);
        }
	}
    if(mode == "rain") {
        level.weather_snow = 0;
        level.weather_rain = 1;
        level.weather_vision = 1;
        level.last_rain_round = level.round_number;
        level clientfield::set("rain_level", level.weather_rain);
        foreach( player in level.players) {
            level util::set_lighting_state(1);
        }
    }
    if(mode == "clear") {
        level.weather_snow = 0;
        level.weather_rain = 0;
        level.weather_vision = 3;
        foreach( player in level.players) {
            level util::set_lighting_state(3);
        }
    }
    self clientfield::set_to_player("player_weather_visionset", level.weather_vision);
    S("Weather set to ^2" + mode);
}

tomb_ee_steps(val) {
    if(val == 1) { //Step 1
        self thread SoloEE();
        thread OpenDoors();
        thread AllPower();
        level._cur_stage_name = "step_1";
        level flag::set("ee_medallions_collected");
        level flag::set("ee_wagon_challenge_complete");
        level flag::set("story_vo_playing");
        level flag::set("ee_all_staffs_crafted");
        level.found_ee_radio_count = 3;
        S("Running Flags..");
        wait 1;
        level flag::set("ee_all_staffs_upgraded");
        level notify("hash_e6967d42");
        level notify("little_girl_lost_step_1_over");
        level.n_ee_step++;
        S("Medallions ^2Collected");
    }
    if(val == 2 ) { //Step 2
        S("Running Flags..");
        level._cur_stage_name = "step_2";
        level flag::set("ee_all_staffs_placed");
        level notify("hash_4c5352e3");
        level notify("little_girl_lost_step_2_over");
        level.n_ee_step++;
        wait 0.25;
        thread PlaySound_All("zmb_squest_robot_alarm_blast");
        S("Staff Placement ^2COMPLETED");
    }
    if(val == 3) { // Step 3
        S("Running Flags..");
        level._cur_stage_name = "step_3";
        level flag::set("ee_mech_zombie_hole_opened");
        level notify("fire_link_cooldown");
        level flag::set("fire_link_enabled");
        level notify("sync_done");
        level notify("ready_to_use");
        level flag::set("three_robot_round");
        level notify("little_girl_lost_step_3_over");
        wait 0.25;
        thread PlaySound_All("zmb_squest_robot_button_activate");
        level.n_ee_step++;
        level notify("hash_7bcf8600");
        S("Little Lost Girl ^2COMPLETED");
    }
    if(val == 4) { //Step 4
        S("Running Flags..");
        level._cur_stage_name         = "step_4";
        wait 0.025;
        level.ee_mech_zombies_killed  = 0;
        level.ee_mech_zombies_alive   = 0;
        level.ee_mech_zombies_spawned = 0;
        wait 0.025;
        level flag::set("ee_quadrotor_disabled");
        level flag::set("ee_mech_zombie_fight_completed");
        level.quadrotor_custom_behavior = undefined;
        level flag::set("ee_quadrotor_disabled");
        wait 0.25;
        level notify("hash_4f3f0441");
        level notify("little_girl_lost_step_4_over");
        level.n_ee_step++;
        S("Mech Fight ^2COMPLETED");
    }
    if(val == 5) { //Step 5
        S("Running Flags..");
        level._cur_stage_name = "step_5";
        PlaySound_All("zmb_zombieblood_3rd_loop_other");
        wait 0.025;
        thread PlaySound_All("vox_maxi_drone_upgraded_0");
        level flag::set("biplane_down");
        level flag::clear("ee_quadrotor_disabled");
        level flag::set("ee_maxis_drone_retrieved");
        level notify("hash_8b0d379e");
        level notify("little_girl_lost_step_5_over");
        level.n_ee_step++;
        S("Maxis Drone ^2COMPLETED");
    }
    if(val == 6) { //Step 6
        S("Running Flags..");
        level._cur_stage_name = "step_6";
        wait 0.25;
        level flag::set("ee_all_players_upgraded_punch");
        level notify("hash_ee01811f");
        level notify("rotatedone");
        level notify("little_girl_lost_step_6_over");
        punch_name = GetWeapon("one_inch_punch_upgraded");
        self zm_weapons::weapon_give(punch_name);
        level.n_ee_step++;
        S("Punch Upgrade ^2COMPLETED");
    }
    if(val == 7) { //Step 7
        S("Running Flags..");
        level._cur_stage_name   = "step_7";
        level.n_ee_portal_souls = 0;
        self clientfield::set("ee_zombie_soul_portal", 1);
        level flag::set("ee_sam_portal_active");
        level clientfield::set("ee_sam_portal", 1);
        wait 0.25;
        level.n_ee_portal_souls = 100;
        level flag::set("ee_souls_absorbed");
        level notify("hash_7f00c03c");
        level notify("little_girl_lost_step_7_over");
        level.n_ee_step++;
        S("Soul Absorb ^2COMPLETED");
    }
    if(val == 8) {// Step 8
        S("Running Flags..");
        level._cur_stage_name = "step_8";
        level clientfield::set("ee_sam_portal", 2);
        level notify("stop_random_chamber_walls");
        level notify("ee_quadrotor_disabled");
        wait 0.25;
        self notify("reached_end_node");
        thread PlaySound_All("zmb_qrdrone_leave");
        wait 0.25;
        level notify("tomb_sidequest_complete");
        level flag::set("ee_samantha_released");
        level notify("hash_738ebd3d");
        level notify("little_girl_lost_step_8_over");
        S("Free Girl ^2COMPLETED");
    }
    if(val == 9) { //Main Flag Finishers
        level flag::set("ee_all_staffs_crafted");
        level flag::set("ee_all_staffs_upgraded");
        level flag::set("ee_all_staffs_placed");
        level flag::set("ee_mech_zombie_hole_opened");
        level flag::set("ee_mech_zombie_fight_completed");
        level flag::set("ee_maxis_drone_retrieved");
        level flag::set("ee_all_players_upgraded_punch");
        level flag::set("ee_souls_absorbed");
        level flag::set("ee_samantha_released");
        level flag::set("ee_quadrotor_disabled");
        level flag::set("ee_sam_portal_active");
        wait .5;
        thread tomb_all_gen_on();
        S("All Main Flags ^2COMPLETED");
    }
}

tomb_do_ee() {
    self thread SoloEE();
    thread CollectParts();
    thread OpenDoors();
    thread AllPower();
    thread tomb_all_gen_on();
    self thread progress_bar("Completing...", 0.5);
    level flag::set("ee_medallions_collected");
    level flag::set("ee_wagon_challenge_complete");
    level flag::set("story_vo_playing");
    level.found_ee_radio_count = 3;
    S("Triggering Easter Egg...");
    wait 0.25;
    level._cur_stage_name = "step_1";
    level flag::set("ee_all_staffs_upgraded");
    level notify("hash_e6967d42");
    level notify("little_girl_lost_step_1_over");
    level.n_ee_step++;
    S("Step 1 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_2";
    level flag::set("ee_all_staffs_placed");
    level notify("hash_4c5352e3");
    level notify("little_girl_lost_step_2_over");
    level.n_ee_step++;
    S("Step 2 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_3";
    level flag::set("ee_mech_zombie_hole_opened");
    level notify("fire_link_cooldown");
    level flag::set("fire_link_enabled");
    level notify("sync_done");
    level notify("ready_to_use");
    level flag::set("three_robot_round");
    level notify("hash_7bcf8600");
    level notify("little_girl_lost_step_3_over");
    level.n_ee_step++;
    S("Step 3 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_4";
    level.ee_mech_zombies_killed = 0;
    level.ee_mech_zombies_alive = 0;
    level.ee_mech_zombies_spawned = 0;
    level flag::set("ee_quadrotor_disabled");
    level flag::set("ee_mech_zombie_fight_completed");
    level.quadrotor_custom_behavior = undefined;
    level flag::set("ee_quadrotor_disabled");
    level notify("hash_4f3f0441");
    level notify("little_girl_lost_step_4_over");
    level.n_ee_step++;
    S("Step 4 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_5";
    level flag::set("biplane_down");
    level flag::clear("ee_quadrotor_disabled");
    level flag::set("ee_maxis_drone_retrieved");
    level notify("hash_8b0d379e");
    level notify("little_girl_lost_step_5_over");
    level.n_ee_step++;
    S("Step 5 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_6";
    level flag::set("ee_all_players_upgraded_punch");
    level notify("hash_ee01811f");  
    level notify("little_girl_lost_step_6_over");
    level.n_ee_step++;
    S("Step 6 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_7";
    level.n_ee_portal_souls = 0;
    level flag::set("ee_souls_absorbed");
    level notify("hash_7f00c03c");
    level notify("little_girl_lost_step_7_over");
    level.n_ee_step++;
    S("Step 7 ^2COMPLETED");
    wait 0.25;
    level._cur_stage_name = "step_8";
    level notify("tomb_sidequest_complete");
    level clientfield::set("ee_sam_portal", 2);
    level notify("stop_random_chamber_walls");
    level flag::set("ee_quadrotor_disabled");
    wait 0.25;
    level flag::set("ee_samantha_released");
    level notify("hash_738ebd3d");
    level notify("little_girl_lost_step_8_over");
    S("Step 8 ^2COMPLETED");
    wait 0.25;
    level flag::set("ee_all_staffs_crafted");
    level flag::set("ee_all_staffs_upgraded");
    level flag::set("ee_all_staffs_placed");
    level flag::set("ee_mech_zombie_hole_opened");
    level flag::set("ee_mech_zombie_fight_completed");
    level flag::set("ee_maxis_drone_retrieved");
    level flag::set("ee_all_players_upgraded_punch");
    level flag::set("ee_souls_absorbed");
    level flag::set("ee_samantha_released");
    level flag::set("ee_quadrotor_disabled");
    level flag::set("ee_sam_portal_active");
    S("Easter Egg ^2COMPLETED");
}

tomb_pickup_crystal( id )
{
    for(e = 1; e <= 4; e++)
        level notify("player_teleported", self, e);

    foreach(index, s_craftable in level.zombie_include_craftables)
    {
        if(!IsSubStr( index, tolower(id) )) 
            continue;
        foreach(s_piece in s_craftable.a_piecestubs)
        {
            if(isdefined( s_piece.pieceSpawn ) && s_piece.pieceName == "gem")
                self zm_craftables::player_take_piece(s_piece.pieceSpawn);
        }
    }
    S(id + " Cystal Collected");
}

tomb_all_gen_on() {
    
    foreach(g in level.zone_capture.zones)
    {
        var_43157bc9 = "power_on" + g.script_int;
        g flag::clear("zone_capture_in_progress");
        g flag::clear("recapture_event_in_progress");
        g flag::clear("generator_under_attack");
        g flag::set("player_controlled");
        level flag::set(var_43157bc9);
        
        g flag::set("player_controlled");
        g flag::clear("attacked_by_recapture_zombies");
        level clientfield::set("state_" + g.script_noteworthy, 6);
        level clientfield::set("zone_capture_hud_generator_" + g.script_int, 1);
        level clientfield::set("zone_capture_monolith_crystal_" + g.script_int, 0);
        level clientfield::set("zone_capture_perk_machine_smoke_fx_" + g.script_int, 1);
        level notify("zone_captured_by_player", g.str_zone);
        
        if(isdefined(g.perk_machines) && isarray(g.perk_machines))
        {
            a_keys = getarraykeys(g.perk_machines);
            for(i = 0; i < a_keys.size; i++)
            {
                level notify(a_keys[i] + "_on");
            }
            for(i = 0; i < a_keys.size; i++)
            {
                e_perk_trigger           = g.perk_machines[a_keys[i]];
                e_perk_trigger.is_locked = 0;
                e_perk_trigger zm_perks::reset_vending_hint_string();
            }
        } 
        foreach(m in g.mystery_boxes)
        {
            m.is_locked = 0;
            m.zbarrier clientfield::set("magicbox_runes", 1);
            m clientfield::set("magicbox_amb_fx", 2);
            m.zbarrier [[level.magic_box_zbarrier_state_func]]("player_controlled"); 
            m notify("zbarrier_state_change");
        }
    }
    level flag::set("power_on1");
    level flag::set("power_on2");
    level flag::set("power_on3");
    level flag::set("power_on4");
    level flag::set("power_on5");
    level flag::set("power_on6");
    level flag::set("all_zones_captured");
    S("All Generators ^2ON"); 
}

pap_settings(call, value) {
    if(call == 1) {
        if( value == -1 ) { value = 5000; alt_cost = 2500; }
        S("PAP Cost set to ^2" + value);
        zbarriers = getentarray("zm_pack_a_punch", "targetname");
        pap_machine = getent("pap_prefab", "prefabname");
        pap_machine_trig = level.pack_a_punch.triggers[0];
        pap_machine1 = pap_machine_trig.pap_machine;
        pap_machine.cost = value;
        pap_machine1.cost = value;
        if( isDefined( alt_cost ) ) { pap_machine.aat_cost = alt_cost; pap_machine1.aat_cost = alt_cost; }
        else { pap_machine.aat_cost = value; pap_machine1.aat_cost = value; }
        foreach( i in zbarriers) {
            i.cost = value;
            if( isDefined( alt_cost ) ) { i.aat_cost = alt_cost; }
            else { i.aat_cost = value; }
        }
        foreach( i in level.pack_a_punch.triggers) {
            i.cost = value;
            if( isDefined( alt_cost ) ) { i.aat_cost = alt_cost; }
            else { i.aat_cost = value; }
        }
    }
    if(call == 2) { //allow PAP stealing
        level.pack_a_punch.grabbable_by_anyone = 1;
        S("PAP Stealing ^2Enabled");
    }
    if(call == 3) {
        level.pack_a_punch.timeout = value;
        S("Time out set to " + value);
    }
}

setalldebriscost(c) {
    foreach(door in getentarray("zombie_door", "targetname")) {
        door.zombie_cost = c;
        door.cost = c;
        door.player_cost = c;
        door setHintString("^1&&1 ^7: ^5Buy for ^7" + c);
    }
    foreach(door in getentarray("zombie_airlock_buy", "targetname")) {
        door.zombie_cost = c;
        door.cost = c;
        door.player_cost = c;
        door setHintString("^1&&1 ^7: ^5Buy for ^7" + c);
    }
    foreach(door in getentarray("zombie_debris", "targetname")) {
        door.zombie_cost = c;
        door.player_cost = c;
        door.cost = c;
        door setHintString("^1&&1 ^7: ^5Buy for ^7" + c);
    }
    S("All Door Prices Set To ^1" + c);
}

test_tp_cost(val) {
    level.teleport_cost = val;
    S("Cost set to ^1" + val);
}

theater_link_tp() {
    thread AllPower();
    level flag::clear("teleporter_linked");
    level flag::clear("core_linked");
    wait .3;
    level.teleport_cost = 0;
    level notify("hash_1a22222d");
    level flag::set("core_linked");
    wait 0.025;
    level flag::set("teleporter_linked");
    if( level.script == "zm_theater" ) { 
        trigger_name = "trigger_teleport_pad_0";
	    core = getent(trigger_name, "targetname");
        pad = getent(core.target, "targetname");
        pad sethintstring("");
        core sethintstring("ZM_THEATER_USE_TELEPORTER");
    }
    if(IsDefined(level.var_4f3df77f)) {
        level.var_4f3df77f clientfield::set("teleporter_link_cable_mtl", 1);
    }
    thread PlaySound_All("evt_teleporter_activate_finish");
    S("Teleport ^2Linked");
}

OpenAllDebris(){
    if(isDefined(level.OpenAllDebris)) return S("All Debris ^2Already Cleared");
    level.OpenAllDebris=true;
    zombie_debris = GetEntArray("zombie_debris","targetname");
    foreach(debris in zombie_debris) {
        debris.zombie_cost=0;
        debris notify("trigger", self, true);
    }
    S("All Debris ^2Cleared");
}

CollectParts()
{
    foreach(s_craftable in level.zombie_include_craftables)
    {
        foreach(s_piece in s_craftable.a_piecestubs)
        {
            if(isdefined(s_piece.pieceSpawn))
                self zm_craftables::player_take_piece(s_piece.pieceSpawn);
        }
    }
    level._all_parts = true;
    S("Parts ^2Collected^7!");
    self ClearOptionByName("lobby", "Collect All Parts");
}

OpenDoors()
{ if(isDefined(level.all_doors_open)&& !moon_doors_supported())
    return;
    level.all_doors_open = !bool(level.all_doors_open);
    types                = array("zombie_door","zombie_airlock_buy");
    foreach(type in types)
    {zombie_doors=GetEntArray(type,"targetname");
        for(i=0;i<zombie_doors.size;i++)
        { if(zombie_doors[i]._door_open==1 && !level.all_doors_open)zombie_doors
            [i] thread SetDoorsClosed();
            else  if(zombie_doors[i]._door_open==0 && level.all_doors_open)zombie_doors[i]
            thread SetDoorsOpen();
        }
    }
}
moon_doors_supported(){array=array("zm_sumpf","zm_asylum","zm_factory","zm_theater","zm_cosmodrome");if(isInArray(array,GetDvarString("mapname")))return true;return false;}
SetDoorsOpen(){while(isdefined(self.door_is_moving)&& self.door_is_moving)wait .05;self zm_blockers::door_opened(0);}
SetDoorsClosed(Bool){while(isdefined(self.door_is_moving)&& self.door_is_moving)wait .05;self zm_blockers::door_opened(0);if(!isDefined(Bool)){all_trigs=GetEntArray(self.target,"target");foreach(trig in all_trigs){cost =(isdefined(self.zombie_cost)? self.zombie_cost : 1000);trig zm_utility::set_hint_string(trig,"default_buy_door",cost);trig TriggerEnable(1);}}}


CivilProtector()
{
    level flag::set("police_box_ready");
    level.ai_robot_remaining_cost = -2000;
    S("Civil Protector ^2Ready");
    
    level waittill("police_box_in_use");
    S("Spawning Robot...");
}
    
AllPower()
{
    level flag::set("power_on");
    power_trigs = GetEntArray("use_elec_switch", "targetname");
    foreach(trig in power_trigs)
    {
        if(isdefined(trig.script_int))
        {
            level flag::set("power_on" + trig.script_int);
            level clientfield::set("zombie_power_on", trig.script_int);
        }
    }
    foreach(obj in array("elec", "power", "master")) // thanks feb
    {
        trig = getEnt("use_" + obj + "_switch", "targetname");
        if(isDefined(trig))
            trig notify("trigger", level.players[0]);
    }
    S("Power ^2Enabled");
    level._power_done = true;
    self ClearOptionByName("Map Progress", "Turn On Power");
}

AllBoxStates()
{
    if(!isDefined(level.show_all_boxes))
    {
        level.show_all_boxes = true;
        foreach(chest in level.chests)
        {
            chest.hidden = 0;
            chest thread [[level.pandora_show_func]]();
            chest.zbarrier zm_magicbox::set_magic_box_zbarrier_state("initial");
        }
        S("All Boxes ^2Showing");   
    }
    else
    {
        level.show_all_boxes = undefined;
        foreach(chest in level.chests)
            chest thread zm_magicbox::hide_chest();
        S("All Boxes ^2Hidden");
    }
}

disable_joker()
{
    if(isDefined(level.show_all_boxes))
        return self iPrintLnBold("Cannot turn this off when Show all boxes is enabled!");
    if(GetDvarString("magic_chest_movable") == "1")
    {
        level.joker_disabled = true;
        setDvar("magic_chest_movable", "0");
        S("Teddy Bear Disabled");
    }
    else 
    {
        level.joker_disabled = undefined;
        setDvar("magic_chest_movable", "1");
        S("Teddy Bear Enabled");
    }
}

teleport_box()
{
    while( level.chests[level.chest_index]._box_open && isDefined( level.chests[level.chest_index]._box_open ) || level flag::get("moving_chest_now"))
        wait .1;
    if( isDefined( level.custom_chest ) )
    {
        level notify("weapon_box_reset");
        level.custom_chest = undefined;
        return;
    }

    box = level.chests[ level.chest_index ];
    box thread do_teleport_box( box.zbarrier.origin, true ); //reset origin
    box thread do_teleport_box( self.origin ); //new origin
    level.custom_chest = true;
    SR("Box is Coming to You");
}

do_teleport_box( origin, wait )
{
    if( isDefined( wait ) )
        level util::waittill_any("weapon_fly_away_end", "weapon_box_reset");

    self.origin = origin;
    self.zbarrier.origin = origin;
    self.unitrigger_stub.origin = origin + (0,0,50);

    self zm_magicbox::get_chest_pieces();

    if( isDefined( wait ) )
        return;
    self zm_magicbox::hide_chest();
    wait 2;
    self zm_magicbox::show_chest();
}

move_magic_box()
{
    SR("Box is Moving");
    level flag::set("moving_chest_now");
    level.chests[level.chest_index].zbarrier.chest_moving = 1;

    level.chests[level.chest_index] thread zm_magicbox::treasure_chest_move( self );
    level notify("weapon_fly_away_start");
    wait .1;
    level notify("weapon_fly_away_end");
    while( level flag::get("moving_chest_now") )
        wait .05;
    SR("Box Has Moved");
}

free_traps() {
    traps = getentarray("zombie_trap", "targetname");
    foreach( t in traps ) {
        t flag::clear("flag_cooldown");
	    t._trap_cooling_down = 0;
        t.zombie_cost = 0; //1000
        wait 0.1;
        for(i = 0; i < t._trap_use_trigs.size; i++) {
            t._trap_use_trigs[i] sethintstring("^1&&1 ^7: ^5Trigger for Free");
        }
    }
    S("All Traps are ^2Free");
}

free_wallbuys()
{
    if( !IsDefined( level.free_wallbuys ) ) {
        level.free_wallbuys = true;
        S("Wall Buys Are Free");
    }
    else {
        level.free_wallbuys = undefined;
        S("Wall Buys Are Default");
    }
    foreach( spawn in level._spawned_wallbuys )
    {
        if(!IsDefined( level.zombie_weapons[ spawn.weapon ].o_cost ))
            level.zombie_weapons[ spawn.weapon ].o_cost = level.zombie_weapons[ spawn.weapon ].cost;
        level.zombie_weapons[ spawn.weapon ].cost = isDefined(level.free_wallbuys) ? 0 : level.zombie_weapons[ spawn.weapon ].o_cost;
        hintstring = isDefined( level.free_wallbuys ) ? "^1&&1 ^5Free wall buy" : "&&1 ^5To buy - Cost ^7: ^1" + level.zombie_weapons[ spawn.weapon ].cost;
        level.zombie_weapons[ spawn ] sethintstring(hintstring);
    }
}

DoPowerup_DropChance(mode, num)
{
    if( mode == 0 ) //reset
    {
        level.dropchance = undefined;
        S("Drop Chance Reset");
    }
    if( mode == 1 ) 
    {
        level.dropchance = num;
        S("PowerUp Drop Chance set to ^2" + num);
    }
}

disable_powerup( powerup_name )
{
    powerup = level.zombie_powerups[powerup_name].func_should_drop_with_regular_powerups;
    if([[ powerup ]]()) {
        level.zombie_powerups[powerup_name].func_should_drop_with_regular_powerups = zm_powerups::func_should_never_drop;
        S("^2Enabled");
    }
    else {
        level.zombie_powerups[powerup_name].func_should_drop_with_regular_powerups = zm_powerups::func_should_always_drop;
        S("^1Disabled");
    }

    all_disabled = true;
    foreach( powerup_name in getArrayKeys(level.zombie_include_powerups) )
    {
        powerup = level.zombie_powerups[powerup_name].func_should_drop_with_regular_powerups;
        if([[ powerup ]]())
            all_disabled = false;
    }

    level flag::set("zombie_drop_powerups");
    if(all_disabled)
        level flag::clear("zombie_drop_powerups");
}

DoRandom_PowerupDrop( chance = undefined )
{
    if(isDefined(level.ModdedLobby)) return;
    if( !isDefined( chance ) ) {
        chance = isDefined( level.dropchance ) ? RandomInt(level.dropchance) : RandomInt ( 20 );
    } else {
        chance = RandomInt ( chance );
    }
    p = GetArrayKeys(level.zombie_powerup_array);
    type = RandomInt( p.size );
    drop = level.zombie_powerup_array[type];
    playable_area = getentarray("player_volume", "script_noteworthy");
    valid_drop = 0;
	for(i = 0; i < playable_area.size; i++)
	{
		if(self istouching(playable_area[i]))
		{
			valid_drop = 1;
			break;
		}
	}
    if( isDefined( level.ice_uem_morexp ) ) {
        chance = RandomInt(14);
        if( chance == 1 && valid_drop == 1 ) {
            self zm_powerups::specific_powerup_drop("xp_drop", self.origin);
        }
    }
    if( chance == 0 && valid_drop == 1 )
    { 
        self zm_powerups::specific_powerup_drop(drop, self.origin);
    }
}

DoRandom_Liquid() {
    if( !isDefined(level.random_liquid_amount) ) return;
    else {
        amount = isDefined( level.random_liquid_amount ) ? level.random_liquid_amount : RandomIntRange(2, 12);
        chance = isDefined( level.liquidchance ) ? RandomInt(level.liquidchance) : RandomInt ( 44 );
        if(level.liquidchance == 0) {
            chance = 0;
        }
        
        
        if( chance == 0) {
            //S(amount + " Liquid Given");
            self GiveLoot(self, !SessionModeIsMultiplayerGame(), SessionModeIsMultiplayerGame() ? 0 : amount);
        }
    }
}

Set_Liquid_offset(val1, val2)
{
    //set liquid amount
    if(val1 == 0) {
        if(val2 < 0) {
            level.random_liquid_amount = undefined;
            S("Liquid Drop Amount ^2RESET");
            return;
        }
        level.random_liquid_amount = val2;
        S("Liquid Drop Amount Set to " + val2);
    }
    //set liquid chance
    if(val1 == 1) {
        if(val2 < 0) {
            level.liquidchance = undefined;
            S("Liquid Drop Chance ^2RESET");
            return;
        }
        level.liquidchance = val2;
        S("Liquid Drop Chance Set to ^11 ^7out of " + val2);
    }
}

Do_PointsMult(mode, points = 50, player = self)
{
    if( mode == 0 ) //on actor death
    {
        points = isDefined( level.cust_points_mult ) ? level.cust_points_mult : 50;
        if( player IsTestClient() ) {
            foreach(p in level.players) {
                if( p IsTestClient() ) continue;
                p zm_score::add_to_player_score(points);
            }
        } else {
            player zm_score::add_to_player_score(points);
        }
        
    }
    if( mode == 3 ) { //on actor damage
        points = isDefined( level.cust_points_mult ) ? level.cust_points_mult : 10;
        if( player IsTestClient() ) {
            foreach(p in level.players) {
                if( p IsTestClient() ) continue;
                p zm_score::add_to_player_score(points);
            }
        } else {
            if(!isDefined(level.cust_points_mult)) return;
            player zm_score::add_to_player_score(points);
        }
    }
    if( mode == 1 ) // set multiplier
    {
        level.cust_points_mult = points;
        S("Point Multiplier set to ^2" + points);
    }
    if( mode == 2 )
    {
        level.cust_points_mult = undefined;
        S("Point Multiplier ^1OFF");
    }
}

AdjustPoints(points)
{
    if(points >= 0)
    {
        self zm_score::add_to_player_score(points);
        S("Adjusted points by ^2" + points);
    }
    else
    {
        self zm_score::minus_to_player_score(-1 * points);
        S("Adjusted points by ^1" + points);
    }
}

cli_AdjustPoints(player, points)
{
    if(points >= 0)
    {
        player zm_score::add_to_player_score(points);
        player iPrintLnBold("Adjusted points by ^2" + points);
    }
    else
    {
        player zm_score::minus_to_player_score(-1 * points);
        player iPrintLnBold("Adjusted points by ^1" + points);
    }
}

powerup_magnet( player = self )
{
    if(!isDefined( player.powerup_magnet ))
    {
        player.powerup_magnet = true;
        player thread do_powerup_magnet();
        S("Powerup Magnet ^2Enabled");
    }
    else 
    {
        player.powerup_magnet = undefined;
        player notify("powerup_magnet");
        S("Powerup Magnet ^1Disabled");
    }
}

do_powerup_magnet( player = self )
{
    self endon("death");
    self endon("disconnect");
    self endon("powerup_magnet");

    while(isdefined( player.powerup_magnet ))
    {
        if( !isDefined(player.powerup_magnet) ) return;
        a_powerups = util::get_array_of_closest( player.origin, level.active_powerups, undefined, undefined, 800 );
        if( isDefined( a_powerups ) && a_powerups.size > 0 )
        {
            
            foreach( index, powerup in a_powerups )
            {
                //self iPrintLnBold(powerup.powerup_name);
                if( isDefined( level.ice_powerup_filter[powerup.powerup_name] ) ) {
                    ice_powerup_delete( powerup );
                    //powerup thread moveToOriginOverTime( powerup.origin + (0,0,3000), 2, powerup, (0,0,33) );
                    continue;
                }
                else {
                    if(isDefined( powerup.a_is_picked_up ))
                        continue;

                    powerup thread moveToOriginOverTime( player.origin + (0,0,33), .6, player, (0,0,33) );
                    powerup.a_is_picked_up = true;
                }
            }
        }
        wait .2;
    }
}

powerup_filter( type ) {
    if( !isDefined( level.ice_powerup_filter[type] ) ) {
        level.ice_powerup_filter[type] = true;
        S("Now Filtering ^2" + type + " ^7Powerup");
    } else {
        level.ice_powerup_filter[type] = undefined;
        S("Not Longer Filtering ^2" + type + " ^7Powerup");
    }
}

PerksDownedToggle()
{
    self._retain_perks = self GetToggleState("Perks While Downed");
}

AllPerksDownedToggle()
{
    foreach(player in level.players)
    {
        player._retain_perks = player GetToggleState("All Perks While Downed");
    }
}

AllDownPlayer(player)
{
    foreach(player in level.players)
    {
        if( icedev(player) )
        {
            return S("^5DEVELOPER PROTECTED");
        }
        player disableInvulnerability();
        player dodamage(player.health + 1, player.origin);
    }
    S("Player ^1Downed");
}

LostPerkOverride(perk)
{
    if(isdefined(level.old_lost_perk))
        self [[ level.old_lost_perk ]](perk);
    
    if(isdefined(self._retain_perks) && self._retain_perks)
    {
        if(zm_perks::use_solo_revive() && perk == "specialty_quickrevive")
        {
            level.solo_game_free_player_quickrevive = 1;
        }
        wait(0.05);
        self thread zm_perks::give_perk(perk, 0);
    }
}

DownPlayer(player = self, devskip = true)
{
    if( devskip ) {
        if( icedev(player) ) {
            return S("Can't Troll Developer");
        }
    }
    wait 0.025;
    player thread CloseMenu();
    wait 0.025;
    player disableInvulnerability();
    player dodamage(player.health + 1, player.origin);
    S(player.name + " ^1Downed");
}

ZM_RevivePlayer(player)
{
    player zm_laststand::auto_revive(self);
    S("Player ^1Revived");
}

SummonPerks()
{
    vending_triggers = getentarray( "zombie_vending", "targetname" );
    machines         = [];
    i                = 0;
    max              = vending_triggers.size;
    for(j = 0; j < max; j++)
    {
        trig = vending_triggers[j];
        machine = getent(trig.target, "targetname");
        origin = self GetOrigin() + ((150,150,1) * (cos( (i / max) * 360 ), sin( (i / max) * 360 ), 0));
        machine MoveTo( origin, .1);
        machine.angles = VectorToAngles( self GetOrigin() - origin ) + (0, 90, 0);
        trig.origin = origin;
        trig.script_origin = origin;
        i++;
    }
}

RainPowerups()
{
    self endon("disconnect");
    level endon("end_game");
    while(self GetToggleState("Rain Powerups"))
    {
        origin = ((self.origin[0] + randomIntRange( -1000,1001)), (self.origin[1] + randomIntRange( -1000,1001)),(self.origin[2] + 2500));
        obj    = level zm_powerups::specific_powerup_drop(zm_powerups::get_next_powerup(), origin);
        if(isdefined(obj))
            obj thread PowerupDropThenDelete();
    }
}
    
PowerupDropThenDelete()
{
    self PhysicsLaunch();
    wait 15;
    self delete();
}

SpawnZombieArray(player, count = 0)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if(!isdefined(player))
        return;
    
    S("Spawning Zombies");
    for(i = 0; i < count; i++)
    {
        self thread SpawnZombie(player);
        wait .25;
    }

    S("Spawning ^2Complete");
}

SpawnBossZomb(player = self) {
    //thread KillAllZombies();
    //SimpleToggle( "No Zombie Spawns", ::ToggleZombSpawns, ::ToggleZombSpawns );
    //level waittill("ice_allzkilled");
    //level.zombie_total = 0;
    thread SpawnZombie(player, true);
    iPrintLnBold("ZOMBIE BOSS SPAWNED ^7!");
}

SpawnZombie(player, boss = false)
{
    if(!isdefined(player))
        return;
    
    direction = player getplayerangles();
    direction_vec = anglesToForward(direction);
    eye = player geteye();

    direction_vec = VectorScale(direction_vec, 10);
    trace = bullettrace(eye, eye + direction_vec, 0, undefined);

    if(isdefined(level.zombie_spawners))
    {
        if(isdefined(level.fn_custom_zombie_spawner_selection))
        {
            spawner = [[level.fn_custom_zombie_spawner_selection]]();
        }
        else if(isdefined(level.use_multiple_spawns) && level.use_multiple_spawns)
        {
            if(isdefined(level.spawner_int) && (isdefined(level.zombie_spawn[level.spawner_int].size) && level.zombie_spawn[level.spawner_int].size))
            {
                spawner = Array::random(level.zombie_spawn[level.spawner_int]);
            }
            else
            {
                spawner = Array::random(level.zombie_spawners);
            }
        }
        else
        {
            spawner = Array::random(level.zombie_spawners);
        }
        ai = zombie_utility::spawn_zombie(spawner, spawner.targetname);
    }

    if (isDefined(ai))
    {
        wait 0.25;

        ai.origin = trace["position"];
        ai.angles = player.angles + vectorScale((0, 1, 0), 180);
        ai zombie_utility::set_zombie_run_cycle("run");

        ai forceteleport(player GetTraceOrigin(), player.angles + vectorScale((0, 1, 0), 180));
        wait .1;
        ai.find_flesh_struct_string = "find_flesh";
        ai doDamage(1, ai.origin, player);
        if(boss == true) {
            health = ( 5000 * get_roundnumber() );
            ai.maxhealth    = health;
            ai.health       = health;
            ai.ice_isBoss   = true;
            ai.allowpain    = false;
            ai.no_gib       = true; 
            ai.lightning_chain_immune = 1;
            ai.ignore_round_robbin_death = 1;
            ai.is_immune_to_knockdown = 1;
            ai.ignoresuppression = 1;
            ai thread clientfield::set( "zm_aat_turned", 1 );
            ai zombie_utility::set_zombie_run_cycle("sprint");
            ai.ice_turned = true;
            while( isDefined(ai) ) wait 0.5;
            iPrintLnBold("Boss Defeated!");
        }
    }
}

setaispeed(speed) {
    foreach(ai in GetAITeamArray(level.zombie_team)) {
        ai zombie_utility::set_zombie_run_cycle(speed);
    }
}

do_zombiespeed(speed) {
    self.custom_zombie_speed = undefined;
    wait .5;
    if(speed == 0) {
        self.custom_zombie_speed = true;
        setaispeed("walk");
        S("Zombie Speed set to ^2WALK");
    }
    if(speed == 1) {
        self.custom_zombie_speed = true;
        setaispeed("run");
        S("Zombie Speed set to ^2RUN");
    }
    if(speed == 2) {
        self.custom_zombie_speed = true;
        setaispeed("sprint");
        S("Zombie Speed set to ^2SPRINT");
    }
    while(IsDefined(self.custom_zombie_speed)) {
        if(speed == 0) {
            setaispeed("walk");
        }
        if(speed == 1) {
            setaispeed("run");
        }
        if(speed == 2) {
            setaispeed("sprint");
        }
        wait 1;
    }
    if(speed == 5) {
        self.custom_zombie_speed = undefined;
        setaispeed("walk");
        S("Zombie Speed set to ^2reset");
    }
}
    
Getzombeaistring() {
        foreach(ai in GetAITeamArray(level.zombie_team)) {
            if (isDefined(ai))
            {
                if(IsDefined(ai.find_flesh_struct_string)) {S("hasflesh  "+  ai.find_flesh_struct_string);}
                if(IsDefined(ai.script_string)) {S("script  "+ ai.script_string);}
            }
            wait 1;
        }
}

ice_esp_prototype() 
{
    level endon("ice_stop_z_esp");
    level endon("game_ended");
    if( !isDefined( level.ice_z_esp ) ){
        level.ice_z_esp = true;
        S("Zombie ESP ^2Enabled");
        while( isDefined( level.ice_z_esp ) ) {
            foreach(ai in GetAITeamArray(level.zombie_team)) {
                if( isDefined(ai.ice_turned) ) continue;
                if(IsDefined(ai)) {
                    ai thread clientfield::set( "zm_aat_turned", 1 );
                    ai.ice_turned = true;
                }
            }
            wait 2;
        }

    } else {
        level.ice_z_esp = undefined;
        S("Zombie ESP ^1Disabled");
        level notify("ice_stop_z_esp");
    }
}

makeallturned(amount) 
{
    i = 0;
    foreach(ai in GetAITeamArray(level.zombie_team)) {
        if(IsDefined(ai)) {
            i++;
            if(i > amount) return;
            ai.team                      = "allies";
            ai.aat_turned                = true;
            ai.n_aat_turned_zombie_kills = 0;
            ai.allowDeath                = false;
            ai.allowpain                 = false;
            ai.no_gib                    = true; 
            ai zombie_utility::set_zombie_run_cycle( "sprint" );
            ai thread clientfield::set( "zm_aat_turned", 1 );
        }
    }
}
    
bugfix_testfunc() {
    foreach(ai in GetAITeamArray(level.zombie_team)) {
        ai.ai_state                              = "find_flesh";
        ai.ai.zombie_think_done                  = 1;
        ai.completed_emerging_into_playable_area = 1;
        ai.barricade_enter                       = false;
    }
}

bugfix_testfunc1() {
    foreach(ai in GetAITeamArray(level.zombie_team)) {
        if( ai.zombie_bad_path == true ) {
           ai DoDamage( ai.health + 90, ai.origin );
           S("i was killed");
        }
        ai.ai_state                              = "zombie_think";
        ai.ai.zombie_think_done                  = 0;
        ai.completed_emerging_into_playable_area = 0;
        //ai.barricade_enter                       = true; 
        ai notify( "bhtn_action_notify", "teardown" );
    }
}

toggle_unlimited_round() {
    if( !isDefined( level.ice_inf_round ) ) {
        level.ice_inf_round = true;
        S("Unlimited Zombies ^2Enabled");
        while( isDefined( level.ice_inf_round ) ) {
            if( !isDefined( level.ice_inf_round ) ) return;
            if( level.zombie_total < 100 ) level.zombie_total = 100;
            wait 2;
        }
    } else {
        level.ice_inf_round = undefined;
        level.zombie_total = 0;
        S("Unlimited Zombies ^1Disabled");
    }
}

ice_toggle_quad_blur( player = self ) {
    if( !isDefined( level.ice_no_quad_blur ) ) {
        level.ice_no_quad_blur = true;
        level endon("ice_stop_no_quad_blur");
        S("No Quad Blur ^2Enabled");
        thread player_quad_blur_cancel(player);
        while( isDefined( level.ice_no_quad_blur ) ) {
            foreach( z in GetAITeamArray(level.zombie_team) ) {
                z.death_explo_radius_zomb = 0;
                z.death_explo_radius_plr = 0;
                z.death_explo_damage_zomb = 0;
                z.death_gas_radius = 10;
            }
            wait 5;
        }
    } else {
        level.ice_no_quad_blur = undefined;
        level notify("ice_stop_no_quad_blur");
        S("No Quad Blur ^1Disabled");
    }
}

player_quad_blur_cancel( player ) {
    level endon("ice_stop_no_quad_blur");
    player endon("disconnect");
    while( isDefined( level.ice_no_quad_blur ) ) {
        visionset_mgr::deactivate("overlay", "zm_ai_quad_blur", player);
        wait 0.025;
    }
}

BugFix_ZombBar() {
    
    //in_enabled_playable_area()  bool
    //?zm_spawner::zombie_complete_emerging_into_playable_area();
    
    FF                       = "find_flesh";
    think                    = "zombie_think";
    self.custom_spawn_origin = self.origin;
    custom_origin            = self.custom_spawn_origin;
    if ( !IsDefined( level.playable_areas ) )
    {
        level.playable_areas = GetEntArray("player_volume", "script_noteworthy" );
    }
    if(!IsDefined(self.BugFix_ZombBar)){
        S("Zombie Spawn ^2SET");
        thread KillAllZombies();
        self.BugFix_ZombBar = true;
        while(isdefined(self.BugFix_ZombBar)) {
            foreach(ai in GetAITeamArray(level.zombie_team)) {
                if (isDefined(ai))
                {
                    //ai.completed_emerging_into_playable_area
                    //ai zombie_utility::set_zombie_run_cycle("run");
                    //ai.find_flesh_struct_string = "find_flesh";
                    if(ai.completed_emerging_into_playable_area != 1) {
                        //S(ai.completed_emerging_into_playable_area);
                        ai.find_flesh_struct_string = FF;
                        ai forceteleport( custom_origin, vectorScale((0, 1, 0), 180));
                        ai.ai_state = FF;
                    }
                    wait 4;
                }
            }
            wait 5;
        }
    } else {
        self.BugFix_ZombBar = undefined;
        S("Zombie Custom Spawn ^1OFF");
    }
}

Electricute_All_Zombies(player = self) {
    S("All Zombies ^2Zapped");
    foreach(z in GetAITeamArray(level.zombie_team)) {
        Electric_Damage_CallBack(player, z);
    }
}

KillAllZombies()
{
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        if(isdefined(zombie))
        {
            zombie dodamage(zombie.maxhealth + 666, zombie.origin, self);
            zombie kill();
        }
    }
    wait 0.2;
    level notify("ice_allzkilled");
    S("All Zombies ^1Killed");
}

AllZMToCrosshair()
{
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        zombie forceteleport(self GetTraceOrigin(), self.angles + vectorScale((0, 1, 0), 180));
    }
    S("All Zombies ^2Teleported");
}

AllZMtospawn()
{
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        zombie forceteleport( (0, 1, 0), vectorScale((0, 1, 0), 180));
    }
    S("All Zombies ^2Teleported");
}

AllZMToMe(player = self)
{
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        zombie forceteleport(player GetTraceOrigin(100), player.angles + vectorScale((0, 1, 0), 180));
    }
    S("All Zombies ^2Teleported");
}

ToggleZombSpawns()
{
    state = self GetToggleState("No Zombie Spawns");
    if(state)
    {
        level flag::clear("spawn_zombies");
    }
    else
    {
        level flag::set("spawn_zombies");
    }
    level.zombie_total=0;
    level thread zm_powerups::specific_powerup_drop("nuke", self.origin);
}

ZStack()
{
    zombies = getaiteamarray(level.zombie_team);
    Zombiex = zombies[randomint(zombies.size)];
    Zombiex thread DelinkZombsOnDeath();
    if(!isdefined(zombiex))
        return;
    height = 70;
    foreach(zombie in zombies)
    {
        zombie EnableLinkTo();
        if(zombie == zombiex || bool(zombie.chained))
            continue;
        zombie forceteleport(zombiex GetOrigin() + height, zombiex.angles);
        zombie LinkTo(zombiex, "tag_origin", (0,0,height));
        zombie.chained = true;
        height += 70;
    }
    S("Zombies ^2Stacked");
}

DelinkZombsOnDeath()
{
    self waittill("death");
    foreach(zombie in getaiteamarray(level.zombie_team))
        zombie unlink();
}
    
ZControl()
{
    self endon("disconnect");
    zombies = GetAITeamArray(level.zombie_team);
    index   = randomint(zombies.size);
    zombiex = zombies[index];
    self setorigin(zombiex GetOrigin());
    self.angles = zombiex.angles;
    zombiex EnableInvulnerability();
    zombiex.maxhealth = 999999;
    zombiex.health = 999999;
    zombiex SetPlayerCollision(false);
    zombiex LinkTo(self);
    zombiex notsolid();
    self hide();
    self.ignoreme = true;
    self EnableInvulnerability();
    self setclientthirdperson(true);
    text = self createText("default", 1.1, 1, "^5Press ^2[{+actionslot 3}] ^5to switch zombie\n^5Press ^2[{+actionslot 4}] ^5to Unlink", "TOPLEFT", "MIDDLE", -280, -230, 1, quickcolor);
    self.z_control_hint = text;

    wait 1;
    while(self GetToggleState("Control a Zombie"))
    {
        if(!isDefined(zombiex)) {
            zombiex DisableInvulnerability();
            zombiex DoDamage(zombiex.maxhealth + 1, zombiex GetOrigin());
            zombiex unlink();
            self show();
            self.ignoreme = false;
            self setclientthirdperson(false);
            self.z_control_hint destroy();
            self DisableInvulnerability();
            SimpleToggle("Control a Zombie");
            return;
        }
        if(self actionslotthreebuttonpressed())
        {
            index--;
            if(index < 0 || index > getaiteamarray(level.zombie_team).size)
                index = getaiteamarray(level.zombie_team).size - 1;
            zombiex DisableInvulnerability();
            zombiex DoDamage(zombiex.maxhealth + 1, zombiex GetOrigin());
            zombiex unlink();
            zombiex = getaiteamarray(level.zombie_team)[index];
            self setorigin(zombiex GetOrigin());
            self.angles = zombiex.angles;
            zombiex EnableInvulnerability();
            zombiex.maxhealth = 999999;
            zombiex.health = 999999;
            zombiex SetPlayerCollision(false);
            zombiex LinkTo(self);
            zombiex notsolid();
            self.ignoreme = true;
            while(self actionslotthreebuttonpressed())
            {
                wait .0125;
                waittillframeend;
            }
        }
        else if(self actionslotfourbuttonpressed())
        {
            index++;
            if(index > getaiteamarray(level.zombie_team).size)
                index = 0;
            zombiex DisableInvulnerability();
            zombiex DoDamage(zombiex.maxhealth + 1, zombiex GetOrigin());
            zombiex unlink();
            zombiex = getaiteamarray(level.zombie_team)[index];
            self setorigin(zombiex GetOrigin());
            self.angles = zombiex.angles;
            zombiex EnableInvulnerability();
            zombiex.maxhealth = 999999;
            zombiex.health = 999999;
            zombiex SetPlayerCollision(false);
            zombiex LinkTo(self);
            zombiex notsolid();
            self.ignoreme = true;
            while(self actionslotfourbuttonpressed())
            {
                wait .0125;
                waittillframeend;
            }
        }
        zombiex.angles = self.angles;
        wait .0125;
        waittillframeend;
    }
    zombiex DisableInvulnerability();
    zombiex DoDamage(zombiex.maxhealth + 1, zombiex GetOrigin());
    zombiex unlink();
    self show();
    self.ignoreme = false;
    SimpleToggle("Control a Zombie");
    self.z_control_hint destroy();
    self DisableInvulnerability();
    self setclientthirdperson(false);
}

ToggleZombieSuperMelee()
{
    level.zm_super_melee = !bool(level.zm_super_melee);
    
    if(level.zm_super_melee)
    {
        foreach(player in level.players)
            player thread ZKnockback();
    }
    
    S("Zombie Super Melee " + (level.zm_super_melee ? "^2Enabled" : "^1Disabled"));
}

ZKnockback()
{
    self endon("disconnect");
    while(level.zm_super_melee)
    {
        self waittill("damage", amount, attacker);
        
        if(!level.zm_super_melee)
            return;
        
        if(isDefined(attacker) && attacker.is_zombie)
        {
            self setorigin(self.origin);
            self SetVelocity(((AnglesToForward(VectorToAngles(self Getorigin() - attacker GetOrigin())) + (0,0,5)) * (1337,1337,350)));
        }
    }
}

ToggleZMExploders()
{
    level.zm_exploders = !bool(level.zm_exploders);
    S("Zombie Terrorists " + (level.zm_exploders ? "^2Enabled" : "^1Disabled"));
}

ToggleZMSpooky()
{
    level.zm_spooky = !bool(level.zm_spooky);
    S("Spooky Zombies " + (level.zm_spooky ? "^2Enabled" : "^1Disabled"));
}

ZmExploder()
{
    if(bool(level.zm_exploders))
        self thread ZDontTouchMe();
    if(bool(level.zm_spooky))
        self thread ZSp00ky();
}
    
ZDontTouchMe()
{
    self util::waittill_any("zombie_melee", "death");
    magicBullet(GetWeapon("launcher_standard_upgraded"), self GetEye(), self.origin, self);
    
    RadiusDamage(self GetOrigin(), 250, 999999, 999999, self);
}

ZSp00ky()
{
    self endon("death");
    self thread ZRSpook();
    while(bool(level.zm_spooky))
    {
        self hide();
        self stopsounds();
        self util::waittill_any("zombie_melee", "rspook");
        self show();
        wait .25;
    }
}

ZRSpook()
{
    self endon("death");
    val = 0;
    while(bool(level.zm_spooky))
    {
        val = randomintrange(2, 4);
        wait val;
        self notify("rspook");
    }
}

FloatingZombies()
{
    if(!isDefined(self.FloatingZombies))
    {
        self.FloatingZombies = true;
        setDvar("phys_gravity", 100);
        S("Floating Zombies ^2Enabled");
    }
    else 
    {
        self.FloatingZombies = undefined;
        setDvar("phys_gravity", -800);
        S("Floating Zombies ^1Disabled");
    }
}

ChangeBoxPrice(value)
{
    foreach(mbox in level.chests)
    {
    mbox.zombie_cost = int(value);
    }
    S("Box cost set to :^2"+value);
}

ToggleAutoRes()
{
    while(self GetToggleState("Auto-Revive Players"))
    {
        foreach(player in level.players)
        {
            if(player laststand::player_is_in_laststand())
                self PO_Trigger(7);
        }
        wait 1;
    }
}

HeadLess()
{
        Zombz = GetAiSpeciesArray("axis","all");
        for(i=0; i < Zombz.size; i++)
        {
            Zombz[i] DetachAll();
        }
        S("Zombies Are ^2Headless!");
}

ice_free_bgb_machine() {
    level.var_f02c5598 = 0; //1000
    level.var_e1dee7ba = 0; //10
    level.var_1485dcdc = 0; //2
    self.bgb_machine_uses_this_round = 0;
    for(i = 0; i < level.bgb_machines.size; i++)
	{
		level.bgb_machines[i].base_cost = 0;
	}
    S("Free Gobble Machines ^2Enabled");
}
    
FreeShopping(player = self)
{
    if(!isDefined(player.FreeStuff))
    {
        player.FreeStuff = true;
        player thread bgb::func_b107a7f3("zm_bgb_shopping_free", 0);
        player bgb::register("zm_bgb_shopping_free", "time", 99999, undefined, undefined, undefined, undefined);
        S(player.name + " Free Shopping ^2ENABLED");
        player notify("update_quickUI");
    }
    else
    {   
        player.FreeStuff = undefined;
        player thread bgb::func_b107a7f3("zm_bgb_shopping_free", 0);
        player bgb::register("zm_bgb_shopping_free", "time", 2, undefined, undefined, undefined, undefined);
        S(player.name + " Free Shopping ^1DISABLED");
        player notify("update_quickUI");
    }
}

toggle_unlimited_ammo(player = self)
{
    if(!isDefined(player.unlimited_ammo))
    {
        player.unlimited_ammo = true;
        thread SimpleToggle("Infinite Ammo", ::InfiniteAmmo);
        player notify("update_quickUI");
        ice_uem_xp_disable(player);
    }
    else 
    {
        thread SimpleToggle("Infinite Ammo", ::InfiniteAmmo);
        player.unlimited_ammo = undefined;
        player notify("update_quickUI");
    }
}

toggle_demi_reduced( player = self ) {
    if( !isdefined( player.ice_demigod_reduced ) ) {
        //ice_uem_xp_disable( player );
        player.ice_demigod_reduced = true;
        S("DemiGod Reduced Damage ^2Enabled");
    } else {
        player.ice_demigod_reduced = undefined;
        S("DemiGod Reduced Damage ^1Disabled");
    }
}

toggle_demi()
{
    if(!isdefined(self.demigodd))
    {   
        ice_uem_xp_disable( self );
        PERK_JUGGERNOG = 230;
        self.demigod = true;
        self.demigodd = true;
        self.health = 230;
        self.maxhealth = 230;
        self.n_player_health_boost = 230;
        self notify("update_quickUI");
        S("DemiGod ^2ON");
    }
    else 
    {
        self.demigod = false;
        self.demigodd = undefined;
        self notify("demigod_off");
        self.health = 100;
        self.maxhealth = 100;
        self.n_player_health_boost = 100;
        self notify("update_quickUI");
        S("DemiGod ^1OFF");
    }
}

player_demigod(player, val)
{
    if(val == 1) { //all players
        foreach(player in level.players) {
            if(!isdefined(player.demigoddall)) {   
                player.demigoddall           = true;
                PERK_JUGGERNOG               = 500;
                player.demigod               = false;
                player.demigodd              = undefined;
                player.health                = 500;
                player.maxhealth             = 500;
                player.n_player_health_boost = 500;
                player notify("update_quickUI");
                IPrintLnBold("^3"+ player.name + "^7 DemiGod ^2ON");
            }
            else {
                player.demigoddall = undefined;
                player.demigod = false;
                player.demigodd = undefined;
                player notify("demigod_off");
                player.health = 100;
                player.maxhealth = 100;
                player.n_player_health_boost = 100;
                player notify("update_quickUI");
                IPrintLnBold("^3"+ player.name + "^7 DemiGod ^1OFF");
            }
        }
    }
    if( val == 0) { //one player
        if(!isdefined(player.demigodd))
        {   PERK_JUGGERNOG = 500;
            player.demigod               = true;
            player.demigodd              = true;
            player.health                = 500;
            player.maxhealth             = 500;
            player.n_player_health_boost = 500;
            player notify("update_quickUI");
            IPrintLnBold("^3"+ player.name + "^7 DemiGod ^2ON");
        }
        else 
        {
            player.demigod = false;
            player.demigodd = undefined;
            player notify("demigod_off");
            player.health = 100;
            player.maxhealth = 100;
            player.n_player_health_boost = 100;
            player notify("update_quickUI");
            IPrintLnBold("^3"+ player.name + "^7 DemiGod ^1OFF");
        }
    }
}

toggle_noclip()
{
    if(!isDefined(self.has_noclip))
    {
        thread SimpleToggle("No Clip", ::ANoclipBind);
        self.has_noclip = true;
    }
    else
    {
        thread SimpleToggle("No Clip", ::ANoclipBind);
        self.ice_noclip_text destroy();
        self.has_noclip = undefined;
    }
}

toggle_superspeed()
{
    if(!isDefined(self.has_superspeed))
    {
        self.has_superspeed = true;
        thread SimpleToggle("Super Speed", ::SpeedToggle, ::SpeedToggle);
    } 
    else 
    {
        self.has_superspeed = undefined;
        thread SimpleToggle("Super Speed", ::SpeedToggle, ::SpeedToggle);
    }
}

toggle_thirdperson()
{
    if(!isDefined(self.has_thirdperson))
    {
        self.has_thirdperson = true;
        thread SimpleToggle("Third Person", ::ThirdPersonToggle, ::ThirdPersonToggle);
    }
    else 
    {
        self.has_thirdperson = undefined;
        thread SimpleToggle("Third Person", ::ThirdPersonToggle, ::ThirdPersonToggle);
    }
}

quick_default_toggle() 
{
  if(!isDefined(self.quick_toggle))
  {
    self.quick_toggle = true;
    self.has_godmode = undefined;
    thread godmode_toggle();
    wait .25;
    self.UnlimitedSprint = true;
    setDvar("player_sprintUnlimited", 1);
    S("Unlimited Sprint ^2Enabled");
    wait .25;
    thread toggle_unlimited_ammo();
    wait .25;
    self.FreeStuff = undefined;
    thread FreeShopping();
  }
  else 
  {
    self.quick_toggle = undefined;
    self.has_godmode = true;
    thread godmode_toggle();
    wait .25; 
    self.UnlimitedSprint = undefined;
    setDvar("player_sprintUnlimited", 0);
    S("Unlimited Sprint ^1Disabled");
    wait .25;
    thread toggle_unlimited_ammo();
    wait .25;
    self.FreeStuff = true;
    thread FreeShopping();
  }
}

get_quick_toggles()
{
    if(isDefined(self.has_saved_toggle))
    {
        S("^5Custom Quick Mods ^1Already Saved");
    }
    if(!isDefined(self.has_saved_toggle))
    {
        
        if(isDefined(self.has_godmode))
        {
            self.quick_has_godmode = true;
            self.has_saved_toggle = true;
            S("^5Godmode ^7saved to Custom Quick Mods");
        }
        else
        {
            self.quick_has_godmode = undefined;
        }
        wait .25;
        if(isDefined(self.unlimited_ammo))
        {
            self.quick_unlimited_ammo = true;
            self.has_saved_toggle = true;
            S("^5Unlimited Ammo ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_unlimited_ammo = undefined;
        }
        wait .25;
        if(isDefined(self.UnlimitedSprint))
        {
            self.quick_unlimitedsprint = true;
            self.has_saved_toggle = true;
            S("^5Unlimited Sprint ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_unlimitedsprint = undefined;
        }
        if(isDefined(self.FreeStuff))
        {
            self.quick_FreeStuff = true;
            self.has_saved_toggle = true;
            S("^5Unlimited Shopping ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_FreeStuff = undefined;
        }
        wait .25;
        if(isDefined(self.has_noclip))
        {
            self.quick_has_noclip = true;
            self.has_saved_toggle = true;
            S("^5No Clip ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_has_noclip = undefined;
        }
        wait .25;
        if(isDefined(self.promod))
        {
            self.quick_promod = true;
            self.has_saved_toggle = true;
            S("^5Promod ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_promod = undefined;
        }
        wait .25;
        if(isDefined(self.has_superspeed))
        {
            self.quick_has_superspeed = true;
            self.has_saved_toggle = true;
            S("^5Super Speed ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_has_superspeed = undefined;
        }
        wait .25;
        if(isDefined(self.has_thirdperson))
        {
            self.quick_has_thirdperson = true;
            self.has_saved_toggle = true;
            S("^5Third Person ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_has_thirdperson = undefined;
        }
        wait .25;
        if(isDefined(self.ice_notarget_regular))
        {
            self.quick_notarget = true;
            self.has_saved_toggle = true;
            S("^5No Target ^7saved to Custom Quick Mods");
        }
        else 
        {
            self.quick_notarget = undefined;
        }
        if(!isDefined(self.has_saved_toggle))
        {
            S("^1NO MODS WERE SAVED. TOGGLE SOME FROM ^5BASIC MODS");
        }
    }
}

do_quick_toggles()
{
    if(!isDefined(self.has_saved_toggle))
    {
        S("^1No Custom Mods Saved");
    }
    else 
    {
        if(!isDefined(self.quick_is_toggled))
        {
            self.quick_is_toggled = true;

            if(isDefined(self.quick_has_godmode))
            {
                thread godmode_toggle();
            }
            wait .25;
            if(isDefined(self.quick_unlimited_ammo))
            {
                thread toggle_unlimited_ammo();
            }
            wait .25;
            if(isDefined(self.quick_unlimitedsprint))
            {
                self.UnlimitedSprint = undefined;
                setDvar("player_sprintUnlimited", 0);
                S("Unlimited Sprint ^1Disabled");
            }
            wait .25;
            if(isDefined(self.quick_FreeStuff))
            {
                thread FreeShopping();
            }
            wait .25;
            if(isDefined(self.quick_has_noclip))
            {
                thread toggle_noclip();
            }
            wait .25;
            if(isDefined(self.quick_promod))
            {
                thread promod();
            }
            wait .25;
            if(isDefined(self.quick_has_superspeed))
            {
                thread toggle_superspeed();
            }
            wait .25;
            if(isDefined(self.quick_has_thirdperson))
            {
                thread toggle_thirdperson();
            }
            wait .25;
            if(isDefined(self.quick_notarget))
            {
                thread NoTarget();
            }
        }
        else 
        {
            self.quick_is_toggled = undefined;

            if(isDefined(self.quick_has_godmode))
            {
                thread godmode_toggle();
            }
            wait .25;
            if(isDefined(self.quick_unlimited_ammo))
            {
                thread toggle_unlimited_ammo();
            }
            wait .25;
            if(isDefined(self.quick_unlimitedsprint))
            {
                self.UnlimitedSprint = true;
                setDvar("player_sprintUnlimited", 1);
                S("Unlimited Sprint ^2Enabled");
            }
            wait .25;
            if(isDefined(self.quick_FreeStuff))
            {
                thread FreeShopping();
            }
            wait .25;
            if(isDefined(self.quick_has_noclip))
            {
                thread toggle_noclip();
            }
            wait .25;
            if(isDefined(self.quick_promod))
            {
                thread promod();
            }
            wait .25;
            if(isDefined(self.quick_has_superspeed))
            {
                thread toggle_superspeed();
            }
            wait .25;
            if(isDefined(self.quick_has_thirdperson))
            {
                thread toggle_thirdperson();
            }
            wait .25;
            if(isDefined(self.quick_notarget))
            {
                thread NoTarget();
            }            
        }
    }
}

reset_quick_mods()
{
    self.quick_has_godmode = undefined;
    self.quick_unlimited_ammo = undefined;
    self.quick_unlimitedsprint = undefined;
    self.quick_FreeStuff = undefined;
    self.quick_has_noclip = undefined;
    self.quick_promod = undefined;
    self.quick_has_superspeed = undefined;
    self.quick_has_thirdperson = undefined;
    self.quick_notarget = undefined;
    self.has_saved_toggle = undefined;
    S("Custom Quick Mods ^2RESET");
}

all_pap_action() {
    foreach( p in level.players ) {
        pap_action( p, p GetCurrentWeapon());
    }
}

pap_action(player, weapon)
{
    
    player TakeWeapon(weapon);
    
    player zm_weapons::weapon_give( player zm_weapons::get_upgrade_weapon(weapon, zm_weapons::weapon_supports_aat(weapon) ) );
    player SwitchToWeapon( player zm_weapons::get_upgrade_weapon(weapon, zm_weapons::weapon_supports_aat(weapon) ) );
    Player iPrintLnBold("Weapon ^2UPGRADED");
}

SummonPowerUp(i)
{
    S(CleanString(i)+" ^2Droped");
    self zm_powerups::specific_powerup_drop(i, self GetTraceOrigin());
}

Do_ZombYeet(player, val) {
    //if(!IsDefined(player)) {return S("target not defined");}
    ice_uem_xp_disable(player);
    if(!IsDefined(val)) {val = 0;}
    if(player IsHost()) {
        player = self;
    }
    if(val == 0) {
        if(!IsDefined(player.fuckoff)) {
            player.fuckoff = true;
            S("Can't touch this ^2ENABLED");
            while(IsDefined(player.fuckoff)) {
                player notify( "weapon_melee" );
                player notify( "weapon_melee_power" );
                player notify( "weapon_melee_charge" );
                wait .1;
            }
            } else {
                player.fuckoff = undefined;
                S("Can't touch this ^1DISABLED");
        }
    }
    if(val == 1) {
        if(!IsDefined(self.fuckoff_all)) {
                self.fuckoff_all = true;
                S("Can't touch this ^2ENABLED ^7for all");
                while(IsDefined(self.fuckoff_all)) {
                        foreach(player in level.players) {
                            player notify( "weapon_melee" );
                            player notify( "weapon_melee_power" );
                            player notify( "weapon_melee_charge" );
                        }
                        wait .1;
                }
        } else {
                    S("Can't touch this ^1DISABLED ^7for all");
                    self.fuckoff_all = undefined;
        }
    }
}

UnlimitedSheild(bheld, fromcode, smod, slot)
{
    if(!isdefined(self.has_sheild))
    {
        S("Unlimited Sheild Ammo ^2ON");
        self.has_sheild                            = true;
        str_wpn_name                               = level.weaponRiotshield.name;
        str_wpn_flag                               = str_wpn_name + "_pickup_from_table";
        self.weaponRiotshield.weaponstarthitpoints = 999;
        damageMax                                  = self.weaponRiotshield.weaponstarthitpoints;
        str_shield_gadget                          = "zmInventory.shield_health";
        while(isdefined(self.has_sheild))
        {
            self endon("stop_sheild");
            //self thread givewonder("zod_riotshield");
            
            level.riotshield_damage_callback            = nullsub();
            level.weaponRiotshield.startAmmo            = 99999;
            level.zmInventory.shield_health             = 99999;
            level.weaponRiotshield.weaponstarthitpoints = 99999;
            level.weaponRiotshieldUpgraded.startAmmo    = 99999;
            
            self zm_equipment::buy( "zod_riotshield_upgraded" );
            self zm_weapons::weapon_give( "zod_riotshield_upgraded" );
            self SwitchToWeapon( "zod_riotshield_upgraded" );
            self notify( str_wpn_flag );
            self clientfield::set_player_uimodel( str_shield_gadget, damageMax );
            self clientfield::set_player_uimodel( "hudItems.showDpadDown", 1 );
            self zm_weapons::set_stowed_weapon( self.weaponRiotshield );
            
            self.hasRiotShield              = true;
            self.hasRiotShieldEquipped      = true;
            self.zmInventory.shield_health  = 99999;
            self.shield_health              = 99999;
            self.player_shield_apply_damage = 99999;
            self notify( "shield_juke_done" );
            self GiveStartAmmo( self.weaponRiotshield );
            wait .2;
        }
    }
    else 
    {
        self.has_sheild = undefined;
        self notify("stop_sheild");
        S("Unlimited Sheild Ammo ^1OFF");
    }
}

Unlimited_minigun(ent_player)
{
    
    if(!isdefined(self.has_minigun))
    {
        time = 999999999;
        self.has_minigun = true;
        wait .7;
        zombie_utility::set_zombie_var("zombie_powerup_minigun_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_minigun_time", time, undefined, undefined, true); 
        level._minigun_time_override = time;
        ent_player.zombie_vars["zombie_powerup_minigun_time"] = time;
        self SummonPowerUp("minigun");
        wait .7;
        zombie_utility::set_zombie_var("zombie_powerup_minigun_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_minigun_time", time, undefined, undefined, true); 
        level._minigun_time_override = time;
        ent_player.zombie_vars["zombie_powerup_minigun_time"] = time;
    }
    else 
    {
        self.has_minigun = undefined;
        self TakeWeapon(self getcurrentweapon());
        S("MiniGun Test ^1OFF");
    }
}
 
OneShotKillZombie()   
{
    if (!isDefined(level.ice_zmb_instakill_perm))
    {
        level notify("powerup instakill_" + self.team);
        level.zombie_vars["zombie_insta_kill_on"] = 1;
        level.ice_zmb_instakill_perm = 1;
        zombie_utility::set_zombie_var("zombie_powerup_insta_kill_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_insta_kill_time", 999999999, undefined, undefined, true); // length of insta kill
        zombie_utility::set_zombie_var("zombie_insta_kill", 1, undefined, undefined, true);
        S("OneShot Zombies ^2ON");
    } 
    else 
    {
        level.zombie_vars["zombie_insta_kill_on"] = 0;
        level.ice_zmb_instakill_perm = undefined;
        zombie_utility::set_zombie_var("zombie_insta_kill", 0, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_insta_kill_on", false, undefined, undefined, true);
        S("OneShot Zombies ^1OFF");
    }
}

PermDoublePoints() 
{
    if (!isDefined(self.PermDouble))
    {
        self.PermDouble = true;
        level notify("powerup points scaled_" + self.team);
        level.zombie_vars["zombie_point_scalar"] = 2;
        level._race_team_double_points = 2;
        SummonPowerUp("double_points");
        zombie_utility::set_zombie_var("zombie_powerup_double_points_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_double_points_time", 999999999, undefined, undefined, true); 
        S("Perm Double Points ^2ON");
    } else 
    {
        self.PermDouble = undefined;
        level.zombie_vars["zombie_point_scalar"] = 1;
        level._race_team_double_points = 1;
        zombie_utility::set_zombie_var("zombie_powerup_double_points_on", false, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_double_points_time", 999999999, undefined, undefined, true); 
        S("Perm Double Points ^1OFF");
    }
    while (isDefined(self.PermDouble))
    {
        level.zombie_vars["zombie_point_scalar"] = 2;
        level._race_team_double_points = 2;
        zombie_utility::set_zombie_var("zombie_powerup_double_points_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_double_points_time", 999999999, undefined, undefined, true); 
        wait 10;
    }
}

PermGrenade() {
    if(!IsDefined(self.permwidow)){
        self.permwidow = true;
        S("Unlimited Grenades ^2ON");
        while(IsDefined(self.permwidow)) {
            self setWeaponAmmoClip( self.current_lethal_grenade, 99 );
            wait 3;
        }
    }
    else {
        self.permwidow = undefined;
        S("Perm Widow ^1OFF");
    }
}

PermGrenadeAll() {
    if(!IsDefined(self.permgenall)){
        self.permgenall = true;
        iPrintLnBold("All Unlimited Grenades ^2ON");
        while(IsDefined(self.permgenall)) {
            foreach(player in level.players) {
                player setWeaponAmmoClip( self.current_lethal_grenade, 99 );
            }
            wait 3;
        }
    }
    else {
        self.permgenall = undefined;
        iPrintLnBold("All Unlimited Grenades ^1OFF");
    }
}


do_missing_legs()
{
    S("All Zombies are now Crawlers");
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        zombie.missingLegs = true;
    }
}

do_box_outcome(weapon, player)
{
    foreach(chest in level.chests)
    {
        if(isdefined(chest))
        {
            chest notify("kill_trigger");
            chest notify("kill_chest_think");
            
            //hest notify( "box_moving" );
            wait .1;
            chest thread zm_magicbox::treasure_chest_weapon_locking( player, weapon, true );
            chest thread zm_magicbox::treasure_chest_give_weapon(weapon); 
            chest thread [[level.CustomRandomWeaponWeights]](weapon); 
            chest thread [[ level.func_magicbox_weapon_spawned ]]( weapon );
            chest notify( "randomization_done" );
            //chest notify("box_hacked_respin");
            
        }
    }
}

PermFireSale()   
{
    if (!isDefined(self.permfiresale))
    {
        level notify("powerup fire_sale" + self.team);
        self.permfiresale = true;
        SummonPowerUp("fire_sale");
        level.zombie_vars["zombie_fire_sale_on"] = 1;
        zombie_utility::set_zombie_var("zombie_powerup_fire_sale_on", true, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_fire_sale_time", 999999999, undefined, undefined, true); // length of insta kill
        zombie_utility::set_zombie_var("zombie_fire_sale", 1, undefined, undefined, true);
        S("Perm Fire Sale ^2ON");
    } 
    else 
    {
        self.permfiresale = undefined;
        level.zombie_vars["zombie_fire_sale_on"] = 0;
        zombie_utility::set_zombie_var("zombie_fire_sale", 0, undefined, undefined, true);
        zombie_utility::set_zombie_var("zombie_powerup_fire_sale_on", false, undefined, undefined, true);
        S("Perm Fire Sale ^1OFF");
    }
    while (isDefined(self.permfiresale))
    {
        SummonPowerUp("fire_sale");
        wait 10;
    }
}

PermNuke()   
{
    if (!isDefined(self.permnuke))
    {
        level notify("powerup nuke" + self.team);
        self.permnuke = true;
        SummonPowerUp("nuke");
        S("Perm Nuke ^2ON");
    } 
    else 
    {
        self.permnuke = undefined;
        S("Perm Nuke ^1OFF");
    }
    while (isDefined(self.permnuke))
    {
        SummonPowerUp("nuke");
        wait 10;
    }
}

PermCarpenter()   
{
    if (!isDefined(self.permcarpenter))
    {
        level notify("powerup carpenter" + self.team);
        self.permcarpenter = true;
        SummonPowerUp("carpenter");
        S("Perm Carpenter ^2ON");
    } 
    else 
    {
        self.permcarpenter = undefined;
        S("Perm Carpenter ^1OFF");
    }
    while (isDefined(self.permcarpenter))
    {
        SummonPowerUp("carpenter");
        wait 10;
    }
}   

PrintZombieCount()
{
    S("^2"+getZombz().size+" ^7Zombies Left");
}

getZombz()
{
    return GetAiSpeciesArray( "axis", "all" );
}

SetZombHealth(num, val)
{
    if( val == 0 )
    {
        zombie_utility::set_zombie_var("zombie_health_increase_multiplier", 0, 0, undefined);
        level.zombie_health = num;
        foreach(zombie in GetAITeamArray(level.zombie_team))
        {
            if(isdefined(zombie))
            {
                zombie.health = num;
            }
        }
        S("AI Health Set to ^2" + num);
        self.has_custom_zhealth = true;
        while(isdefined(self.has_custom_zhealth))
        {
            level.zombie_health = num;
            zombie_utility::set_zombie_var("zombie_health_increase_multiplier", 0, 0, undefined);

            foreach(zombie in GetAITeamArray(level.zombie_team))
            {
                if(isdefined(zombie))
                {
                    zh = zombie.health;
                    if(zh > num)
                    {
                        zombie.health = num;
                    }
                }
            } 
            wait 2;
        }
    }
    if ( val == 1 )
    {
        zombie_utility::set_zombie_var("zombie_health_increase_multiplier", 0.1, 1, undefined);
        self.has_custom_zhealth = undefined;
        S("Custom Zombie Health ^1OFF");
    }
}

SetZomb_supress()
{
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        if(isdefined(zombie))
        {
            zombie.suppressionthreshold = 0;
        }
    }
    S("Test");
}

allpodstostate(player, target)
{
    S("Pods ^2Updated");
    level.var_7cf7b906 = 1;
    level notify("debug_pod_spawn");
    wait 1;

    foreach(pod in level.var_6fa2f6ca.var_5d8c3695)
        pod thread setpodlevel(target);

    wait 1;
    level.var_7cf7b906 = 0;
}

setpodlevel(podlevel)
{
    self.var_8486ae6a = podlevel;
    self.model clientfield::set("update_fungus_pod_level", self.var_8486ae6a);
}

SoloEE(player)
{
    level.var_421ff75e = true;
    self.soloee = true;
    S("Solo egg ^2Enabled");
}

OpenSwords()
{
    if(level flag::get("keeper_sword_locker"))
    return S("^1Error: ^5Swords already open.");
    else S("Swords have been ^2OPENED");    
    level flag::set("keeper_sword_locker");
    self PlaySound("zmb_zod_sword_symbol_right");
}

SKeyGrab()
{
    level clientfield::set("quest_key");
    level flag::set("quest_key_found");
    level.var_c913a45f = 1;
    location           = self geteye() + VectorScale(anglesToForward(self getplayerangles()), 10);

    key = GetEnt("quest_key_pickup", "targetname");
    key.origin = location;
    key.unitrigger_stub.origin = location;
    while(!isdefined(level._unitriggers.trigger_pool[self GetEntityNumber()]))
        wait .025;
    
    level._unitriggers.trigger_pool[self GetEntityNumber()] notify("trigger", self);
    self thread shadowsuishow("zmInventory.widget_quest_items");
    
    S("Summoning Key ^2Given");
}

soe_ee_pap()
{
    if(isdefined(level.var_c0091dc4["pap"].var_46491092))
        {
            if(isdefined(self.soe_ee_pap))
            {
                S("Pack a Punch Step ^1Already Complete");
            }
            else 
            {
                foreach(person in Array("boxer", "detective", "femme", "magician"))
                    level thread [[ level.var_c0091dc4[person].var_46491092 ]](person);

                foreach(var_c8d6ad34 in Array("pap_basin_1", "pap_basin_2", "pap_basin_3", "pap_basin_4"))
                    level flag::set(var_c8d6ad34);

                level flag::set("pap_altar");
                level thread [[ level.var_c0091dc4["pap"].var_46491092 ]]("pap");
                self.soe_ee_pap = true;
                S("Pack a Punch Step ^2Complete");
            }

        }
    
}

soe_ee_eggs()
{
    if(isdefined(self.soe_ee_eggs))
    {
        S("Eggs Step ^1Already Complete");
    }
    else 
    {   
        thread seo_egg();
        self.soe_ee_eggs = true;
        S("Eggs Step ^2Complete");
    }

}

soe_ee_swords()
{
    if(isdefined(self.soe_ee_swords))
    {
        S("Swords Step ^1Already Complete");
    }
    else
    {
        thread complete_sword_quest();
        self.soe_ee_swords = true;
        S("Swords Step ^2Complete");
    }

}

shadowsuishow(val)
{
    self clientfield::set_player_uimodel(val, 1);
    wait 3.5;
    self clientfield::set_player_uimodel(val, 0);
}

ice_playfx(fx, player) {
    if(!IsDefined( level.SpawnedFx )) 
        level.SpawnedFx = [];
    if( isPlayer( player ) ) { pos = player getEye() + anglesToForward( player getPlayerAngles() ); }
    else { pos = player.origin + vectorscale((0, 0, 1), 48); }
    lfx = level._effect[fx];
    //playfx(lfx, pos);
    if( isPlayer( player ) ) { S(fx + " ^2Spawned"); }
    if(level.SpawnedFx.size >= 50)
    {
        ice_deletefx();
    }
    if(isDefined( fx ))
    {
        fxOrg = modelSpawner( pos, "tag_origin", anglesToForward( player getPlayerAngles() ) );
        effect = PlayFXOnTag( lfx, fxOrg, "tag_origin" );
        wait .05;
        triggerFx( effect );
        level.SpawnedFx[level.SpawnedFx.size] = fxOrg;
    }
}

ice_deletefx() {
    array_delete( level.SpawnedFx );
    level.SpawnedFx = [];
    S("FX Array Cleared");
}

ice_lightningman() {
    if(!isdefined(self.ice_lightningman)) {
        self.ice_lightningman = true;
        S("Lightning Man ^2Enabled");
        self endon("kill_lightningman");
        while(self.ice_lightningman == true) {
            wait 0.25;
            playfx(level._effect["teleport_aoe"], self.origin + vectorscale((0, 0, 1), 10));
            playfx(level._effect["poltergeist"], self.origin + vectorscale((0, 0, 1), 35));
            playfx(level._effect["tesla_shock"], self.origin + vectorscale((0, 0, 1), 20));
        }
    }
    else {
        self.ice_lightningman = undefined;
        self notify("kill_lightningman");
        S("Lightning Man ^1Disabled");
    }
}

ice_smokeman() {
    if(!isdefined(self.ice_smokeman)) {
        self.ice_smokeman = true;
        S("Smoke Man ^2Enabled");
        self endon("ice_smokeman");
        while(self.ice_smokeman == true) {
            wait 0.25;
            playfx(level._effect["teleport_splash"], self.origin + vectorscale((0, 0, 1), 10));
            playfx(level._effect["teleport_aoe_kill"], self.origin + vectorscale((0, 0, 1), 10));
            //zombie_guts_explosion
        }
    }
    else {
        self.ice_smokeman = undefined;
        self notify("ice_smokeman");
        S("Smoke Man ^1Disabled");
    }
}

soe_enable_transformers() {
    power_trigs = getentarray("use_elec_switch", "targetname");
    foreach( trig in power_trigs ) {
        i = trig.script_int;
        if( isdefined(trig.script_int) )
		{
			level flag::set("power_on" + i);
			level clientfield::set("zombie_power_on", trig.script_int + 1);
		}
        i thread scene::play("p7_fxanim_zm_zod_power_box_bundle", trig);
        i clientfield::set("transformer_light_switch", i);
        i playsound("zmb_bm_interaction_machine_start");
        i clientfield::set("bminteract", 0);
    }
}

zod_nocursesleep(player) {
    if( !isDefined( player.ice_nocursesleep ) ) {
        player.ice_nocursesleep = true;
        player endon("disconnect");
        S("No Curse Sleep ^2Enabled");
        while( isDefined(player.ice_nocursesleep) ) {
            if(!isDefined(player.ice_nocursesleep)) return;
            if(!isDefined(player)) return;
            player.beastmana = 1;
            player.beastlives = 1;
            wait 1;
        }
    } else {
        player.ice_nocursesleep = undefined;
        S("No Curse Sleep ^1Disabled");
    }
}

InfiniteBeast()
{
    if(!isdefined(self.InfiniteBeast))
    {

        self.InfiniteBeast = true;
        S("Infinite Beast ^2ON");

    }
    else
    {
        self.InfiniteBeast = undefined; 
        S("Infinite Beast ^1OFF");
        self.var_39f3c137 = 0;
        
    }
    while(isdefined(self.InfiniteBeast))
    {
        self.var_39f3c137 = 1;
        wait .025;
    }
}

BeastMode_SOE_Return() {
    if(isdefined(self.InfiniteBeast)) {
        self thread InfiniteBeast();
    }

    self ghost();
    playfx(level._effect["human_disappears"], self.origin);
    self zm_weapons::suppress_stowed_weapon(0);
    bmho = getentarray("not_beast_mode", "script_noteworthy");
    //beast_grapple = GetWeapon("zombie_beast_grapple_dwr");
    //self takeWeapon(beast_grapple);
    self TakeAllWeapons();
    if(isdefined(level.get_beast_mode_hide_objects))
	{
		more_bmho = [[level.get_beast_mode_hide_objects]]();
		bmho = arraycombine(bmho, more_bmho, 0, 0);
	}
    array::run_all(bmho, ::entity_set_visible, self, 0);  
    things = getentarray("grapple_target", "targetname");
	foreach(thing in things)
	{
		thing clientfield::set("bminteract", 0);
		thing notsolid();
		wait(0.05);
	}
    wait 0.025;
    self.beastmana = 0;
    self.var_39f3c137 = 0;
    self.superbeastmana = 0;
	self.beastmode = 0;
    self.ignoreme = 0;
	self flag::clear("in_beastmode");
    self flag::clear("beast_hint_shown");
    self notify("clear_red_flashing_overlay");
	self unsetPerk("specialty_playeriszombie");
	self unsetPerk("specialty_unlimitedsprint");
	self unsetPerk("specialty_fallheight");
	self unsetPerk("specialty_lowgravity");
	clientfield::set("player_altbody", 0);
	self DetachAll();
    self thread Give_Saved_Weapons();
	self [[level.giveCustomCharacters]]();
	clientfield::set_to_player("player_in_afterlife", 0);
    visionset_mgr::deactivate("visionset", "zombie_beast_1", self);
	self.altbody_visionset["beast_mode"] = 0;
    self [[level.var_3b231394["beast_mode"]]]("beast_mode");
    self func_b47ed897();
    wait 0.025;
    self notify("ice_beastreturn");
	self playsound("evt_beastmode_exit");
	playfx(level._effect["beast_return_aoe"], self.beast_mode_return_origin);
    self show();
}

BeastMode_SOE() {
    if(!isdefined(self.InfiniteBeast)) {
        self thread InfiniteBeast();
    }
    SR("Entering BeastMode...");
    self thread progress_bar("Beast Mode", 0.5);
    self ghost();
    self zm_weapons::suppress_stowed_weapon(1);
    bmo = getentarray("beast_mode", "script_noteworthy");
    if(isdefined(level.get_beast_mode_objects))
	{
		more_bmo = [[level.get_beast_mode_objects]]();
		bmo = arraycombine(bmo, more_bmo, 0, 0);
	}
    array::run_all(bmo, ::entity_set_visible, self, 1);
    things = getentarray("grapple_target", "targetname");
	foreach(thing in things)
	{
		thing clientfield::set("bminteract", 3);
		thing notsolid();
		wait(0.05);
	}
    wait 0.025;
    self.beast_return = 0;
    self.beastmana = 1;
    self.var_39f3c137 = 1;
    self.superbeastmana = 1;
    self.ignoreme = 3;
	self.beastmode = 1;
	self.var_b2356a6c = self.origin;
	self.var_227fe352 = self.angles;
	self.beast_mode_return_origin = self.var_b2356a6c;
	self.beast_mode_return_angles = self.var_227fe352;
	self.weaponrevivetool = level.weaponbeastrevivetool;
	self flag::set("in_beastmode");
    self flag::set("beast_hint_shown");
    visionset_mgr::activate("visionset", "zombie_beast_1", self);
	self.altbody_visionset["beast_mode"] = 1;
	self [[level.var_16cbb1a8["beast_mode"]]]("beast_mode");

    wait 0.025;
    self thread Save_Setup();
    self thread Beast_Return_Listener();
    self SetCharacterBodyType(level.var_3f7a17f["beast_mode"]);
    self function_96a57786("beast_mode");
	self SetCharacterBodyStyle(0);
	self SetCharacterHelmetStyle(0);
	clientfield::set_to_player("player_in_afterlife", 1);
    clientfield::set("player_altbody", 1);
	self setPerk("specialty_playeriszombie");
    self notify("clear_red_flashing_overlay");
	self setperk("specialty_unlimitedsprint");
	self setperk("specialty_fallheight");
	self setperk("specialty_lowgravity");

    wait 0.25;
	self playsound("evt_beastmode_enter");
    playfx(level._effect["human_disappears"], self.origin);
	playfx(level._effect["beast_return_aoe"], self.beast_mode_return_origin);
    self show();
    self notify("kill_sr");
    S("Entered BeastMode");
}

giveallbuildable() {
    foreach(stub in level.buildable_stubs) {
        stub.built = 1;
    }
    if (!isDefined(level.cheat_craftables)) {
        level.cheat_craftables = [];
        ice_init_buildables();
    }
    foreach(key in getArrayKeys(level.cheat_craftables)) {  
        piece_spawn = level.cheat_craftables[key].piecespawn;
        if (isDefined(piece_spawn)) {
            self zm_craftables::player_take_piece(piece_spawn);
        }
    }
}

ToggleWeepingAngles(  ) {
    if( !isDefined( level.ice_weeping_zombs ) ) {
        level.ice_weeping_zombs = true;
        level endon("kill_weeping_script");
        S("Weeping Angels ^2Enabled");
        
	    var_bd6badee = 1200 * 1200;
        while( isDefined( level.ice_weeping_zombs ) ) {
            if( !isDefined( level.ice_weeping_zombs ) ) return;
            allai = getaiarray();
            foreach(ai in allai)
            {
                if(isdefined(ai.var_48cabef5) && ai [[ai.var_48cabef5]]())
                {
                    continue;
                }
                if(isalive(ai) && !ai ispaused() && ai.team == level.zombie_team && !ai ishidden() && (!(isdefined(ai.bgbignorefearinheadlights) && ai.bgbignorefearinheadlights)))
                {
                    function_b8eb33c5(ai);
                }
            }
		    var_e4760c66 = [];
            var_e37fbbbd = [];
            foreach(ai in allai)
            {
                if(isdefined(ai.aat_turned) && ai.aat_turned && ai ispaused())
                {
                    function_31a2964e(ai);
                    continue;
                }
                if(distance2dsquared(ai.origin, self.origin) >= var_bd6badee)
                {
                    var_e4760c66[var_e4760c66.size] = ai;
                    continue;
                }
                var_e37fbbbd[var_e37fbbbd.size] = ai;
            }
            function_723d94f5(var_e4760c66, 1);
            function_723d94f5(var_e37fbbbd, 0, 75);
            wait(0.05);
        }
    } else {
        level.ice_weeping_zombs = undefined; 
        level notify("kill_weeping_script");
        S("Weeping Angels ^1Disabled");
    }
}

function_b13c2f15()
{
	self endon("hash_4e7f43fc");
	self waittill("death");
	if(isdefined(self) && self ispaused())
	{
		self setentitypaused(0);
		if(!self isragdoll())
		{
			self startragdoll();
		}
	}
}

always_drop_magic () {
    return true;
}

function_723d94f5(allai, trace, degree = 45)
{
	var_f1649153 = allai;
	players = getplayers();
	var_445b9352 = cos(degree);
	foreach(player in players)
	{
		var_f1649153 = player cantseeentities(var_f1649153, var_445b9352, trace);
	}
	foreach(ai in var_f1649153)
	{
		if(isalive(ai))
		{
			function_31a2964e(ai);
		}
	}
}

function_b8eb33c5(ai)
{
	ai notify("hash_4e7f43fc");
	ai thread function_b13c2f15();
	ai setentitypaused(1);
	ai.var_70a58794 = ai.b_ignore_cleanup;
	ai.b_ignore_cleanup = 1;
	ai.var_7f7a0b19 = ai.is_inert;
	ai.is_inert = 1;
}

function_31a2964e(ai)
{
	ai notify("hash_4e7f43fc");
	ai setentitypaused(0);
	if(isdefined(ai.var_7f7a0b19))
	{
		ai.is_inert = ai.var_7f7a0b19;
	}
	if(isdefined(ai.var_70a58794))
	{
		ai.b_ignore_cleanup = ai.var_70a58794;
	}
	else
	{
		ai.b_ignore_cleanup = 0;
	}
}

#endif