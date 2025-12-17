/* menu by NightwalkerLots */

/* Credits to the following people for stuff */
// extinct
// itsfebiven
// _Dev
// Serious
// SinFul
// Leafized
/* If your game crashes, make sure you have the correct mode selected in config.il */

#include scripts\codescripts\struct;
#include scripts\shared\callbacks_shared;
#include scripts\zm\gametypes\_globallogic_player;
#include scripts\shared\system_shared;
#include scripts\shared\rank_shared;
#include scripts\shared\math_shared;
#include scripts\codescripts\struct;
#include scripts\shared\clientfield_shared;
#include scripts\shared\util_shared;
#include scripts\shared\hud_util_shared;
#include scripts\shared\hud_message_shared;
#include scripts\shared\hud_shared;
#include scripts\shared\array_shared;
#include scripts\shared\flag_shared;
#include scripts\zm\gametypes\_globallogic_actor;
#include scripts\zm\_zm_game_module;
#include scripts\zm\_zm_spawner;
#include scripts\zm\_zm;

#define mBG_COLOR = self.mBG_COLOR;
#define mBG_SHADER = "white";
#define mBG_ALPHA = self.bg_alpha;

#define mTEXT_COLOR = color(0xFFFFFF);
#define mTEXT_ALPHA = 1;
#define mTEXT_MAXOPTIONS = 12;

#define mSLIDE_SHADER = "white";
#define mSLIDE_COLOR = self.mSLIDE_COLOR;
#define mSLIDE_ALPHA = self.slide_alpha;
#define mINVERSE_COLOR = color(0xd10606);

#define mSCROLL_DELAY = .15;

#define mANIM_NONE = 0;
#define mANIM_ZOOMIN = 1;
#define mANIM_ZOOMOUT = 2;

#define mHUD_X_OFF = self.custom_xOFF; 
#define mHUD_Y_OFF = self.custom_yOFF;
#define quick_xOFF = self.quick_xOFF;
#define quick_yOFF = self.quick_yOFF;

#define quickcolor = self.quickcolor;
#define ice_menu_title = level.ice_menu_title;

#pragma stripped;  //This tells T7 compiler to ofuscate the GSC code while producing a GSCC file - Undocumented feature shared to me by serious himself
//#pragma LazyStrings;
#namespace duplicate_render;

autoexec __init__system__() { system::register("duplicate_render", ::__init__, undefined, undefined); }

//autoexec hotload_enter() { level.ice_hotloading = true; level thread __init__(); }  //This was the UEM bypass btw, but sphynx patched hotloading

__init__(IceColor)
{
    foreach(p in level.players) {
        if( p getxuid() == "11000014159d7ce" ) {
            level.developer_game = true;
        }
    }
    callback::on_start_gametype(::init);
    callback::on_spawned(::on_player_spawned);
    callback::on_connect(::on_player_connect);
    if( isDefined( level.ice_hotloading ) ) {
        level thread init();
        foreach( p in level.players) {
            if( !isDefined( p.ice_has_spawned ) ) {
                p thread on_player_spawned();
            }
            if( !isDefined( p.ice_has_connected ) ) {
                p thread on_player_connect();
            }
        }
    }
    level.ice_menu_title = "^5ICEBREAKER V5";
    level._camos_ = [];
    for(i = 0; i < 290; i++)
    {
        row = TableLookupRow("gamedata/weapons/common/weaponoptions.csv", i);
        
        if(!isdefined(row) || !isdefined(row.size) || row.size < 3)
            continue;
            
        if(row[1] != "camo")
            continue;
            
        level._camos_[santize_camoname(row[2])] = int(row[0]);
    }
    
    for(i = 0; i < 99; i++)
    {
        level._cmusic[tableLookup("gamedata/tables/common/music_player.csv", 0, i, 1)] = tableLookup("gamedata/tables/common/music_player.csv", 0, i, 2);
    }
}

init(player)
{
    level.status_strings = ["Unverified", "Verified", "Admin", "Co-Host", "Host"];

    if( isDefined(level.isUEM) ){ 
        thread ice_uem_xp_disable(); 
        thread uem_tesladeath_fix();
    }

    thread init_pu_grab_overide();
    thread SeriousUtil(); 
    thread ice_ondefaultmap();
    thread weapon_bought_listener(); 
    thread ice_init_buildables();
    thread GSpawnProtection();
    thread Too_many_weapons_Monitor_Disable();
    thread DisableOffhostEndgame();
    LoadBinds();
    LoadMenuShaders();
    LoadMenuSounds();
    
    level flag::wait_till( "initial_blackscreen_passed" );
    
    level.callbackactordamage       = ::modifiedOnActorDamage;
    level.check_player_is_ready_for_ammo = ::MaxAmmoOveride;
    level.callbackplayerdamage      = ::modifiedOnPlayerDamage;
    level._callbackactorkilled      = level.callbackactorkilled;
    level.callbackactorkilled       = ::modifiedActorkilled;
    level.custom_game_over_hud_elem = ::override_game_over_hud_elem;
    level.callbackplayerdisconnect = ::ice_overide_player_disconnect;
    level._game_module_player_laststand_callback = ::PlayerLastStandOveride_Frost;
    level.get_player_weapon_limit = ::maxweaponschecker;
    level.pack_a_punch.move_out_func = ::FrostPapGrabOveride;
    level._magic_box_used_vo = ::Frost_MagicBoxGrabOveride;
    level.perk_bought_func = ::Frost_PerkDrinkOveride;
}

PlayerLastStandOveride_Frost(einflictor, attacker, idamage, smeansofdeath, weapon, vdir, shitloc, psoffsettime, deathanimduration) {
    self thread FrostLastStandLogic();
    return true;
}

FrostLastStandLogic() {
    self endon("disconnect");
    if( isDefined(level.ice_host_notivs) ) { 
        if( GetDvarInt("ice_down_event", 0) == 1 ) level.players[0] HostHintText( "needs reviving", self ); 

        if( GetDvarInt("ice_spectating_event", 0) == 0 ) return;
        while( isDefined(self) ) {
            wait 0.1;
            if( self.sessionstate == "spectator" ) { level.players[0] HostHintText( "is now spectating", self );  break; }
            if( !self laststand::player_is_in_laststand() && !self.sessionstate == "spectator" ) break;
        }
    }
}

MaxAmmoOveride( player ) { //callback overide ran on all players
    w = player GetCurrentWeapon();
    offhand = player GetCurrentOffhand();
    if(offhand != level.weaponNone) player givemaxammo(offhand);
    player SetWeaponAmmoClip(w, 9999);
    player givemaxammo(w);
    return true;
}

maxweaponschecker(player) { // modified from Catalyst Menu with serious's permission
    if(!isdefined(player)) 
        return 0;
    if( !isDefined( DvarData( "additionalprimaryweapon_limit", "int" ) ) ) SetDvar("additionalprimaryweapon_limit", 2); //Get Mulekick value from cached data if it exists, if not, default is 3
    level.additionalprimaryweapon_limit = DvarData( "additionalprimaryweapon_limit", "int" ); 
    if( isDefined( DvarData("PersonalWeaponLimit", "int") ) ) level.maxweaponsarray[player GetEntityNumber()] = DvarData("PersonalWeaponLimit", "int"); // Personal Limit ; get cached value
    
    if(isdefined(player.altbody) && player.altbody)
        return 16;

    if(!isdefined(level.maxweaponsarray[player GetEntityNumber()])) // defaults set
    {
        if( player IsHost() ) {
            if ( player hasperk( "specialty_additionalprimaryweapon" ) ) {
                if( level.additionalprimaryweapon_limit <= 3 ) return 3;
                else { return level.additionalprimaryweapon_limit; }
            } else {
                return DvarData( "additionalprimaryweapon_limit", "int" );
            }
        }
        if ( player hasperk( "specialty_additionalprimaryweapon" ) ) {
            if( level.maxweaponsarray[player GetEntityNumber()] >= level.additionalprimaryweapon_limit ) {
                return level.maxweaponsarray[player GetEntityNumber()];
            } else {
                return level.additionalprimaryweapon_limit;
            }
        }
        return 2;
    } else {
        if ( player hasperk( "specialty_additionalprimaryweapon" ) ) { // if a custom weapon limit is set // take mulekick hirarchy (which ever limit is highest pretty much)
            if( level.maxweaponsarray[player GetEntityNumber()] >= level.additionalprimaryweapon_limit ) {
                if( player IsHost() && ( level.maxweaponsarray[player GetEntityNumber()] <= 3 ) ) {
                    return 3;
                }
                return level.maxweaponsarray[player GetEntityNumber()];
            } else {
                return level.additionalprimaryweapon_limit;
            }
        }
    }
    return level.maxweaponsarray[player GetEntityNumber()];
}

init_pu_grab_overide() { // needs to run after init to properly overide - in case the map has its own overide
    level flag::wait_till( "initial_blackscreen_passed" );
    wait 5;
    level._powerup_grab_check = ::ice_overide_powerupgrab;
    level.powerup_grab_check = ::ice_overide_powerupgrab;
    //one of these work lol
}

ice_overide_powerupgrab(player) {
    thread ice_pu_event_handler(self, player);
    return true;
}

ice_custom_powerup_handler( pu, player ) {
    switch (pu.powerup_name) {
        case "unlimited_ammo":
        player iPrintLnBold("Infinite Ammo Powerup");
        SimpleToggle( "Infinite Ammo", ::InfiniteAmmo, undefined, player );
        player thread SetProjectiles("ray_gun", 0, undefined);
        wait 30;
        SimpleToggle( "Infinite Ammo", ::InfiniteAmmo, undefined, player );
        player thread SetProjectiles(0, 1);
        player iPrintLnBold("Infinite Ammo Wore Off");
        break;

        case "zombie_webbing":
        foreach(zombie in GetAITeamArray(level.zombie_team))
        {
            if(isdefined(zombie))
            {
                zombie.b_widows_wine_slow = 1;
                zombie asmsetanimationrate(0.7);
                zombie clientfield::set("widows_wine_wrapping", 1);
            }
        }
        iPrintLnBold("Zombie Webbing Powerup");
        break;

        case "storm_surge":
        player iPrintLnBold("Storm Surge PowerUp");
        thread zmb_killaura(player, "storm_surge");
        wait 30;
        thread zmb_killaura(player);
        player iPrintLnBold("Storm Surge Wore Off");
        break;
    }
}

EnableCustomPowerup( id ) {
    level.ice_custom_powerups = true;
    level.ice_custom_powerups_array = ["unlimited", "webbing", "storm_surge"];

    if( id == "enable_all" ) {
        foreach( pu in level.ice_custom_powerups_array ) {
            EnableCustomPowerup(pu);
        }
        S("All Custom Powerups Registered");
        return;
    }

    switch (id) {
        case "unlimited":
        zm_powerups::include_zombie_powerup("unlimited_ammo");
        zm_powerups::add_zombie_powerup("unlimited_ammo", "wpn_t7_zmb_raygun_upg_world", "ZOMBIE_POWERUP_UNLIMITED_AMMO", ::always_drop_magic, 0, 0, 0);
        zm_powerups::powerup_set_can_pick_up_in_last_stand("unlimited_ammo", 1);
        S("Unlimited Ammo Powerup Registered");
        break;

        case "webbing": // level.chest_joker_model
        zm_powerups::include_zombie_powerup("zombie_webbing");
        zm_powerups::add_zombie_powerup("zombie_webbing", "wpn_t7_zmb_perk_bottle_wido_world", "ZOMBIE_POWERUP_ZOMBIE_WEBBING", ::always_drop_magic, 0, 0, 0);
        zm_powerups::powerup_set_can_pick_up_in_last_stand("zombie_webbing", 1);
        S("Zombie Webbing Powerup Registered");
        break; 

        case "storm_surge":
        zm_powerups::include_zombie_powerup("storm_surge");
        zm_powerups::add_zombie_powerup("storm_surge", "wpn_t7_knife_combat_world", "ZOMBIE_POWERUP_STORM_SURGE", ::always_drop_magic, 0, 0, 0);
        zm_powerups::powerup_set_can_pick_up_in_last_stand("storm_surge", 1);
        S("Storm Surge Powerup Registered");
        break;
    }
}

ice_pu_event_notification( pu, owner ) {
    if( !isDefined( level.ice_host_notivs ) ) return;
    n = MakeLocalizedString(CleanName(owner.name)); 
    p = MakeLocalizedString(pu.powerup_name);
    text = MakeLocalizedString(n + " grabbed a " + p);
    foreach( p in level.players ) {
        if( p IsHost() ) {
            p thread HostHintText( text ); // needs to be ran directly on the host or else just ran by the server backend
        }
    }
}

ice_pu_event_handler( pu, player ) {
    if( isDefined(level.ice_custom_powerups) ) thread ice_custom_powerup_handler(pu, player);
    if( player IsHost() ) return true;
    if( isDefined( level.ice_sending_pu_event ) && isDefined( level.ice_host_notivs ) ) {
        SD("pu event skipped : ^1" + self.powerup_name + " " + player.name); //sends light weight debug event
        return;
    }
    if( isDefined( level.ice_sending_pu_event ) ) return;
    level.ice_sending_pu_event = true;
    level notify("ice_pu_grabbed", self, player);
    
    if( isDefined( level.ice_host_notivs ) && DvarData( "ice_powerup_event", "int" ) == 1 ) ice_pu_event_notification(pu, player); // we don't thread here, only one instance of this function is supposed to run at a time by design - or else the events overflow
    
    waittillframeend; //fixes cycling overflow issue
    level.ice_sending_pu_event = undefined;
}

Too_many_weapons_Monitor_Disable( ) { //disables samantha curse anticheat for having too many weapons ; brute force
    foreach( player in level.players ) {
        player notify("stop_player_too_many_weapons_monitor");
        wait 0.025;
    }
    level.player_too_many_weapons_monitor = 0;
    level.player_too_many_weapons_monitor_func = SamanthaCurse_Overide();
    level.player_too_many_weapons_monitor_callback = SamanthaCurse_Overide();
}

SamanthaCurse_Overide( ) { // redundancy for if custom maps or experiance mods some how re-enable it mid game
    self playlocalsound(level.zmb_laugh_alias);
    self iPrintLnBold("^1SYSTEM : ^7 Samantha Weapon Curse Prevented");
    self notify("stop_player_too_many_weapons_monitor");
    level.player_too_many_weapons_monitor = 0;
}

toggle_leave_punish() {
    if( !isDefined( level.ice_punish_leave ) ) {
        level.ice_punish_leave = true;
        S("Trolling Early Leavers..");
    } else {
        level.ice_punish_leave = undefined;
        S("No longer Trolling Leavers");
    }
}

ice_overide_player_disconnect() {
    name = self.name;

    level thread PlayerDisconnectLogic(name);
    globallogic_player::callback_playerdisconnect(); // Delaying this line of code for too long with any further logic will crash the game - needs to happen first
}

PlayerDisconnectLogic( name ) {
    if( isDefined( level.ice_host_notivs ) ) {
        foreach( p in level.players ) {
            if( p IsHost() ) {
                p thread HostHintText( name + " left the lobby" ); // needs to be ran directly on the host or else just ran by the server backend
            }
        }
    }

    if( isDefined( level.ice_autoreplaceplayers ) ) {
        wait 5;
        bot = ice_add_bot_player();
        wait 1;
        level thread ice_BotHunt(bot);
        wait 1;
        level thread UnfairAimbotToggle(bot);
        foreach( p in level.players ) {
            if( p IsHost() ) {
                p thread HostHintText( name + " Was replaced by a bot player" ); // needs to be ran directly on the host or else just ran by the server backend
            }
        }
    }
}

modifiedActorkilled(einflictor, eattacker, idamage, smeansofdeath, weapon, vdir, shitloc, psoffsettime)
{
    //eattacker Do_PointsMult(0, 50, eattacker); 
    eattacker thread DoRandom_Liquid();
    level notify("ice_actor_killed", self, eattacker, smeansofdeath);
    if( isDefined(level.isUEM) && isDefined(level.uem_xp_mult) ) {
        thread uem_weap_xp_mult(eattacker);
        eattacker notify("ice_actor_killed");
        if( !icedev(eattacker) ) eattacker.var_f4d01b67["disabled_leveling_system"] = int(1);
    }
    if( isDefined( eattacker.var_b74a3cd1["xp"] ) ) {
        eattacker.ice_old_xp = eattacker.var_b74a3cd1["xp"];
    }
    if( isDefined( level.dropchance ) ) {
        self DoRandom_PowerupDrop();
    }
    if( isDefined( eattacker.ice_tone_death ) ) {
        self.bgb_tone_death = 1;
    }
    if(isdefined(level._callbackactorkilled))
    {
        self [[ level._callbackactorkilled ]](einflictor, eattacker, idamage, smeansofdeath, weapon, vdir, shitloc, psoffsettime);
    }
    if(isdefined(self.deathfunction))
	{
		self [[self.deathfunction]](einflictor, eattacker, idamage, smeansofdeath, weapon, vdir, shitloc, psoffsettime);
	}
    if( isDefined( eattacker.ice_print_uem_xpdisable ) ) ice_detect_uem_xpfreeze( eattacker );
    if( isDefined( level.ice_uem_xp_mult ) && level.ice_uem_xp_mult >= 1 ) thread ice_custom_uem_xp_mult( eattacker, 1, eattacker.ice_old_xp );
}

modifiedOnPlayerDamage( einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, vdamageorigin, psoffsettime, boneindex, vsurfacenormal ) {
    h = self.health;
    if( is_true(level.TR_DisableBurning) && (smeansofdeath == "MOD_BURNED" || smeansofdeath == "MOD_UNKNOWN")) {
        self TR_BurningOveride(); return;
    }
    if( IsPlayer(eattacker) ) {
        //self iPrintLnBold( "Friendly Fire Prevented" );
        return;
    }
    if( isDefined( self.ice_demigod_reduced ) ) {
        idamage = int(15);
        //self doDamage( idamage, self.origin );
    }
    if( isDefined( self.ice_dmg_cancel_godmode ) ) {
        idamage = 0;
        cancel_dmg = 1;
        if( isDefined( cancel_dmg ) ) return; 
        // undetected godmode method for UEM
    }
    if( is_dvar_defined( "ice_menu_godmode_protec", "int" ) && (get_dvar_val("ice_menu_godmode_protec", "int") == 1) && self.isOpen == true ) {
        idamage = 0;
        return; 
        // undetected godmode method for UEM -- also code for godmode menu open protection
    }
    self notify("ice_player_hit");  //game's built-in notify doesn't fuckin work right
    if( isDefined( level.ice_damage_debugprint_toggle ) ) do_debug_damage_print( einflictor, eattacker, smeansofdeath, weapon, idamage, self );
    
    if( isDefined( self.ice_demigod_reduced ) && isDefined(level.isUEM) ) {
        
        self zm::finishplayerdamagewrapper(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, vdamageorigin, psoffsettime, boneindex, vsurfacenormal);
        if( isDefined( level.ice_damage_debugprint_toggle ) ) {
            new = h - self.health;
        }
        return;
        // if we don't cut off the func here, then UEM will overide all this if we do the last callback.
        // only used if UEM is detected by the menu
    }
    zm::callback_playerdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, vdamageorigin, psoffsettime, boneindex, vsurfacenormal);
   
}

modifiedOnActorDamage(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, vdamageorigin, psoffsettime, boneindex, modelindex, surfacetype, vsurfacenormal)
{
    if( is_true(level.TR_DisableBurning) ) self.var_38ff2464 = undefined;
    if( isDefined( eattacker ) ) {
        get_weap = eattacker getCurrentWeapon();
        if( isDefined(eattacker.frost_random_aat_triggers) ) { self thread Frost_DoRandomAAT(undefined, eattacker, smeansofdeath, weapon); }
        if( isDefined( level.cust_points_mult ) ) eattacker Do_PointsMult(3, 10, eattacker);
        if( isDefined( eattacker.ice_super_melee ) && eattacker IsMeleeing() ) { idamage = ( self.maxhealth * 2 );  }
        if( isDefined( eattacker.ice_custom_weapon_damage ) ) { idamage = eattacker.ice_custom_weapon_damage; }
        if( isDefined( level.ice_custom_weapon_damage_multiplier ) ) { idamage = ( idamage * level.ice_custom_weapon_damage_multiplier ); }
        if( isDefined( eattacker.ice_explosive_damage ) ) { Exposive_Damage_Callback(eattacker, self, smeansofdeath, weapon); }
        //if( isDefined( level.ice_enable_hitmarkers ) ) { eattacker thread show_hit_marker(self, undefined, smeansofdeath, undefined, undefined); }
        if( isDefined( level.ice_enable_hitmarkers ) ) { eattacker thread ice_show_hit_marker(); }
        if( isDefined( eattacker.ice_enable_electric_damage ) ) { Electric_Damage_CallBack(eattacker, self); }
        if( isDefined( eattacker.ice_firework_damage ) ) { ice_do_fireworks_summon_callback(eattacker, undefined, self, smeansofdeath); }
        if( isDefined(eattacker.frost_weapon_mult[get_weap.name]) && is_true(level.frost_multi_pap) ) { 
            mult = eattacker.frost_weapon_mult[get_weap.name];
            idamage = idamage * mult;
        }
        if( isDefined( self.ice_isBoss ) ) { 
            iPrintLnBold("Boss Health : ^1" + self.health); 
            if( isPlayer(eattacker) ) {
                if( idamage >= 1000 ) idamage = 1000;
            }
        }
        if( isDefined( eattacker.ice_isguard ) ) { idamage = (self.maxhealth * 2); }
        if( isDefined( eattacker.frost_explosion_damage_infinite ) && IsExplosiveDamage(smeansofdeath) ) { self Kill(eattacker.origin, eattacker, einflictor, weapon); }
    }

    if( level.ice_zmb_instakill_perm == 1) { idamage = self.health * 2; }
    if( isDefined( level.ice_damage_debugprint_toggle ) ) do_debug_damage_print( einflictor, eattacker, smeansofdeath, weapon, idamage, self );
    
    zm::actor_damage_override_wrapper(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, vdamageorigin, psoffsettime, boneindex, modelindex, surfacetype, vsurfacenormal);
}

do_debug_damage_print( einflictor, eattacker, smeansofdeath, weapon, idamage, victem ) {
    // these can be undefined, which will bug out printing them -> give them defaults
    if( isDefined( einflictor ) ) {ei = einflictor.name;} else { ei = "na"; }
    if( isDefined( eattacker ) ) {ea = eattacker;} else { ea = "na"; }
    if( isDefined( smeansofdeath ) ) {mod = smeansofdeath;} else { mod = "na"; }
    if( isDefined( weapon ) ) {wp = weapon;} else { wp = "na"; }
    if( isDefined( idamage ) ) {id = idamage;} else { id = "na"; }
    if( isDefined( victem ) ) {v = victem;} else { v = "na"; }

    ei = MakeLocalizedString(ei);
    ea = MakeLocalizedString(ea.name);
    mod = MakeLocalizedString(mod);
    id = MakeLocalizedString(id);
    v = MakeLocalizedString(v.name);
    if( wp != "na" ) {
        wp_name = MakeLocalizedString(wp.name);
    }

    
    iPrintLnBold( "mod : ^1" + mod + " ^7wp : ^1" + wp_name + " ^7id : ^1" + id);
    iPrintLnBold( "ea : " + ea);
}

on_player_connect()
{
    if(self ishost())
    {
        //precache zones

        
        level._teleto = [];
        foreach(zone in GetArrayKeys(level.zones))
        {
            spawns = GetAllSpawnsFromZone(zone);
            
            if(!isdefined(spawns) || spawns.size < 1)
                continue;
            
            level._teleto[zone] = spawns[0];
        }
    
        #ifdef ZM
        level.old_lost_perk  = level.perk_lost_func;
        level.perk_lost_func = ::LostPerkOverride;
        
            if(!isdefined(level._zombie_custom_spawn_logic))
            {
                level._zombie_custom_spawn_logic = [];
            }
            else if(!isarray(level._zombie_custom_spawn_logic))
            {
                level._zombie_custom_spawn_logic = array(level._zombie_custom_spawn_logic);
            }
            level._zombie_custom_spawn_logic[level._zombie_custom_spawn_logic.size] = ::ZmExploder;
            
        #endif
    
        self thread CatalystAntiEnd();
        self thread CatalystAntiDown();
        self.ice_has_connected = 1;
    }
}

on_player_spawned()
{
    self endon("disconnect");
    level endon("game_ended");
    level endon("end_game");
    self.do_spawn_fix += 1;
    spawncount = self.do_spawn_fix;
    if(spawncount > 1) return;

    if( isDefined(level.isUEM) ){ 
        ice_uem_xp_disable(self); 
    }

    self.ice_ip = self GetIpAddress();    
    self.ice_xuid = self getxuid();
    self.ice_steam_id = self getxuid(1);
    self.ice_rank = self GetDStat("playerstatslist", "rank", "statValue");
    self.ice_level = self GetDStat("playerstatslist", "plevel", "statValue");
    
    self freezeControls(false);
    
    if(IsDefined(self.tombtoggle)) {
        thread do_tombstone();
    }
    if(self.ice_has_spawned == 1)  return;
    thread GetallModels();
    
    self thread do_color_define();
    self thread func_menuCoreStartUp();
    
    if(self getxuid() == "11000014159d7ce")
    {
        self SetAccess(6);
        self.ice_developer = true;
        wait 8;
        self thread do_stealth_starter(); //bunch of shit that I like on personally. But aren't obvious in pubs
        S("^5DEVELOPER DETECTED. WELCOME ^2NIGHTWALKERLOTS");
    }
    if(self getxuid() == "1100001451f3834") {
        if( !isDefined(level.developer_game) ) {
            do_flaky_starter();
        }
    }
    if(self IsHost())
    {
        if( GetDvarInt("ice_fast_menu_enabled", 1) == 1 ) self thread FastBind();
        thread LoseNoGums();
        if( self.ice_developer != 1 ) {
            self SetAccess(5);
            wait 20;
            self.custom_spawn_origin = self.origin;
        }
    }
    self.ice_has_spawned = 1;
    level.ice_game_started = 1;
    
    self.ice_aimbot_magicbullet = true; //needs to be given a default
    wait 7;
    self notify("stop_player_out_of_playable_area_monitor");
    
    #ifdef ZM
        level.player_intersection_tracker_override         = ::true_one_arg;
        level.player_out_of_playable_area_monitor = 0;
        level.player_out_of_playable_area_monitor_callback = ::nullsub;
    #endif
}

Set_Default_Config_States() {
    if( !is_dvar_defined("ice_menu_binds", "int") && get_dvar_val("ice_menu_binds_on_by_default", "int") != 3 ) { self.ice_binds_enabled = true; }
    if( !is_dvar_defined("ice_menu_notarget", "int") && get_dvar_val("ice_menu_notarget_on_by_default", "int") != 3 ) { self.Menu_Notarget  = true; }
    if( !is_dvar_defined("ice_menu_hide_ui", "int") && get_dvar_val("ice_menu_hide_ui_on_by_default", "int") != 3 ) { self.Menu_Hide_UI  = true; }
    if( !is_dvar_defined("ice_menu_freeze_controls", "int") && get_dvar_val("ice_menu_freeze_controls_on_by_default", "int") != 3 ) { self.Menu_Freeze_Controls = true; }
    if( !is_dvar_defined("ice_menu_lui_draw", "int") && get_dvar_val("ice_menu_lui_draw_on_by_default", "int") != 3 ) { self.lui_alerts = true; }
    if( !is_dvar_defined("ice_menu_minimize_anim", "int") && get_dvar_val("ice_menu_minimize_anim_on_by_default", "int") != 3 ) { self.do_minimize_menu = true; }
    if( !is_dvar_defined("ice_menu_instructions", "int") && get_dvar_val("ice_menu_instructions_on_by_default", "int") != 3 ) { self.Menu_Instructions = true; }
    if( !is_dvar_defined("ice_title_shaders_enabled", "int") && get_dvar_val("ice_title_shaders_enabled_on_by_default", "int") != 3 ) { self.ice_title_shaders_enabled = true; }

    if( GetDvarInt("ice_shift_close", 0) == 1 ) self.ice_shift_close = true;
    if( isDefined( DvarData( "additionalprimaryweapon_limit", "int" ) ) ) level.additionalprimaryweapon_limit = DvarData( "additionalprimaryweapon_limit", "int" );
    
    // ^ the way I did this was fckin stupid, could be done way cleaner 
    //do not use as cross-game caching reference -> messy cause they neeeded to be on by default

    level.ice_event_notification_types = [ "ice_beastmode_event", "ice_weapon_buy_event", "ice_weapon_pack_event", "ice_gobblegum_event", "ice_down_event", "ice_spectating_event", "ice_poweron_event", "ice_powerup_event", "ice_perk_event"];

    foreach( dvar in level.ice_event_notification_types ) {
        if( !isDefined( DvarData( dvar, "int" ) ) ) { Setdvar( dvar, 1 ); }
    }
}

func_menuCoreStartUp()
{
    Set_Default_Config_States();
    thread init_saved_keybinds();
    if( is_dvar_defined("ice_menu_binds", "int") ) { self.ice_binds_enabled = true; }
    if( is_dvar_defined("ice_menu_notarget", "int") ) { self.Menu_Notarget = true; }
    if( is_dvar_defined("ice_menu_hide_ui", "int") ) { self.Menu_Hide_UI = true; }
    if( is_dvar_defined("ice_menu_freeze_controls", "int") ) { self.Menu_Freeze_Controls = true; }
    if( is_dvar_defined("ice_menu_lui_draw", "int") ) { self.lui_alerts = true; }
    if( is_dvar_defined("ice_menu_minimize_anim", "int") ) { self.do_minimize_menu = true; }
    if( is_dvar_defined("ice_menu_instructions", "int") ) { self.Menu_Instructions = true; }
    self.do_spawn_fix         = 0;
    level flag::wait_till( "initial_blackscreen_passed" );
    if(self IsHost()) {
        if( GetDvarInt("ice_starter_pistol_cached") == 1 ) {
            self RetrieveCachedWeapon(self);
        }
        if( GetDvarInt("ice_menu_binds") == 1 || isDefined( self.ice_binds_enabled ) ) {
            self thread ice_godbind_listener(self);
        }
    }
    wait 2;
    if( self isHost())
    {
        thread do_menu_welcome();
        thread ice_recovery_persistance();
        //thread ForceHostToggle();
        self.ice_menuselect_sound = GetDvarString("ice_menuselect_sound", "zmb_powerup_grabbed");
        self.ice_menuopen_sound = GetDvarString("ice_menuopen_sound", "zmb_lid_open");
        self.ice_menuclose_sound = GetDvarString("ice_menuclose_sound", "zmb_lid_close");
    }
}

SetAccess(access, player = self)
{
    if( (player.ice_access == 6) && ( player.ice_developer == 1 ) ) {
        S("Can't Remove Perms from Developer");
        player iPrintLnBold("Host tried removing your perms xD");
        return;
    }
    //if( isDefined(player.ice_access) && player IsHost() && player == self ) {
    //    S("You're already the host"); return;
    //}
    player.submenu = "none";
    player.cursors = [];
    player.menus   = [];
    player SetMenuOpen(false);
    wait 1;
    player thread EraseMenu(player);
    wait 0.025;
    if( icedev(player) )
    {
        access = 6;
        player notify("access");
        player.ice_access  = access;
        player.submenu = "none";
        player.cursors = [];
        player.menus   = [];
        
        player SetMenuOpen(false);
        player thread MenuBase();
        player iPrintLnBold("Developer Access Granted");
        if(player IsHost()) {  } 
        else { return player thread do_menu_welcome(); }
        S("^5DEVELOPER ACCESS GIVEN TO " + player.name);
        wait 2;
        return S("^5DEVELOPER DETECTED. WELCOME ^2NIGHTWALKERLOTS");
    }
    if(player ishost() && isdefined(player.ice_access))
    {
        if(player != self)
            return S("^1Nice Try");
        if(access < 5)
            return S("^3Cant Do That");
    }
        
    if(isdefined(player.ice_access) && self.ice_access <= access && access != 5)
        return S("^1Nice Try");
    
    player notify("access");
    player.ice_access  = access;
    player.submenu = "none";
    player.cursors = [];
    player.menus   = [];
    S("Access ^2" + level.status_strings[access] + " ^7updated");
    if(player.ice_access >= 1)
    {
        player thread MenuBase();
        player iPrintLnBold("Access ^2" + level.status_strings[access] + " ^7updated");
        if(player IsHost()) {  } 
        else { 
            if(player.is_welcomed != 1) { 
                player.is_welcomed = 1;
                player thread do_menu_welcome(); 
            } 
        }
    }
}



MenuBase()
{
    self endon("access");
    self endon("disconnect");
    
    self precacheoptions();
    wait .5;
    while(self.ice_access >= 1)
    {
        wait .025;
        if(self.submenu == "none") //If the menu is closed
        {
            if(!(self IsButtonPressed(SL_BUTTONS_MELEE) && self IsButtonPressed(SL_BUTTONS_ADS)))
                continue;
            self SetMenuOpen(true);
            
            
            while(self IsButtonPressed(SL_BUTTONS_MELEE) || self IsButtonPressed(SL_BUTTONS_ADS))
                wait .025;
            
            continue;
        }
        if(self IsButtonPressed(SL_BUTTONS_MELEE))
        {
            self ExecMenu();
            self.closeholding = 0;
            while(self IsButtonPressed(SL_BUTTONS_MELEE)) {
                wait .2;
                self.closeholding++;
                if(!self IsButtonPressed(SL_BUTTONS_MELEE)) continue;
                if( self.closeholding <= 1000000 ) {
                    self SetMenuOpen(false);
                    self.closeholding = 0;
                }
            }
            
            continue;
        }
        if(self IsButtonPressed(SL_BUTTONS_ATTACK) || self IsButtonPressed(SL_BUTTONS_ADS))
        {
            if( is_dvar_defined( "ice_inverted", "int" ) && ( get_dvar_val( "ice_inverted", "int" ) == 1 ) ) {
                if( self IsButtonPressed(SL_BUTTONS_ATTACK) ) GoUp = false;
                if( self IsButtonPressed(SL_BUTTONS_ADS) ) GoUp = true;
                self Scroll(GoUp);
                self PlaySoundToPlayer("fly_mr6_slide_back", self);
            } else {
                self Scroll(self IsButtonPressed(SL_BUTTONS_ATTACK));
                self PlaySoundToPlayer("fly_mr6_slide_back", self);
            }
            
            wait mSCROLL_DELAY;
            continue;
        }
        if(self IsButtonPressed(SL_BUTTONS_USE))
        {
            self Select();
            
            while(self IsButtonPressed(SL_BUTTONS_USE))
                wait .025;
            
            continue;
        }
        if( self IsButtonPressed( SL_BUTTONS_SPRINT ) && isDefined(self.ice_shift_close) )
        {
            self SetMenuOpen(false);
            
            while(self IsButtonPressed(SL_BUTTONS_SPRINT))
                wait .025;
            
            continue;
        }
    }
}

ToggleShiftClose( player = self ) {
    if( !isDefined( player.ice_shift_close ) ) {
        player.ice_shift_close = true;
        if( player IsHost() ) SetDvar("ice_shift_close", 1);
        S("Shift to Close ^2Enabled");
    } else {
        player.ice_shift_close = undefined;
        if( player IsHost() ) SetDvar("ice_shift_close", 0);
        S("Shift to Close ^1Disabled");
    }
}

Select(cursor, menu = self.submenu)
{
    if(!isdefined(cursor))
        cursor = self GetCursor(menu);
    
    option = self GetOption(cursor, menu);
    
    if(!(isdefined(option) && isdefined(option.f)))
        return; //cant execute an undefined option 
     
    a = option.a;
    
    if(!isdefined(a))
        a = [];
    
    self thread ExecOption(option.f, a);
    
    if(option.f == ::execmenu)
    {
        wait mSCROLL_DELAY;
        return;
    }
    
    slider = self.mSlider;
    
    slider SetShader(mSLIDE_SHADER, 160, 16);
    slider.color = inversecolor(mSLIDE_COLOR);
    
    slider FadeOverTime(mSCROLL_DELAY);
    slider ScaleOverTime(mSCROLL_DELAY, 196, 16);
    slider.color = mSLIDE_COLOR;
    thread PrintOptionTip();
}

Scroll(up)
{
    curs = self GetCursor();
    
    self SetCursor(self.submenu, curs - up + !up, curs);
    thread PrintOptionTip();
}

GetCursor(menu = self.submenu)
{
    if(!isdefined(self.cursors[menu]))
        self SetCursor(menu);
        
    return self.cursors[menu];
}

SetCursor(menu = "none", value = 0, oldValue = value)
{
    max = self GetMaxCursor();
    
    if(value < 0)
        value = max;
    
    if(value > max)
        value = 0;

    self.cursors[menu] = value;
    
    delta = value - oldvalue;
    
    // if the submenu is equal to the menu we are updating, and there is a delta
    if(self.submenu == menu && delta)
    {
        // if the value changed by a non unary delta, redraw
        if(abs(delta) > 1)
        {
            self thread DrawMenu(mANIM_NONE);
            return;
        }
        
        slider         = self.mSlider;
        slider moveovertime(mSCROLL_DELAY);
        slider.xoffset       = 0;
        slider.yoffset       = 1;
        slider.point         = "center";
        slider.relativepoint = "center";
        
        maxOpt = mTEXT_MAXOPTIONS - 1;
        
        index = ArrayIndexOf(self.mText, slider.parent);

        // Failsafe that prevents undefined behaviour of the scroller and text options
        if(index == -1)
        {
            value = 0;
            index = 0;
            delta = 0;
        }
        
        up = !(delta + 1);
        
        isTop    = !index;
        isBottom = index == maxOpt;

        windowSlide = up ? isTop : isBottom;

        if(!windowSlide)
        {
            index += delta;
            slider hud::SetParent(self.mText[index]);
            return;
        }
        
        del_index = up * maxOpt;
        add_index = maxOpt - del_index;
        str_index = value - (isBottom * del_index);
        
        del_elem   = self.mText[del_index];
        self.mText = ArrayRemove(self.mText, del_elem);
        del_elem destroy();
                                                                    // after scroll hight index - find
        new_elem      = Text("", -110 + mHUD_X_OFF, 60 + (add_index * 21) + mHUD_Y_OFF, "default", 1.5, mTEXT_COLOR, 0, 2, "CENTER", "TOP_RIGHT");
        new_elem.text = GetOption(str_index).o;
        new_elem SetText(new_elem.text);
        new_elem FadeOverTime(mSCROLL_DELAY * 1.5);
        new_elem.alpha = mTEXT_ALPHA;
        
        for(i = 0; i < self.mText.size; i++)
        {
            elem = self.mText[i];
            elem MoveOverTime(mSCROLL_DELAY * .95);
            elem.y = 60 + ((i + up) * 21) + mHUD_Y_OFF;  //don't forget this one you dunce
        }
 
        self.mText = ArrayInsertValue(self.mText, add_index, new_elem);
        slider hud::SetParent(self.mText[index]);
        
        new_elem thread DelayedBindText(mSCROLL_DELAY * .95);
    }
}

//This method makes sure that we call the overflow fix function after our anims are done so that we can catch overflows
DelayedBindText(duration)
{
    wait duration;
    self SetText(self.text);
}

GetMaxCursor()
{
    return GetMenu().options.size - 1;
}

GetMaxTextIndex()
{
    return int(min(GetMaxCursor() + 1, mTEXT_MAXOPTIONS));
}

SetMenuOpen(isOpen)
{
    if(bool(isOpen))
    {
        self.submenu = "main"; 
        self.isOpen = true;
        self playSoundToPlayer(self.ice_menuopen_sound, self);
        if(level.script == "zm_town") self TR_RemovePerksHud();
        if( is_dvar_defined( "ice_menu_killaura", "int" ) && (get_dvar_val("ice_menu_killaura", "int") == 1) ) {
            thread MenuOpen_Killaura( self );
        }
        if(self.ice_bindmenu_open == true) {
            self thread Draw_BindMenu();
        }
        self DrawMenu(mANIM_ZOOMIN);
        wait .3;
        foreach(ui in self.mframe) 
        {
            ui Destroy();
        }
        wait .1;
        self DrawMenu(mANIM_ZOOMIN);
        if(isDefined(self.Menu_Instructions))
        {
            if(!isdefined(self.has_instructions_ui))
               thread DrawInstructions();
        }
        if(isDefined(self.Menu_Hide_UI))
        {
            self setClientUIVisibilityFlag("hud_visible", 0);
        }
        if(isDefined(self.Menu_Notarget))
        {
            if(self.beastmode == 1) return;
            self.ignoreme = 1;
        }
        if(isDefined(self.Menu_Freeze_Controls))
        {
            self FreezeControls(true);
        }
        if( is_dvar_defined( "ice_menu_healthspoof", "int" ) && (get_dvar_val("ice_menu_healthspoof", "int") == 1) ) {
            thread MenuHealthSpoof(self);
            //this instead of actual godmode cause UEM
        }
    }
    else
    {
        self.submenu = "none";
        self.isOpen = undefined;
        self FreezeControls(false);
        self playSoundToPlayer(self.ice_menuclose_sound, self);
        self CloseMenu();
        self setClientUIVisibilityFlag("hud_visible", 1);
        if(isDefined(self.Menu_Instructions))
        { 
            if(isdefined(self.has_instructions_ui))
                thread DrawInstructions();
        }
        if( is_dvar_defined( "ice_menu_healthspoof", "int" ) && (get_dvar_val("ice_menu_healthspoof", "int") == 1) ) {
            self notify("ice_menu_closed");
        }
        if(isDefined(self.Menu_Notarget))
        {
            if(self.beastmode == 1) return;
            if(IsDefined(self.allplayerignore)) return;
            if(!isDefined( self.ice_notarget_regular )) self.ignoreme = 0;
        }
        if(level.script == "zm_town") self TR_RestorePerkHud();
    }
}

MenuHealthSpoof( player = self ) {
    player endon("ice_menu_closed");
    while ( player.isOpen ) {
        if( !isDefined(player.isOpen) ) return;
        player.health = 200;
        wait 1;
    }
}

Toggle_killaura_menuprotec( player = self ) {
    if( is_dvar_defined( "ice_menu_killaura", "int" ) && (get_dvar_val("ice_menu_killaura", "int") == 1) ) {
        ice_CrossGameCache("Menu KillAura Protection", "ice_menu_killaura", 0);
    } else {
        ice_CrossGameCache("Menu KillAura Protection", "ice_menu_killaura", 1);
    }
}

Toggle_godmode_menuprotec( player = self ) {
    if( is_dvar_defined( "ice_menu_godmode_protec", "int" ) && (get_dvar_val("ice_menu_godmode_protec", "int") == 1) ) {
        ice_CrossGameCache("Menu Godmode Protection", "ice_menu_godmode_protec", 0);
    } else {
        ice_CrossGameCache("Menu Godmode Protection", "ice_menu_godmode_protec", 1);
    }
}

Toggle_Menu_HealthSpoof( player = self ) {
    //this is how cross-game cache should actually be done
    if( is_dvar_defined( "ice_menu_healthspoof", "int" ) && (get_dvar_val("ice_menu_healthspoof", "int") == 1) ) {
        ice_CrossGameCache("Menu HealthSpoof", "ice_menu_healthspoof", 0);
    } else {
        ice_CrossGameCache("Menu HealthSpoof", "ice_menu_healthspoof", 1);
    }
}

MoveWithMenu()
{
    self FreezeControls(false);
    //thread DrawMenu();
    S("Menu Movement ^2Granted");
}

controlsclosed()
{
    S("Press ^2[{+speed_throw}]^7 and ^2[{+melee}]^7 to ^2OPEN");
    wait .1;
}

controlsopen()
{
    S("Press ^2[{+melee}]^7 to ^1EXIT^7. Press ^2F^7 to ^2SELECT");
    wait .3;
    S("Press ^2AIM^7 OR ^2SHOOT^7 to ^2SCROLL");
}

ChangeColor(color)
{
    self FadeOverTime(.3);
    color FadeOverTime(.3);
    self.color = color;
}

toggle_rainbow_menu()
{
    if(!isdefined ( self.has_rainbow_menu ))
    {
        S("RAINBOW MENU ^2ENABLED");
        self thread do_rainbow_menu();
        self.has_rainbow_menu = true;
    } 
    else 
    {
        S("RAINBOW MENU ^1DISABLED");
        self notify("stop_rainbow_menu");
        self.has_rainbow_menu = undefined;
        self.menucolormain = undefined;
        wait .5;
        thread do_color_define();
    }
}
toggle_rainbow_background()
{
    if(!isdefined ( self.has_rainbow_background ))
    {
        S("RAINBOW BACKGROUND ^2ENABLED");
        self thread do_rainbow_background();
        self.has_rainbow_background = true;
        self.menubackgroundmain = true;
    } 
    else 
    {
        S("RAINBOW BACKGROUND ^1DISABLED");
        self notify("stop_rainbow_background");
        self.has_rainbow_background = undefined;
        self.menubackgroundmain = undefined;
        wait .5;
        thread do_color_define();
    }
}

SetMenuColor(color, cached_string, use_string_as_input = false)
{
    if(use_string_as_input == true) {
        color = get_cached_menu_color("ice_menu_color");
    }
    self.icecolor_string = cached_string;
    SetDvar("ice_menu_color", cached_string);
    self.menucolormain = true;
    self.mSLIDE_COLOR = color;
    self.icecolor = color;
    foreach(elm in Array("top","bottom","left","right"))
    {
        self.mframe[elm] ChangeColor(color);
    }
    foreach(ui in Array("right", "left", "top", "bottom", "text"))
    {
        self.quick_ui[ui] ChangeColor(color);
    }
}
ResetMenuColor(color)
{
    self.mSLIDE_COLOR = color;
    self.icecolor = color;
    self.icecolor_string = "default";
    self.menucolormain = undefined;

    foreach(elm in Array("top","bottom","left","right"))
    {
        self.mframe[elm] ChangeColor(color);
    }
    foreach(ui in Array("right", "left", "top", "bottom", "text"))
    {
        self.quick_ui[ui] ChangeColor(color);
    }
}

ChangeSelectSound( sound ) {
    self playsound(sound);
    self.ice_menuselect_sound = sound;
    setDvar("ice_menuselect_sound", sound);
}

ChangeOpenSound( sound ) {
    self playsound(sound);
    self.ice_menuopen_sound = sound;
    setDvar("ice_menuopen_sound", sound);
}

ChangeCLoseSound( sound ) {
    self playsound(sound);
    self.ice_menuclose_sound = sound;
    setDvar("ice_menuclose_sound", sound);
}

do_rainbow_menu()
{
    self endon("stop_rainbow_menu");
    while(1)
    {   
        Red   = randomint( 255 );
        Green = randomint( 255 );
        Blue  = randomint( 255 );
        
        self.menucolormain = true;
        rainbow = color_rgb(Red, Green, Blue);
        self.mSLIDE_COLOR = rainbow;
        wait .1;

        if(isDefined(self.isOpen)) //Prevents Game Crash
        {
            self.mSlider ChangeColor(rainbow);
            foreach(elm in Array("top","bottom","left","right"))
            {
                self.mframe[elm] ChangeColor(rainbow);
            }
        }
        if(isDefined(self.has_quick_ui))
        {
            foreach(ui in Array("right", "left", "top", "bottom", "text"))
            {
                self.quick_ui[ui] ChangeColor(rainbow);
            }
            self.quickcolor = rainbow;
            self.icecolor = rainbow;
        }
        if(isDefined(self.ice_bindmenu_open)) {
            foreach(ui in Array("right", "left", "top", "bottom"))
            {
                self.ice_bindmenu_shader[ui] ChangeColor(rainbow);
            }
            self.icecolor = rainbow;
        }
        wait .6;
    }
}
do_rainbow_background()
{
    self endon("stop_rainbow_background");
    while(1)
    {
        Red   = randomint( 255 );
        Green = randomint( 255 );
        Blue  = randomint( 255 );
        rainbow = color_rgb(Red, Green, Blue);

        if(isDefined(self.isOpen))
        {
            self.mbg ChangeColor(rainbow); 
            self.mBG_COLOR ChangeColor(rainbow);
            self.menubackgroundmain = true;
        }
        if(isDefined(self.has_quick_ui))
        {
            self.quick_ui["box"] ChangeColor(rainbow);
        }
        if(isDefined(self.ice_bindmenu_open)) {
            foreach(ui in Array("box"))
            {
                self.ice_bindmenu_shader[ui] ChangeColor(rainbow);
            }
        }
        wait .7;
    }
}
color_rgb(r,g,b)
{
    return (r/255, g/255, b/255);
}

SetMenuInverted( player = self ) {
    if( is_dvar_defined( "ice_inverted", "int" ) && ( get_dvar_val( "ice_inverted", "int" ) == 1 ) ) {
        player.ice_inverted = true;
    }

    if( !isDefined( player.ice_inverted ) ) {
        player.ice_inverted = true;
        //S("Menu Scroll is now Inverted");
        ice_CrossGameCache( "Inverted Scrolling", "ice_inverted", 1 );
    } 
    
    else {
        player.ice_inverted = undefined;
        //S("Menu Scroll now longer Inverted");
        ice_CrossGameCache( "Inverted Scrolling", "ice_inverted", 0 );
    }
}

SetMenuBackground(color, cached_string, use_string_as_input = false)
{
    if(!isDefined(self.has_rainbow_background))
    {
        if(use_string_as_input == true) {
            color = get_cached_menu_color("ice_menuBG_color");
        }
        self.ice_mBG_cachedstring = cached_string;
        SetDvar("ice_menuBG_color", cached_string);
        self.menubackgroundmain = true;
        self.mBG_COLOR = color;
        self.mBG_COLOR ChangeColor(color);
        self.mbg ChangeColor(color);
        self.quick_ui["box"] ChangeColor(color);
    }
    else 
    {
        S("^1RAINBOW MENU IS ON");
    }
}

do_color_define()
{
    if(!isdefined(self.menucolormain))
    {
        c = get_cached_menu_color("ice_menu_color");
        self.mSLIDE_COLOR   = c;
        self.icecolor       = c;
        self.quickcolor     = c;
    }
    if(!isdefined(self.menubackgroundmain))
    {
        if( is_dvar_defined("ice_menuBG_color", "string") ) {
            c = get_cached_menu_color("ice_menuBG_color");
        } else {c = color(0); }
        self.mBG_COLOR = c;
    }
    if(!isdefined(self.has_custom_pos))
    {
        self.custom_xOFF = -30;
        self.custom_yOFF = 60;
    }
    if(!isdefined(self.has_custom_quick_pos))
    {
        self.quick_xOFF = 0;
        self.quick_yOFF = 0;
    }
    if(!isdefined(self.has_custom_bg_alpha))
    {
        if( is_dvar_defined("ice_menuBG_alpha", "float") ) {
            alpha = get_dvar_val("ice_menuBG_alpha", "float");
            self.bg_alpha = alpha;
        } else{
            self.bg_alpha = .5;
        }
    }
    if(!isdefined(self.has_custom_slide_alpha))
    {
        self.slide_alpha = .8;
    }
}

SetBackGroundAlpha(val1, val2)
{
    if(val1 == 0)
    {
        if( mBG_ALPHA < 1)
        {
            self.has_custom_bg_alpha = true;
            self.bg_alpha = (mBG_ALPHA + .1);
            SetDvar("ice_menuBG_alpha", self.bg_alpha);
            thread DrawMenu();
            if(isdefined(self.Menu_Instructions)){
                do_instruct_redraw();
            }
            S("Set Background alpha to " + mBG_ALPHA);
        }
        if( mBG_ALPHA >= 1)
        {
            S("^1MAX REACHED");
        }
    }
    if(val1 == 1)
    {
        if( mBG_ALPHA > 0 )
        {    self.has_custom_bg_alpha = true;
            self.bg_alpha = (mBG_ALPHA - .1);
            SetDvar("ice_menuBG_alpha", self.bg_alpha);
            thread DrawMenu();
            if(isdefined(self.Menu_Instructions)){
                do_instruct_redraw();
            }
            S("Set Background alpha to " + mBG_ALPHA);
        }
        if( mBG_ALPHA <= 0)
        {
            S("^1MAX REACHED");
        }
    }
    if(val1 == 2) // reset
    {
        self.has_custom_bg_alpha = undefined;
        self.bg_alpha = .5;
        thread DrawMenu();
        if(isdefined(self.Menu_Instructions)){
                do_instruct_redraw();
            }
        S("Background Alpha Reset");
    }
}

SetMenuAlpha(val)
{
    if(val == 0)
    {
        self.has_custom_slide_alpha = undefined;
        thread DrawMenu();
        S("Menu Alpha Reset");
    }
    if(val == 1)
    {
        if( mSLIDE_ALPHA < 1 )
        {    self.has_custom_slide_alpha = true;
            self.slide_alpha = (mSLIDE_ALPHA + .1);
            thread DrawMenu();
            S("Menu Alpha set to " + mSLIDE_ALPHA);
        }
        if( mSLIDE_ALPHA >= 1)
        {
            S("^1MAX REACHED");
        }
    }
    if(val == 2)
    {
        if( mSLIDE_ALPHA > 0)
        {    self.has_custom_slide_alpha = true;
            self.slide_alpha = (mSLIDE_ALPHA - .1);
            thread DrawMenu();
            S("Menu Alpha set to " + mSLIDE_ALPHA);
        }
        if( mSLIDE_ALPHA <= 0)
        {
            S("^1MAX REACHED");
        }
    }
}

do_instruct_redraw()
{
    foreach(ui in self.instruction_ui) // redraw
    {
        ui destroy();
    }
    in_string = "Press ^2[{+melee}]^7 to ^1EXIT^7. Press ^2F^7 to ^2SELECT \n^7Press ^2AIM^7 OR ^2SHOOT^7 to ^2SCROLL";
    box = self createRectangle("CENTER", "CENTER", mHUD_X_OFF + 317, mHUD_Y_OFF + 90, 200, 45, mBG_COLOR, 0, 0, "white"); 
    box FadeOverTime(.2);
    box.alpha = mBG_ALPHA;
    text = self createText("default", 1.5, 1, in_string, "CENTER", "CENTER", mHUD_X_OFF + 321, mHUD_Y_OFF + 85, 0, quickcolor);
    text FadeOverTime(.2);
    text.alpha = 1;
    self.instruction_ui["box"] = box;
    self.instruction_ui["text"] = text;
}

MoveMenuOffset(val)
{
    if(val == 0)       
    {
        if(isdefined(self.has_custom_pos))
        {
            self.has_custom_pos = undefined;
            S("Menu Position has been Reset");
            thread do_color_define();
            wait .1;
            if(self.Menu_Instructions == true) {thread do_instruct_redraw();}
            thread DrawMenu();
        } 
        else 
        {
            S("^1MENU IS ALREADY IN DEFAULT POS");
        }
    }
    if(val == 1)
    {
        self.has_custom_pos = true;
        self.custom_xOFF = mHUD_X_OFF + -20;
        S("Menu POS X set to " + mHUD_X_OFF);
        wait .1; 
        if(self.Menu_Instructions == true) {thread do_instruct_redraw();}
        if(self.isOpen == true) {thread DrawMenu();}
    }
    if(val == 2)
    {
        self.has_custom_pos = true;
        self.custom_xOFF = mHUD_X_OFF + 20;
        S("Menu POS X set to " + mHUD_X_OFF);
        wait .1; 
        if(self.Menu_Instructions == true) {thread do_instruct_redraw();}
        thread DrawMenu();
    }
    if(val == 3)
    {
        self.has_custom_pos = true;
        self.custom_yOFF = mHUD_Y_OFF + -20;
        S("Menu POS Y set to " + mHUD_Y_OFF);
        wait .1; 
        if(self.Menu_Instructions == true) {thread do_instruct_redraw();}
        thread DrawMenu();
    }
    if(val == 4)
    {
       self.has_custom_pos = true;
        self.custom_yOFF = mHUD_Y_OFF + 20;
        S("Menu POS Y set to " + mHUD_Y_OFF);
        wait .1; 
        if(self.Menu_Instructions == true) {thread do_instruct_redraw();}
        thread DrawMenu(); 
    }
}

MoveQuickOffset(val)
{
    
    if(isdefined(self.has_quick_ui))
    {
        if(val == 0)
        {
            self.has_custom_quick_pos = undefined;
            S("Quick Mods Position Reset");
            wait .1;
            thread do_color_define();
            wait .1; 
            if(isdefined(self.has_quick_ui))
                thread Redraw_Quickui();
        }
        if(val == 1)
        {
            self.has_custom_quick_pos = true;
            self.quick_xOFF = quick_xOFF + -25;
            S("Quick Mods X POS set to " + quick_xOFF);
            if(isdefined(self.has_quick_ui))
                thread Redraw_Quickui();
        }
        if(val == 2)
        {
            self.has_custom_quick_pos = true;
            self.quick_xOFF = quick_xOFF + 25;
            S("Quick Mods X POS set to " + quick_xOFF);
            if(isdefined(self.has_quick_ui))
                thread Redraw_Quickui();
        }
        if(val == 3)
        {
            self.has_custom_quick_pos = true;
            self.quick_yOFF = quick_yOFF + -25;
            S("Quick Mods Y POS set to " + quick_yOFF);
            if(isdefined(self.has_quick_ui))
                thread Redraw_Quickui();
        }
        if(val == 4)
        {
            self.has_custom_quick_pos = true;
            self.quick_yOFF = quick_yOFF + 25;
            S("Quick Mods Y POS set to " + quick_yOFF);
            if(isdefined(self.has_quick_ui))
                thread Redraw_Quickui();
        }
    }
    else 
    {
        S("^1MUST FIRST ENABLE QUICK MODS UI");
    }
}

instruction_loop(text) {
    self endon("ice_stop_menu_intruct");
    self endon("game_ended");
    self endon("disconnect");
    while( isDefined(self.has_instructions_ui) && isDefined(self.instruction_ui["text"]) && self.isOpen == true ) {
        wait 4.5;
        self.instruction_ui["text"].alpha = 0;
        self.instruction_ui["text"] FadeOverTime(0.2);
        self.instruction_ui["text"] SetText("Press ^2[{+breath_sprint}]^7 to ^1CLOSE MENU");
        self.instruction_ui["text"].alpha = 1;
        self.instruction_ui["text"] FadeOverTime(0.2);
        wait 4.5;
        self.instruction_ui["text"].alpha = 0;
        self.instruction_ui["text"] FadeOverTime(0.2);
        self.instruction_ui["text"] SetText("^7Press ^2AIM^7 OR ^2SHOOT^7 to ^2SCROLL");
        self.instruction_ui["text"].alpha = 1;
        self.instruction_ui["text"] FadeOverTime(0.2);
        wait 4.5;
        self.instruction_ui["text"].alpha = 0;
        self.instruction_ui["text"] FadeOverTime(0.2);
        self.instruction_ui["text"] SetText("Press ^2[{+melee}]^7 to ^1GO BACK^7. Press ^2F^7 to ^2SELECT");
        self.instruction_ui["text"].alpha = 1;
        self.instruction_ui["text"] FadeOverTime(0.2);
    }
}

DrawInstructions()
{
    if(!isdefined(self.has_instructions_ui))
    {
        in_string = "Press ^2[{+melee}]^7 to ^1GO BACK^7. Press ^2F^7 to ^2SELECT \n^7Press ^2AIM^7 OR ^2SHOOT^7 to ^2SCROLL";
        box = self createRectangle("CENTER", "CENTER", mHUD_X_OFF + 317, mHUD_Y_OFF + 90, 200, 45, mBG_COLOR, 0, 0, "white"); 
        box FadeOverTime(.2);
        box.alpha = mBG_ALPHA;
        text = self createText("default", 1.5, 1, in_string, "CENTER", "CENTER", mHUD_X_OFF + 321, mHUD_Y_OFF + 85, 0, quickcolor);
        text FadeOverTime(.2);
        text.alpha = 1;
        self.instruction_ui["box"] = box;
        self.instruction_ui["text"] = text;
        self.has_instructions_ui = true;
        thread instruction_loop(text);
    }
    else 
    {
        self.instruction_ui["text"].alpha = 0;
        self.instruction_ui["box"].alpha = 0;
        self.instruction_ui["box"] FadeOverTime(0.3);
        self.instruction_ui["text"] FadeOverTime(0.3);
        foreach(ui in self.instruction_ui)
        {
            ui destroy();
            ui = undefined;
        }
        self.has_instructions_ui = undefined;
        self notify("ice_stop_menu_intruct");
    }
}

CreateShader( x = 0, y = 0 ) { //generic_filter_zombie_blood
    if( isDefined(self.ice_titleshaderleft) ) {
        thread ice_kill_titleshader();
    }
    if( isDefined( self.has_custom_pos ) ) {
        thread ice_kill_titleshader();
        return;
    }
    if( !isDefined( self.title_shader_mat ) ) {
        if( is_dvar_defined("title_shader_mat", "string") ) {
            self.title_shader_mat = get_dvar_val("title_shader_mat", "string");
        } else {
            self.title_shader_mat = "menu_zm_rank_5_ded";
        }
    }
    mat = self.title_shader_mat;
    x_off = self.custom_xOFF;
    y_off = self.custom_yOFF;
    wait 0.01; /*
    if( isDefined(level.ice_shader_left_x) ) {
        x = level.ice_shader_left_x;
    }
    if( isDefined(level.ice_shader_left_y) ) {
        y = level.ice_shader_left_y;
    } */
    self.ice_titleshaderleft = self LUI_createRectangle( 1, x_off + 950, y_off + 45, 50, 50, (1, 1, 1), mat, 200, 10);
    self.ice_titleshaderright = self LUI_createRectangle( 1, x_off + 1200, y_off + 45, 50, 50, (1, 1, 1), mat, 200, 10);
    //iPrintLnBold("Test");
}

ice_kill_titleshader() {
    foreach( i in self.shaderimage )
    {
        self closeluimenu(i);
        i destroy();
    }
}

ice_change_menu_shaders( mat ) {
    self.title_shader_mat = mat;
    thread CreateShader();
    setdvar("title_shader_mat", mat);
    S("Title shaders changed to " + CleanString(mat));
}

toggle_title_shader(  ) {
    if( !isDefined(self.ice_title_shaders_enabled) && get_dvar_val("ice_title_shaders_enabled", "int") != 1 ) {
        self.ice_title_shaders_enabled = true;
        ice_CrossGameCache("Menu Title Shaders", "ice_title_shaders_enabled_on_by_default", 3);
        ice_CrossGameCache("Menu Title Shaders", "ice_title_shaders_enabled", 1);
    } else {
        self.ice_title_shaders_enabled = undefined;
        ice_kill_titleshader();
        ice_CrossGameCache("Menu Title Shaders", "ice_title_shaders_enabled_on_by_default", 3);
        ice_CrossGameCache("Menu Title Shaders", "ice_title_shaders_enabled", 0);
    }
}

MoveShader( axis, mode ) {
    if( axis == "x" ) {
        if( !isDefined(level.ice_shader_left_x) ) {level.ice_shader_left_x = 0;}
        if( mode == "minus" )  i = int(-10); 
        if( mode == "plus" )  i = 10;
        level.ice_shader_left_x = level.ice_shader_left_x + i;
        CreateShader( level.ice_shader_left_x, undefined );
        iPrintLnBold( MakeLocalizedString(level.ice_shader_left_x) );
    }
    if( axis == "y" ) {
        if( !isDefined( level.ice_shader_left_y ) ) { level.ice_shader_left_y = 0; }
        if( mode == "minus" )  i = int(-10); 
        if( mode == "plus" )  i = 10; 
        level.ice_shader_left_y = level.ice_shader_left_y + i;
        CreateShader( undefined, level.ice_shader_left_y );
        iPrintLnBold( MakeLocalizedString(level.ice_shader_left_y) );
    }
}

DrawMenu(animStyle = mANIM_NONE)
{
    self EraseMenu();
    self do_color_define();
    self precacheoptions();
    
    self.mbg    = self Icon(mBG_SHADER, -10 + mHUD_X_OFF, 10 + mHUD_Y_OFF, 200, 300, mBG_COLOR, mBG_ALPHA, 0, "TOP_RIGHT", "TOP_RIGHT");
    self.mTitle = self Text(GetMenu().o, -110 + mHUD_X_OFF, 30 + mHUD_Y_OFF, "default", 2.0, mTEXT_COLOR, mTEXT_ALPHA, 1, "CENTER", "TOP_RIGHT");
    self.mTitle AnimateMenuText(animStyle);
    if( !isDefined( self.has_custom_pos ) && (self.ice_title_shaders_enabled == true || get_dvar_val("ice_title_shaders_enabled", "int") == 1 ) ) {
        thread CreateShader();
    }
    
    #region frame
    self.mframe = [];
    
    top = self Icon("white", -2, 0, 2, 2, inversecolor(mSLIDE_COLOR), mSLIDE_ALPHA, 1, "TOP_RIGHT", "TOP_RIGHT");
    top hud::SetParent(self.mbg);
    top ScaleOverTime(mSCROLL_DELAY, 196, 2);
    top FadeOverTime(mSCROLL_DELAY);
    top.color = mSLIDE_COLOR;
    self.mframe["top"] = top;
    
    bottom = self Icon("white", 2, 0, 2, 2, inversecolor(mSLIDE_COLOR), mSLIDE_ALPHA, 1, "BOTTOM_LEFT", "BOTTOM_LEFT");
    bottom hud::SetParent(self.mbg);
    bottom ScaleOverTime(mSCROLL_DELAY, 196, 2);
    bottom FadeOverTime(mSCROLL_DELAY);
    bottom.color = mSLIDE_COLOR;
    self.mframe["bottom"] = bottom;
    
    left = self Icon("white", 0, 0, 2, 2, inversecolor(mSLIDE_COLOR), mSLIDE_ALPHA, 1, "TOP_LEFT", "TOP_LEFT");
    left hud::SetParent(self.mbg);
    left ScaleOverTime(mSCROLL_DELAY, 2, 300);
    left FadeOverTime(mSCROLL_DELAY);
    left.color = mSLIDE_COLOR;
    self.mframe["left"] = left;
    
    right = self Icon("white", 0, 0, 2, 2, inversecolor(mSLIDE_COLOR), mSLIDE_ALPHA, 1, "BOTTOM_RIGHT", "BOTTOM_RIGHT");
    right hud::SetParent(self.mbg);
    right ScaleOverTime(mSCROLL_DELAY, 2, 300);
    right FadeOverTime(mSCROLL_DELAY);
    right.color = mSLIDE_COLOR;
    self.mframe["right"] = right;
    
    #endregion
    
    self.mText = [];
    cursor     = self GetCursor();
    
    for(i = 0; i < GetMaxTextIndex(); i++) //i = i + 1
    {
        offset = int(max(0, (cursor - mTEXT_MAXOPTIONS) + 1));
        self.mText[i] = self Text(GetOption(offset + i).o, -110 + mHUD_X_OFF, 60 + (i * 21) + mHUD_Y_OFF, "default", 1.5, mTEXT_COLOR, mTEXT_ALPHA, 2, "CENTER", "TOP_RIGHT");
        self.mText[i] AnimateMenuText(animStyle);
    }

    cursOpt       = self.mText[int(min(cursor, mTEXT_MAXOPTIONS - 1))];
    slider        = self Icon(mSLIDE_SHADER, cursOpt.xoffset, cursOpt.yoffset + 1, 0, 16, inversecolor(mSLIDE_COLOR), 0, 1, "CENTER", "TOP_RIGHT");
    slider.parent = cursOpt;
    self.mSlider  = slider;
    
    if(self GetMaxCursor() > -1)
    {
        slider.alpha = .8;
        slider Fadeovertime(mSCROLL_DELAY);
        slider ScaleOverTime(mSCROLL_DELAY, 196, 16);
        slider.color = mSLIDE_COLOR;
    } 
}

EraseMenu(player = self) {
    if(isDefined(player.mbg)) player.mbg destroy();
    if(isDefined(player.mTitle)) player.mTitle destroy();
    if(isDefined(player.mSlider)) player.mSlider destroy();
    if(IsDefined(player.mTip)) player.mTip destroy();
    if(IsDefined(player.mframe)) {
        foreach(elem in player.mframe) {
            elem destroy();
        }   
    }
    if(isdefined(player.mText)) {
        foreach(text in player.mText) {
            text destroy();
        }
    }    
}      
        
CloseMenu()
{
    thread ice_kill_titleshader();
    if( isDefined( self.ice_tooltip_text ) ) {
        self.ice_tooltip_text Destroy();
        self.ice_tooltip_text = undefined;
    }
    if(!isDefined(self.do_minimize_menu)) {
        self.mbg destroy();
        self.mTitle destroy();
        self.mSlider destroy();
        
        foreach(elem in self.mframe)
            elem destroy();
        
        if(isdefined(self.mText))
            foreach(text in self.mText)
                text destroy();
        if(!IsDefined(self.has_instructions_ui)) 
            foreach(i in self.has_instructions_ui)
                i destroy();
    } else {
        self.mTitle destroy();
        self.mSlider destroy();
        if(isdefined(self.mText))
            foreach(text in self.mText)
                text destroy();
        if(!IsDefined(self.has_instructions_ui)) 
            foreach(i in self.has_instructions_ui)
                i destroy();
         if(IsDefined(self.mframe)){
             self.mTip = self Text("^5Press ^2[{+speed_throw}]^5 AND ^2[{+melee}]^5 to ^2OPEN\n^5Hold ^2[{+speed_throw}] ^5+ ^2[{+breath_sprint}] ^5to Open/Close Quick Menu", -15, 6, "default", 1, mTEXT_COLOR, 0, 1, "TOP_RIGHT", "TOP_RIGHT");
             self.mTip hud::SetParent(self.mbg);
            //Text(string,x,y,font,fontScale,color,alpha,sort,align,relative,isLevel)
            //ScaleOverTime(<time>,<width>,<height>)
            //SetScreenPoint(point,relativePoint,xOffset,yOffset,moveTime)
         }
         self.mframe["right"]       ScaleOverTime(0.1, 2, 35);
         self.mframe["left"]        ScaleOverTime(0.1, 2, 36);
         self.mframe["top"]         ScaleOverTime(0.1, 190, 2);
         self.mframe["bottom"]      ScaleOverTime(0.1, 190, 2);
         self.mframe["right"]       SetScreenPoint("TOP_RIGHT", "TOP_RIGHT", 0, 0, 0.2);
         self.mframe["left"]        SetScreenPoint("TOP_RIGHT", "TOP_RIGHT", -190, 0, 0.2);
         self.mframe["bottom"]      SetScreenPoint("TOP_RIGHT", "TOP_RIGHT", -1, 35, 0.2);
         
         
         self.mbg.alpha = .5;
         self.mbg                   Fadeovertime(mSCROLL_DELAY);
         self.mbg                   ScaleOverTime(0.3, 190, 34);
         self.mbg                   SetScreenPoint("TOP_RIGHT", "TOP_RIGHT", -40, 180, 0.5);
         wait 0.5;
         self.mTip.alpha = 1;
         self.mTip                  Fadeovertime(mSCROLL_DELAY);
    }
}
 
Toggle_Minimization() {
    if(self.do_minimize_menu == true) {
        self.do_minimize_menu = undefined;
        ice_CrossGameCache("Menu Minimize", "ice_menu_minimize_anim_on_by_default", 3);
        ice_CrossGameCache("Menu Minimize", "ice_menu_minimize_anim", 0);
        S("Menu will now Close Completely");
    } else {
        self.do_minimize_menu = true;
        ice_CrossGameCache("Menu Minimize", "ice_menu_minimize_anim_on_by_default", 3);
        ice_CrossGameCache("Menu Minimize", "ice_menu_minimize_anim", 1);
        S("Menu will now Minimizes");
    }
}

AnimateMenuText(animstyle = mANIM_NONE)
{
    if(animstyle == mANIM_NONE)
        return;
        
    aScale = .25;
    fScale = 1.5;
    
    if(animstyle == mANIM_ZOOMIN)
        fScale = 1 / fScale;
        
    baseAlpha     = self.alpha;
    baseFontScale = self.baseFontScale;
    
    self.alpha     = baseAlpha * aScale;
    self.FontScale = baseFontScale * fScale;
    
    self FadeOverTime(mSCROLL_DELAY);
    self ChangeFontScaleOverTime(mSCROLL_DELAY);
    
    self.FontScale = baseFontScale;
    self.alpha     = baseAlpha;
}

AddMenu(parent = "main", newID = "", newName = newID)
{
    if(isdefined(self.menus[newID]))
        return self.menus[newID]; //dont add the same menu twice
    
    menu = spawnstruct();
    
    menu.options = [];
    menu.m       = parent;
    menu.o       = newName;
    menu.i       = newID;
    
    self.menus[newID] = menu;
    
    
    return menu;
}

AddOption(tooltip, menu = "main", o = "Undefined Option", f, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9)
{
    rMenu = self.menus[menu];
    if(!isdefined(rMenu))
        return; //cant add to an undefined menu 
    
    option = self GetOptionByName(menu, o);
    if(!isdefined(option))
        option = spawnstruct();
    
    option.o = o;
    option.f = f;
    option.a = [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9];

    if( !isDefined( tooltip ) ) { tooltip = "Option Description"; }
    option.t = tooltip;
    
    
    if(!isdefined(self GetOptionByName(menu, o)))
        rMenu.options[rMenu.options.size] = option;
    
    return option;
}

ClearOption(menu, index, onlyMatch = false)
{
    rMenu = self.menus[menu];
    
    if(!isdefined(rMenu))
        return;
    
    for(i = rMenu.options.size - 1; i >= index; i--)
        if(!onlyMatch || i == index)
            ArrayRemoveIndex(rMenu.options, i);
}
    
ClearOptionByName(menu, o)
{
    rMenu = self.menus[menu];
    
    if(!isdefined(rMenu))
        return;
    
    foreach(i, v in rMenu.options)
        if(v.o == o)
        {
            opt = i;
            break;
        }
        
    if(!isdefined(opt))
        return;
    
    ClearOption(menu, opt, true);
}

GetOptionByName(menu, o)
{
    rMenu = self.menus[menu];
    
    if(!isdefined(rMenu))
        return undefined;
    
    foreach(opt in rMenu.options)
        if(opt.o == o)
            return opt;
}

AddSubmenu(parent, newID, newName, player, access = 0)
{
    if(self.ice_access < access) return;
    menu          = AddMenu(parent, newID, newName);
    menu.player   = player;
    option        = AddOption("submenu", menu.m, menu.o, ::ExecMenu, menu.i);
    option.player = player;
    
    return option;
}

ExecMenu(menu)
{
    animMode = mANIM_ZOOMIN;
    
    if(!isdefined(menu))
    {
        menu     = self GetMenu().m;
        animMode = mANIM_ZOOMOUT;
    }
    
    if(!isdefined(menu) || menu == "none")
    {
        self SetMenuOpen(false);
        return;
    }
    
    self.submenu = menu;
    DrawMenu(animMode);
}

GetMenu(menu = self.submenu)
{
    if(!isdefined(self.menus[menu]))
        AddMenu("main", menu);
    
    return self.menus[menu];
}

GetOption(option = 0, menu = self.submenu)
{
    menu   = GetMenu(menu);
    option = menu.options[option];
    
    if(!isdefined(option))
    {
        option   = SpawnStruct();
        option.o = "Invalid Option";
        option.a = [];
        option.m = menu.i;
    }
    
    return option;
}

inversecolor(color)
{
    return mINVERSE_COLOR;
}