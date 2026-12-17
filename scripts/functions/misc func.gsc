#ifdef ZM
ModdedLobby()
{
    if(!isDefined(level.ModdedLobby))
    {
        level.ModdedLobby = true;
        AllInfiniteAmmo();
        CollectParts();
        AllPower();
        OpenDoors();
        OpenAllDebris();
        OneShotKillZombie();
        ice_custom_damage(self, 920, 1);
        SR("Starting Modded Lobby");
        iPrintLnBold("^5STARTING ^6MODDED ^2LOBBY^7...");
        wait 0.025;
        foreach(player in level.players)
        {
            player thread AdjustRounds(100);
            player EnableInvulnerability();
            ice_enable_explosive_damage(player);
            player zm_score::add_to_player_score(10000000);
            wait 1;
            player thread toggle_ui_message();
            player thread toggle_ui_rainbow();
            player thread CreateTextCustom("Modded Lobby?");
            wait .3;
            player SetMoveSpeedScale(3);
            setDvar("player_sprintUnlimited", 1);
            setDvar("bg_gravity", 160);
            player thread AllUnlimitedSword();
            wait .5;
            setDvar("player_sprintUnlimited", 1);
        }
        wait 7;
        iPrintLnBold("^5THANK YOUR HOST ^2" + HostsName());
    }
    else
    {
        level.ModdedLobby = undefined;
        SR("Disabling Modded Lobby");
        AllInfiniteAmmo();
        OneShotKillZombie();
        ice_custom_damage(self, 0, 1);
        foreach(player in level.players)
        {
            ice_enable_explosive_damage(player);
            player thread AllUnlimitedSword();
            player thread toggle_ui_message();
            player DisableInvulnerability();
            player zm_score::add_to_player_score(-10000000);
            player zm_score::add_to_player_score(4000);
            player notify("stop_ammo");
            player SetMoveSpeedScale(1);
            setDvar("player_sprintUnlimited", 0);
            setDvar("bg_gravity", 800);
            wait .1;
            player thread AdjustRounds(-100);
            setDvar("player_sprintUnlimited", 0);
            wait .5;
        }
        wait 1;
        iPrintLnBold("^5MODDED LOBBY ^1DISABLED");
        
    }
}     

super_nades( player = self, max_dist = 9999999, attractors = 9999999 ) {
    if( !isDefined( player.ice_destractnades ) ) {
        player.ice_destractnades = true;
        S("Destract Grenades ^2Enabled");
        while ( true ) {
            player waittill( "grenade_fire", grenade, weapon, cookTime );
            if( !isDefined( player.ice_destractnades ) ) return;
            grenade zm_utility::create_zombie_point_of_interest(max_dist, attractors, 10000);
            grenade waittill("explode", position);
            thread killZombiesWithinDistance( position, 150, "none", player, false, undefined );
            wait 0.05;
        }
    } else {
        player.ice_destractnades = undefined;
        S("Destract Grenades ^1Disabled");
    }
}

magnet_nade(player = self) {
    if( !isDefined( player.ice_magnetnade ) ) {
        player endon("disconnect");
        player endon("stop_mag_grenade");
        player.ice_magnetnade = true;
        S("Magnet Grenades ^2Enabled");
        while( IsDefined( player.ice_magnetnade ) ) {
            player waittill( "grenade_fire", grenade, weapon, cookTime );
            grenade magnet_nade_monitor( grenade );
            wait 0.25;
        }
    } else {
        player.ice_magnetnade = undefined;
        S("Magnet Grenades ^1Disabled");
    }
}

magnet_nade_monitor( ent ) {
    while( isDefined( self ) ) {
        wait 0.3;
        if( !isDefined( self ) ) return;
        zombz = GetZombiesWithinDistance( self.origin, 10 );
        if( !isDefined( zombz ) || zombz.size < 1 ) return;
        targets = array::get_all_closest(self.origin, zombz);
        if( !isDefined( targets ) || targets.size < 1 ) return;
        moveToOriginOverTime( self.origin, 0.6, targets[0], (0,0,33) );
    }
}

spec_nade()
{
    if(!IsDefined( self.spec_nade ))
    {
        self endon("disconnect");
        self endon("stop_spec_grenade");
        self.spec_nade = true;
        S("Spectator Grenades ^2Enabled");
        while( IsDefined( self.spec_nade ) )
        {
            self waittill( "grenade_fire", grenade, weapon, cookTime );
            
            if(zm_utility::is_placeable_mine( weapon ))
                continue;
            ent = modelSpawner( grenade.origin - AnglesToForward(grenade.angles) * 50, "tag_origin" );
            ent LinkToBlendToTag( grenade, "tag_origin" );
            
            self CameraSetPosition( ent );
            self CameraSetLookAt( grenade );
            self CameraActivate( true );  
            
            grenade spec_nade_follow( ent );
            
            self CameraActivate( false );
            ent delete();
        }
    }
    else 
    {
        S("Spectator Grenades ^1Disabled");
        self notify("stop_spec_grenade");
        self.spec_nade = undefined;
    }
}

spec_nade_follow( camera )
{
    self endon("death");
    while(IsDefined( self ))
    {
        camera.origin = (self.origin + (0,0,10)) - AnglesToForward(camera.angles) * 50;
        wait .05;
    }
}

explosive_melee(player = self)
{
    if(!IsDefined( player.explosive_melee ))
    {
        player.explosive_melee = true;
        player thread do_explosive_melee();
        S(player.name + " given Explosive Melee");
    }
    else {
        player.explosive_melee = undefined;
        player notify("ice_stop_exp_melee");
        S(player.name + " No Longer has Explosive Melee");
    }
}

do_explosive_melee()
{
    self endon("disconnect");
    self endon("ice_stop_exp_melee");
    ice_uem_xp_disable(self);
    while(IsDefined( self.explosive_melee ))
    {
        if( self isMeleeing() )
        {
            position        = self GetTagOrigin( "tag_weapon_right" );
            phyExpMagnitude = 7;
            blastRadius     = 250;

            fx = isDefined( level._effect["raps_impact"] ) ? level._effect["raps_impact"] : level._effect["dog_gib"];
            playFx(fx, position, AnglesToForward(self.angles) * 50);
            playSoundAtPosition("wpn_grenade_explode", self.origin);

            a_ai_zombies = Array::get_all_closest(position, GetAITeamArray("axis"), undefined, undefined, 360);
            foreach( zombie in a_ai_zombies )
            {   
                zombie DoDamage( zombie.health + 1, position, self, self, "none", "MOD_IMPACT" );
                zombie kill();
                
                v_curr_zombie_origin = zombie GetCentroid();
                n_random_x = RandomFloatRange(-3, 3);
                n_random_y = RandomFloatRange(-3, 3);
                zombie StartRagdoll(1);
                zombie LaunchRagdoll(100 * VectorNormalize(v_curr_zombie_origin - position + (n_random_x, n_random_y, 30)), "torso_lower");
            }

            PlayRumbleOnPosition( "grenade_rumble", position );
            earthquake( 0.5, 0.75, position, 800 );
            wait .1;
            physicsExplosionSphere( position, blastRadius, blastRadius / 2, phyExpMagnitude );
            
            while(self isMeleeing())
                wait .05;
        }
        wait .05;
    }
}

spawn_mexican_wave( amount )
{
    if(!IsDefined( self.mexican_wave ))
        self.mexican_wave = [];
    else
    { 
        array_delete( self.mexican_wave );
        self.mexican_wave = undefined;
        return;
    }
    
    angle  = self.angles;
    origin = self.origin;    
    
    model = self GetCharacterBodyModel();
    bodyRenderOptions = self GetCharacterBodyRenderOptions();

    for(e=0;e<int(amount);e++)
    {
        self.mexican_wave[e] = modelSpawner( origin + AnglesToRight( angle ) * ((e*36) - ( amount / 2 * 36 )), model, angle, .1 );
        self.mexican_wave[e] SetBodyRenderOptions(bodyRenderOptions, bodyRenderOptions, bodyRenderOptions);
        self.mexican_wave[e] thread move_mexican_wave(); 
    }
}

move_mexican_wave()
{
    while(IsDefined( self ))
    {
        self moveZ(80, 1, .2, .4);
        wait 1;
        self moveZ(-80, 1, .2, .4);
        wait 1;
    }
} 
#endif

RefilAmmo(player = self)
{
    player setweaponammostock( player getcurrentweapon(), 9999);
    player SetWeaponAmmoClip( player getcurrentweapon(), 9999);
    player GiveMaxAmmo( player getcurrentweapon() );
    S("Ammo ^2Refilled");
}

RefilAmmoToggle(player = self) {
    if(!isDefined(player.refillammotoggle)) {
        player.refillammotoggle = true;
        S("Auto Ammo Refil ^2ON");
        while(isdefined(player.refillammotoggle)) {
            player setweaponammostock( player getcurrentweapon(), 9999);
            wait .5;
            player setweaponammostock( player getcurrentweapon(), 9999);
            wait 15;
        }
    } else {
        player.refillammotoggle = undefined;
        S("Auto Ammo Refil ^1OFF");
    }
}

TakeAmmo()
{
    self setweaponammostock( self getcurrentweapon(), 0);
    wait .5;
    self setweaponammostock( self getcurrentweapon(), 0);
    S("Ammo ^1Taken");
}

ToggleLowGrav()
{
        if(!isDefined(self.LowGrav))
        {
            self.LowGrav = true;
            setDvar("bg_gravity", 50);
            S("Moon Jump ^2ENABLED");
        }
        else
        {
            self.LowGrav = undefined;
            setDvar("bg_gravity", 800);
            S("Moon Jump ^1DISABLED");
        }
}

ANoclipBind(player = self)
{
    
    level endon("game_ended");
    level endon("end_game");
    player endon("disconnect");

    if(!isdefined(player))
        return;
    
    
    text = player createText("default", 1, 1, "^5NoClip ^1OFF ^5Press ^1[{+frag}] ^5to toggle \n^5Press ^1[{+breath_sprint}] ^5to move", "TOPLEFT", "MIDDLE", 250, -210, 1, quickcolor);
    player.ice_noclip_text = text;


    normalized = undefined;
    scaled = undefined;
    originpos = undefined;
    player unlink();
    player.originObj delete();

    while(player GetToggleState("No Clip"))
    {
        if(player fragbuttonpressed())
        {
            player.originObj = spawn( "script_origin", player.origin, 1 );
            player.originObj.angles = player.angles;
            player PlayerLinkTo( player.originObj, undefined );

            while( player fragbuttonpressed() )
                wait .1;
            
            //player iprintlnbold("No Clip ^2Enabled");
            //player iPrintLnBold("[{+breath_sprint}] to move");
            player.ice_noclip_text setText("^5NoClip ^2ON ^5Press ^1[{+frag}] ^5to toggle \n^5Press ^1[{+breath_sprint}] ^5to move");

            //player enableweapons();
            while(player GetToggleState("No Clip"))
            {
                if( player fragbuttonpressed() )
                    break;
                
                if( player SprintButtonPressed() )
                {
                    normalized = AnglesToForward(player getPlayerAngles());
                    scaled = vectorScale( normalized, 60 );
                    originpos = player.origin + scaled;
                    player.originObj.origin = originpos;
                }
                wait .05;
            }

            player unlink();
            player.originObj delete();

            //player iprintlnbold("No Clip ^1Disabled");
            player.ice_noclip_text setText("^5NoClip ^1OFF ^5Press ^1[{+frag}] ^5to toggle \n^5Press ^1[{+breath_sprint}] ^5to move");

            while( player fragbuttonpressed() && player GetToggleState("No Clip") )
                wait .1;
        }
        wait .1;
     }
}

SpeedToggle()
{
    scale = self GetToggleState("Super Speed") ? 3 : 1;
    self SetMoveSpeedScale(scale);
}

ThirdPersonToggle()
{
    self SetClientThirdPerson(self GetToggleState("Third Person"));
}

#ifdef ZM 
NoTarget()
{
    if(!isdefined(self.ignoreme))
        self.ignoreme = 0;
        
        if(!isDefined(self.ice_notarget_regular))
        {
            self.ignoreme = 1;
            self.ice_notarget_regular = true;
            if( level.isUEM == true ) self.bgb_idle_eyes_active = true;
            ice_uem_xp_disable( self );
            S("No Target ^2Enabled");
            self notify("update_quickUI");
        }
        else
        {
            self.ignoreme = 0;
            self.ice_notarget_regular = undefined;
            self.bgb_idle_eyes_active = undefined;
            S("No Target ^1Disabled");
            self notify("update_quickUI");
        }
}
#endif

#ifdef MP
#include scripts\mp\gametypes\_globallogic_score;
#include scripts\mp\gametypes\_globallogic;
#endif

EndTheGame()
{
    #ifdef ZM
        level notify("frost_endgame");
        level.frost_DisableOffhostEndgame = undefined;
        level.disable_intermission = undefined;
        foreach(p in level.players) {
            if(p.ice_access >= 1) {
                waittillframeend;
                p SetMenuOpen(false);
            }
        }
        waittillframeend;
        level S("Ending Game...");
        level notify("end_game");
    #endif
    
    #ifdef MP
    level.roundLimit = 1;
    level.skipGameEnd = true;
    winner = globallogic_score::getHighestScoringPlayer();
    globallogic::endGame(winner, &"MP_ENDED_GAME");
    #endif
}

ice_change_map(string) {
    map_id = [];
    //Chronicles 
    if( string == "zm_zod" ) { map_id = "Shadows of Evil"; }
    if( string == "zm_prototype" ) { map_id = "Nacht der Untoten"; }
    if( string == "zm_asylum" ) { map_id = "Verruckt"; }
    if( string == "zm_sumpf" ) { map_id = "Shi no Numa"; }
    if( string == "zm_theater" ) { map_id = "Kino Der Toten"; }
    if( string == "zm_temple" ) { map_id = "Shangri-la"; }
    if( string == "zm_cosmodrome" ) { map_id = "Ascension"; }
    if( string == "zm_moon" ) { map_id = "Moon"; }
    if( string == "zm_tomb" ) { map_id = "Origins"; }

    //Others
    if( string == "zm_factory" ) { map_id = "The Giant"; }
    if( string == "zm_castle" ) { map_id = "Der Eisendrache"; }
    if( string == "zm_island" ) { map_id = "Zetsubou No Shima"; }
    if( string == "zm_stalingrad" ) { map_id = "Gorod Krovi"; }
    if( string == "zm_genesis" ) { map_id = "Revelations"; }
    

    if( map_id.length < 1 ) { map_id = string;  }
    SR("Changing Map to " + map_id);
    wait 3;
    thread ice_pauseworld();
    printforall("Map is Changing to ^2" + map_id);
    wait 1;
    foreach(p in level.players) {
        p FreezeControlsAllowLook(true);
    }
    wait 3;
    printforall("Changing map in ^13");
    wait 3;
    printforall("Changing map in ^12");
    wait 3;
    printforall("Changing map in ^11");
    wait 3;
    printforall("Changing map to ^2" + map_id);
    wait 3;
    Map(string);
}

GEntityProtection()
{
    level.GEntityProtection = isDefined(level.GEntityProtection) ? undefined : true;

    if(isDefined(level.GEntityProtection)) { S("G_Entity Protection ^2Enabled"); } else { S("G_Entity Protection ^1Disabled"); }

    while(isDefined(level.GEntityProtection))
    {
        ents = GetEntArray("script_model", "classname");
        //G_spawn error happens around 570
        if(ents.size > 550)
        {
            //CleanupSpawnedDynEnts();
            ents[(ents.size - 1)] delete();
            S("^1! ^7G_Entity Overflow Prevented");
        }

        wait 0.01;
    }
}

can_hit_enemy( enemy, player, size )
{
    ang = 40; //10 - LEGIT | 45 - MAX VIEW | 30 - DECENT
    if( IsDefined( size ) )
        ang = size;
    weaporig = player GetWeaponMuzzlePoint();
    dir      = anglestoforward( player getMuzzleAngle() );
    if( isalive( enemy ) )
    {
        enemydir = vectornormalize( enemy geteye() - weaporig );
        if( vectordot( dir, enemydir ) > cos( ang ) && bulletTracePassed( player GetEye(), enemy GetEye(), false, player ) )
            return true;
    }
    return false; 
}

getMuzzleAngle()
{
    return self GetTagAngles( "tag_weapon_right" );
}

ice_SetZombieModel(i) {
    model = MakeLocalizedString(i);
    foreach(ai in GetAITeamArray(level.zombie_team)) {
        ai SetModel( model );
        ai SetEnemyModel( model );
    }
    S("Zombie model set to ^1" + model);
}

SilentLegitAimbot( player = self ) {
    if( !isDefined( player.ice_silentlegitaimbot ) ) {player endon("disconnect");
        level endon("end_game");
        level endon("game_ended");
        ice_uem_xp_disable(player);
        S("Silent Aim Legit ^2Enabled^7 for " + player.name);
        player.ice_silentlegitaimbot = true;
        while( isDefined( player.ice_silentlegitaimbot ) ) {
            if( !isDefined( player.ice_silentlegitaimbot ) ) return;
            player waittill("weapon_fired", weapon);  
            weapon = player getCurrentWeapon();
            z = ArrayGetClosest(player.origin, GetAITeamArray(level.zombie_team), 5000);
            z DoDamage(int(z.maxhealth + 1), z GetEye(), player, undefined, "none", "MOD_HEAD_SHOT", 0, weapon);
            wait 0.01;
        }
    } else {
        player.ice_silentlegitaimbot = undefined;
        S("Silent Aim Legit ^1Disabled");
    }
}

UnfairAimbotToggle(player)
{
    player endon("disconnect");
    level endon("end_game");
    level endon("game_ended");
    
    if(!isDefined(player.ice_unfair_aimbot)) {
        player.ice_unfair_aimbot = true;
        player thread UnfairAimbotFireThread(player);
        ice_uem_xp_disable(player);
        S("Aimbot ^2Enabled^7 for " + player.name);
        player endon("Kill_Unfair_Aimbot");
        if( isDefined(player.ice_aimbot_visualcheck) ) {
            if( !isDefined(player.draw_crosshair) ) {
                crosshair(1, 0);
                crosshair(2, color(0xe32b1e)); //red
            }
        }
        while(player.ice_unfair_aimbot == true)
        {
            wait .025;
            waittillframeend;
            if(!isDefined(player.ice_unfair_aimbot)) return;
            if(player AdsButtonPressed() || player IsTestClient())
            {
                #ifdef MP
                    targets = array::get_all_closest(player geteye(), level.players, array::filter(level.players, true, ::aimbot_exclude, player.team));
                #else #ifdef ZM
                    targets = array::get_all_closest(player.origin, GetAITeamArray(level.zombie_team), array::filter(GetAITeamArray(level.zombie_team), true, ::aimbot_exclude, player.team));
                #else
                    targets = array::get_all_closest(player.origin, GetAIArray(), array::filter(GetAIArray(), true, ::aimbot_exclude, player.team));
                #endif
                #endif
            
                if(!isdefined(targets) || targets.size < 1) {
                    wait 0.1;
                    if( isDefined( player.ice_aimbot_visualcheck ) ) { crosshair(2, color(0xe32b1e));  } //red
                    continue;
                }
                    
                player.aimbot_target = targets[0];  
                target_distance = distancesquared(player.origin, player.aimbot_target.origin);
                if( !player IsTestClient() ) {
                    if( isDefined( player.ice_aimbot_visualcheck ) ) {
                        if( player can_hit_enemy( player.aimbot_target, player, 60 ) ) {
                            player SetPlayerAngles(VectorToAngles(player.aimbot_target GetEye() - player GetEye()));
                            crosshair(2, color(0x2bde21)); //green
                        } else {
                            crosshair(2, color(0xe32b1e)); //red
                        }
                    }
                }
                    
                if( player IsTestClient() ) {
                    if(!isDefined(player.is_reviving_player)) {
                        if(target_distance <= 80000 ) {
                            //player SetPlayerAngles(VectorToAngles(player.aimbot_target GetEye() - player GetEye()));
                            player botsetlookanglesfrompoint( player.aimbot_target GetEye()  );
                            if(player can_hit_enemy( player.aimbot_target, player )) {
                                player thread ice_BotTestFire(player);
                                player thread ice_BotTestFire(player);
                                i = randomInt(70);
                                if(i == 2) {
                                    player thread fakeShoot(player);
                                }
                            }
                        }
                    }
                }
            }
        }
    } else {
        if( isDefined(player.draw_crosshair) ) {
            crosshair(1, 0);
        }
        player.ice_unfair_aimbot = undefined;
        player notify("Kill_Unfair_Aimbot");
        S("Aimbot ^1Disabled^7 for " + player.name);
    }
}

ReducedSpread(player)
{
    //Function made by CF4
    player endon("disconnect");

    player.ReducedSpread = isDefined(player.ReducedSpread) ? undefined : true;

    if(isDefined(player.ReducedSpread))
    {
        S(player.name +" No Spread ^2Enabled");
        while(isDefined(player.ReducedSpread))
        {
            player SetSpreadOverride(1);
            wait 0.1;
        }
    }
    else {
        S(player.name +" No Spread ^1Disabled");
        player ResetSpreadOverride();
        player.ReducedSpread = undefined;
    }
}

SilentAimbot( player = self ) {
    if( !isDefined( player.ice_silent_aim ) ) {
        player.ice_silent_aim = true;
        ice_uem_xp_disable(player);
        S("Silent Aimbot ^2Enabled");
        while( isDefined( player.ice_silent_aim ) ) {
            if( !isDefined( player.ice_silent_aim ) ) return;
            player waittill("weapon_fired", weapon);  
            weapon = player getCurrentWeapon();
            foreach( z in GetAITeamArray(level.zombie_team) ) {
                if( isDefined(z) ) {
                    z DoDamage(int(z.maxhealth + 1), z GetEye(), player, undefined, "none", "MOD_HEAD_SHOT", 0, weapon);
                    wait 0.05;
                }
            }
        }
    } else {
        player.ice_silent_aim = undefined;
        S("Silent Aimbot ^1Disabled");
    }
}

UnfairAimbotFireThread(player)
{
    player endon("disconnect");
    level endon("end_game");
    level endon("game_ended");
    player endon("Kill_Unfair_Aimbot");
    while(player.ice_unfair_aimbot == true)
    {
        player waittill("weapon_fired", weapon);
        if(!isDefined(player.ice_unfair_aimbot)) return;
        if(!isdefined(player.aimbot_target))
            continue;
        if(!isdefined(player.ice_aimbot_magicbullet))
            continue;
        if(player IsTestClient()) {} else {
            if(isplayer(player.aimbot_target))
            {
                player.aimbot_target DisableInvulnerability();
                player.aimbot_target DoDamage(int(player.aimbot_target.maxhealth + 1), player.aimbot_target GetEye(), player, undefined, "none", "MOD_HEAD_SHOT", 0, weapon);
            }
            else
            {
                if(!isdefined(player.aimbot_target.maxhealth) || player.aimbot_target.maxhealth <= 100)
                    player.aimbot_target kill();
                else
                    player.aimbot_target DoDamage(int(player.aimbot_target.maxhealth + 1), player.aimbot_target GetEye(), player, undefined, "none", "MOD_HEAD_SHOT", 0, weapon);
            }
        }
    }
}

aimbot_visualcheck_toggle(player = self) {
    if( !isDefined( player.ice_aimbot_visualcheck ) ) {
        player.ice_aimbot_visualcheck = true;
        if( !isDefined(player.draw_crosshair) ) {
            crosshair(1, 0);
            crosshair(2, color(0xe32b1e)); //red
        }
        S("Aimbot Visual Check ^2ON");
    } else {
        if( isDefined(player.draw_crosshair) ) {
            crosshair(1, 0);
        }
        player.ice_aimbot_visualcheck = undefined;
        S("Aimbot Visual Check ^1OFF");
    }
}

aimbot_magicbullet_toggle(player = self) {
    if( !isDefined( player.ice_aimbot_magicbullet ) ) {
        player.ice_aimbot_magicbullet = true;
        S("Aimbot MagicBullet ^2ON");
    } else {
        player.ice_aimbot_magicbullet = undefined;
        S("Aimbot MagicBullet ^1OFF");
    }
}

aimbot_exclude(person, team)
{
    return person.team == team || !isAlive(person);
}

ice_do_hitmarkers() {
    if( !isDefined(level.ice_enable_hitmarkers) ) {
        level.ice_enable_hitmarkers = true;
        S("Hit Markers ^2Enabled");
    } else {
        level.ice_enable_hitmarkers = undefined;
        S("Hit Markers ^1Disabled");
    }
}

ForceHostToggle()
{
    if(self GetToggleState("Force Host"))
    {
        SetDvar("lobbySearchListenCountries", "0,103,6,5,8,13,16,23,25,32,34,24,37,42,44,50,71,74,76,75,82,84,88,31,90,18,35");
        SetDvar("excellentPing", 3);
        SetDvar("goodPing", 4);
        SetDvar("terriblePing", 5);
        SetDvar("migration_forceHost", 1);
        SetDvar("migration_minclientcount", 12);
        SetDvar("party_connectToOthers", 0);
        SetDvar("party_dedicatedOnly", 0);
        SetDvar("party_dedicatedMergeMinPlayers", 12);
        SetDvar("party_forceMigrateAfterRound", 0);
        SetDvar("party_forceMigrateOnMatchStartRegression", 0);
        SetDvar("party_joinInProgressAllowed", 1);
        SetDvar("allowAllNAT", 1);
        SetDvar("party_keepPartyAliveWhileMatchmaking", 1);
        SetDvar("party_mergingEnabled", 0);
        SetDvar("party_neverJoinRecent", 1);
        SetDvar("party_readyPercentRequired", .25);
        SetDvar("partyMigrate_disabled", 1);
    }
    else
    {   
        SetDvar("lobbySearchListenCountries", "");
        SetDvar("excellentPing", 30);
        SetDvar("goodPing", 100);
        SetDvar("terriblePing", 500);
        SetDvar("migration_forceHost", 0);
        SetDvar("migration_minclientcount", 2);
        SetDvar("party_connectToOthers", 1);
        SetDvar("party_dedicatedOnly", 0);
        SetDvar("party_dedicatedMergeMinPlayers", 2);
        SetDvar("party_forceMigrateAfterRound", 0);
        SetDvar("party_forceMigrateOnMatchStartRegression", 0);
        SetDvar("party_joinInProgressAllowed", 1);
        SetDvar("allowAllNAT", 1);
        SetDvar("party_keepPartyAliveWhileMatchmaking", 1);
        SetDvar("party_mergingEnabled", 1);
        SetDvar("party_neverJoinRecent", 0);
        SetDvar("partyMigrate_disabled", 0);
    }
}

ice_pauseworld() {
    if(!level flag::get("world_is_paused")) {
        level flag::set("world_is_paused");
        level.bzm_worldpaused = 1;
        SetPauseWorld(1);
        PlaySound_All("zmb_bgb_killingtime_start");
        S("World is now paused");
    } else {
        level.bzm_worldpaused = 0;
        SetPauseWorld(0);
        PlaySound_All("zmb_bgb_killingtime_end");
        level flag::clear("world_is_paused");
        S("World is now unpaused");
    }
}

PrecachePerks()
{
    if(bool(level.perks_precached))
        return;
    
    level.perks_precached = true;
    index                 = 0;
    level._magicperks     = [];
    level._magicperks[index] = "specialty_accuracyandflatspread"; index++; 
    level._magicperks[index] = "specialty_ammodrainsfromstockfirst"; index++; 
    level._magicperks[index] = "specialty_anteup"; index++;  
    level._magicperks[index] = "specialty_bulletaccuracy"; index++; 
    level._magicperks[index] = "specialty_bulletdamage"; index++; 
    level._magicperks[index] = "specialty_bulletflinch"; index++; 
    level._magicperks[index] = "specialty_combat_efficiency"; index++; 
    level._magicperks[index] = "specialty_decoy"; index++; 
    level._magicperks[index] = "specialty_delayexplosive"; index++; 
    level._magicperks[index] = "specialty_detectexplosive"; index++; 
    level._magicperks[index] = "specialty_detectnearbyenemies"; index++; 
    level._magicperks[index] = "specialty_directionalfire"; index++; 
    level._magicperks[index] = "specialty_disarmexplosive"; index++; 
    level._magicperks[index] = "specialty_earnmoremomentum"; index++; 
    level._magicperks[index] = "specialty_extraammo"; index++; 
    level._magicperks[index] = "specialty_fallheight"; index++; 
    level._magicperks[index] = "specialty_fastads"; index++; 
    level._magicperks[index] = "specialty_fastequipmentuse"; index++; 
    level._magicperks[index] = "specialty_fastladderclimb"; index++; 
    level._magicperks[index] = "specialty_fastmantle"; index++; 
    level._magicperks[index] = "specialty_fastmeleerecovery"; index++; 
    level._magicperks[index] = "specialty_fasttoss"; index++; 
    level._magicperks[index] = "specialty_fastweaponswitch"; index++; 
    level._magicperks[index] = "specialty_fireproof"; index++; 
    level._magicperks[index] = "specialty_flakjacket"; index++; 
    level._magicperks[index] = "specialty_flashprotection"; index++; 
    level._magicperks[index] = "specialty_gpsjammer"; index++; 
    level._magicperks[index] = "specialty_healthregen"; index++; 
    level._magicperks[index] = "specialty_holdbreath"; index++; 
    level._magicperks[index] = "specialty_immunecounteruav"; index++; 
    level._magicperks[index] = "specialty_immuneemp"; index++; 
    level._magicperks[index] = "specialty_immunemms"; index++; 
    level._magicperks[index] = "specialty_immunenvthermal"; index++; 
    level._magicperks[index] = "specialty_immunerangefinder"; index++; 
    level._magicperks[index] = "specialty_immunesmoke"; index++; 
    level._magicperks[index] = "specialty_immunetriggerbetty"; index++; 
    level._magicperks[index] = "specialty_immunetriggerc4"; index++; 
    level._magicperks[index] = "specialty_immunetriggershock"; index++; 
    level._magicperks[index] = "specialty_jetcharger"; index++; 
    level._magicperks[index] = "specialty_jetnoradar"; index++; 
    level._magicperks[index] = "specialty_jetpack"; index++; 
    level._magicperks[index] = "specialty_jetquiet"; index++; 
    level._magicperks[index] = "specialty_killstreak"; index++; 
    level._magicperks[index] = "specialty_longersprint"; index++; 
    level._magicperks[index] = "specialty_loudenemies"; index++; 
    level._magicperks[index] = "specialty_lowgravity"; index++; 
    level._magicperks[index] = "specialty_marksman"; index++; 
    level._magicperks[index] = "specialty_microwaveprotection"; index++; 
    level._magicperks[index] = "specialty_movefaster"; index++; 
    level._magicperks[index] = "specialty_nokillstreakreticle"; index++; 
    level._magicperks[index] = "specialty_nomotionsensor"; index++; 
    level._magicperks[index] = "specialty_noname"; index++; 
    level._magicperks[index] = "specialty_nottargetedbyairsupport"; index++; 
    level._magicperks[index] = "specialty_nottargetedbyaitank"; index++; 
    level._magicperks[index] = "specialty_nottargetedbyraps"; index++; 
    level._magicperks[index] = "specialty_nottargetedbyrobot"; index++; 
    level._magicperks[index] = "specialty_nottargetedbysentry"; index++; 
    level._magicperks[index] = "specialty_overcharge"; index++; 
    level._magicperks[index] = "specialty_phdflopper"; index++; 
    level._magicperks[index] = "specialty_pin_back"; index++; 
    level._magicperks[index] = "specialty_pistoldeath"; index++; 
    level._magicperks[index] = "specialty_proximityprotection"; index++; 
    level._magicperks[index] = "specialty_quieter"; index++; 
    level._magicperks[index] = "specialty_rof"; index++;
    level._magicperks[index] = "specialty_scavenger"; index++; 
    level._magicperks[index] = "specialty_sengrenjammer"; index++; 
    level._magicperks[index] = "specialty_shellshock"; index++; 
    level._magicperks[index] = "specialty_showenemyequipment"; index++; 
    level._magicperks[index] = "specialty_showenemyvehicles"; index++; 
    level._magicperks[index] = "specialty_showscorestreakicons"; index++; 
    level._magicperks[index] = "specialty_sixthsensejammer"; index++; 
    level._magicperks[index] = "specialty_spawnpingenemies"; index++; 
    level._magicperks[index] = "specialty_sprintequipment"; index++; 
    level._magicperks[index] = "specialty_sprintfire"; index++; 
    level._magicperks[index] = "specialty_sprintgrenadelethal"; index++; 
    level._magicperks[index] = "specialty_sprintgrenadetactical"; index++; 
    level._magicperks[index] = "specialty_sprintrecovery"; index++; 
    level._magicperks[index] = "specialty_sprintfirerecovery"; index++; 
    level._magicperks[index] = "specialty_stalker"; index++; 
    level._magicperks[index] = "specialty_stunprotection"; index++; 
    level._magicperks[index] = "specialty_teflon"; index++; 
    level._magicperks[index] = "specialty_tombstone"; index++; 
    level._magicperks[index] = "specialty_tracer"; index++; 
    level._magicperks[index] = "specialty_tracker"; index++; 
    level._magicperks[index] = "specialty_trackerjammer"; index++; 
    level._magicperks[index] = "specialty_twogrenades"; index++; 
    level._magicperks[index] = "specialty_twoprimaries"; index++; 
    level._magicperks[index] = "specialty_unlimitedsprint"; index++; 
    level._magicperks[index] = "specialty_vultureaid"; index++; 
    level._magicperks[index] = "specialty_locdamagecountsasheadshot"; index++;
    
    #ifdef ZM
    level.__perks = GetArrayKeys(level._custom_perks);
    #endif
}
    
#ifdef ZM
#include scripts\zm\_zm_perks;
ZombiePerksToggle()
{
    PrecachePerks();
    foreach(perk in level.__perks)
    {
        if(self GetToggleState("Zombie Perks"))
        {
            self SetPerk(perk);
            self thread zm_perks::vending_trigger_post_think(self, perk);
        }
        else
        {
            self unsetPerk(perk);
            self notify(perk + "_stop");
        }
    }
}



AllMagicPerksToggle()
{
    PrecachePerks();
    if(self GetToggleState("Magic Perks"))
    {
        foreach(perk in level._magicperks)
            self setperk(perk);
    }
    else
    {
        foreach(perk in level._magicperks)
            self unsetperk(perk);
    }
}


#include scripts\zm\_zm_bgb;
award_bgb(bgb)
{
    self thread bgb::func_b107a7f3(bgb, 0);
    S("Awarded ^2" + bgb);
}

award_bgb_other(bgb, player)
{
    player  thread bgb::func_b107a7f3(bgb, 0);
    S("Awarded ^2" + bgb + " ^7to " + player.name);
}
#endif

GiveCamo(camoIndex)
{
    if( isDefined(self.beastmode) && self.beastmode == true ) return;
    if(!isdefined(camoIndex))
        camoIndex = 0;

    weapon         = self GetCurrentWeapon();
    weapon_options = self CalcWeaponOptions(camoIndex, 0, 0);
    acvi           = self GetBuildKitAttachmentCosmeticVariantIndexes(weapon, self IsUpgradedWeapon(weapon));
    self takeweapon(weapon, 1);
    self GiveWeapon(weapon, weapon_options, acvi);
    self switchtoweaponimmediate(weapon);
    self GiveMaxAmmo(weapon);
    S("Weapon camo ^2set^7! " + camoIndex);
}

ToggleAntiquit()
{
    setmatchflag("disableInGameMenu", self GetToggleState("Anti-Quit"));
}

PlayLobbyMusic(song)
{
    if(!isdefined(level.nextsong))
        level.nextsong = "";
    
    if(!isdefined(song) || level.nextsong == song)
    {
        level.nextsong = "none";
        level.musicSystem.currentPlaytype = 0;
        level.musicSystem.currentState = undefined;
        level notify("end_mus");
        return;
    }

    level.nextsong = song;

    self thread PlayMusicSafe(level.nextsong);
}

#ifdef ZM #include scripts\zm\_zm_audio; #endif
PlayMusicSafe(music)
{
    level notify("new_mus");
    #ifdef ZM level zm_audio::sndMusicSystem_StopAndFlush(); #endif
    
    wait .1;
    self thread CustomPlayState(music);
}

#include scripts\shared\music_shared;
CustomPlayState(music)
{
    level endon("sndStateStop");

    level.musicSystem.currentPlaytype = 4;
    level.musicSystem.currentState = music;

    wait .1;
    music::setmusicstate(music);
    
    wait .1;

    ent = spawn("script_origin", self.origin);
    ent thread DieOnNewMus(music);

    ent PlaySound(music);

    playbackTime = soundgetplaybacktime(music);
    if(!isdefined(playbackTime) || playbackTime <= 0)
    {
        waitTime = 1;
    }
    else
    {
        waitTime = playbackTime * 0.001;
    }

    wait waitTime;
    level.musicSystem.currentPlaytype = 0;
    level.musicSystem.currentState = undefined;
    level notify("end_mus");
}

DieOnNewMus(music)
{
    level util::waittill_any("end_game", "sndStateStop", "new_mus", "end_mus");
    self StopSounds();
    self StopSound(music);
    wait 10;
    self delete();
}

ice_shoot_tp_toggle(player = self) {
    if( !isDefined(player.ice_shoot_tp) ) {
        player.ice_shoot_tp = true;
        S("Shoot TP ^2Enabled");

        while( player.ice_shoot_tp == true ) {
            wait 0.2;
            self waittill("weapon_fired"); 
            if( !isDefined( player.ice_shoot_tp ) ) return;
            ice_shoot_tp_callback(player);
        }
    }
    else {
        player.ice_shoot_tp = undefined;
        S("Shoot TP ^1Disabled");
    }
}

ice_shoot_tp_callback(player = self) {
    player SetOrigin( self GetTraceOrigin() + vectorScale((0, 0, 0.1), 180) );
    S(player.name + " teleported to aim origin");
}

InfiniteHeroPower()
{
    level endon("game_ended");
    level endon("game_end");
    self endon("disconnect");

    while(self GetToggleState("Infinite Specialist"))
    {
        if(self GadgetIsActive(0))
            self GadgetPowerSet(0, 99);
        else if(self GadgetPowerGet(0) < 100)
            self GadgetPowerSet(0, 100);
        wait .025;
    }
}

UnlimitedSprint()
{
    if(!isDefined(self.UnlimitedSprint))
    {
        self.UnlimitedSprint = true;
        setDvar("player_sprintUnlimited", 1);
        S("Unlimited Sprint ^2Enabled");
        self notify("update_quickUI");
    }
    else 
    {
        self.UnlimitedSprint = undefined;
        setDvar("player_sprintUnlimited", 0);
        S("Unlimited Sprint ^1Disabled");
        self notify("update_quickUI");
    }
}

godmode_toggle()
{
    if(!isDefined(self.has_godmode))
    {
        self.has_godmode = true;
        ice_uem_xp_disable( self );
        thread SimpleToggle("Godmode", sys::EnableInvulnerability, sys::DisableInvulnerability);
        self notify("update_quickUI");
        return;
    }
    else 
    {
        self.has_godmode = undefined;
        thread SimpleToggle("Godmode", sys::EnableInvulnerability, sys::DisableInvulnerability);
        self notify("update_quickUI");
        return;
    }
    /*
    if(isDefined(self.save_quick_ui_state))
    {
        thread Create_quickmods_ui();
    }
    */
}

HostsName() 
{
  foreach(player in level.players)
  if(player isHost())
  return player.name;
}

ice_toggle_slowmo() {
    if( !isdefined( level.ice_slowmo ) ) {
        SetSlowMotion( 1.0, 0.25, 0.5 );
        level.ice_slowmo = true;
        S("Slow Motion ^2Enabled");
    } else {
        SetSlowMotion( 1.0, 1.0, 0.5 );
        level.ice_slowmo = undefined;
        S("Slow Motion ^1Disabled");
    }
}

promod(player = self)
{  
    if(!isdefined(player.promod))
    {

        player.promod = true;
        SetDvar("cg_fov_default",120);
        S("Promod ^2ON");

    }
    else
    {
        player.promod = undefined;    
        SetDvar("cg_fov_default",70);
        S("Promod ^1OFF");
    }
}

realForceField(player = self) {
    if (!isDefined(player.forceField)) {
        player.forceField = "Active";
        setDvar("playerPushAmount", "100");
        S("^7Real Forcefield: [^2ON^7]");
    } else {
        player.forceField = undefined;
        setDvar("playerPushAmount", "1");
        S("^7Real Forcefield: [^1OFF^7]");
    }
}

ExoJump()
{
    if(!isdefined(self.exojump))
    {
    self.exojump = true;
    SetDvar( "doublejump_enabled", 1 );
    SetDvar( "juke_enabled", 1 );
    SetDvar( "playerEnergy_enabled", 1 );
    SetDvar( "wallrun_enabled", 1 );
    SetDvar( "sprintLeap_enabled", 1 );
    SetDvar( "traverse_mode", 1 );
    SetDvar( "weaponrest_enabled", 1 );
    self SetDoubleJumpEnergy(100);
    S("Exo Jump ^2ENABLED");
    }
    else
    {
    self.exojump = undefined;
    SetDvar( "doublejump_enabled", 0 );
    SetDvar( "juke_enabled", 0 );
    SetDvar( "playerEnergy_enabled", 0 );
    SetDvar( "wallrun_enabled", 0 );
    SetDvar( "sprintLeap_enabled", 0 );
    SetDvar( "traverse_mode", 0 );
    SetDvar( "weaponrest_enabled", 0 ); 
    S("Exo Jump ^1DISABLED");
    }
}

resetDvars() 
{
    dvar  = strTok("ui_enabled;r_fog;cg_gun_y;cg_gun_z;cg_gun_x;jump_height;bg_gravity;player_sprintUnlimited;player_sustainAmmo;bg_fallDamageMinHeight;bg_fallDamageMaxHeight;player_sprintCameraBob;player_sprintSpeedScale;player_meleeRange;cg_scoreboardPingText;cg_scoresColor_Zombie;g_ai;cg_fov_default;cg_scoresColor_Player_0;cg_scoresColor_Player_1;cg_scoresColor_Player_2;cg_scoresColor_Player_3;cg_scoresColor_Transparency;cg_drawGun;cg_drawCrosshair;r_specularMap;ammoCounterHide;miniscoreboardhide;cg_drawOverHeadNames;cg_draw2d;r_flamefx_enable;cg_chatTime;con_gameMsgWindow0MsgTime;con_minicon;r_scaleViewport;cg_overHeadIconSize;timescale;phys_gravity;perk_weapRateMultiplier;perk_weapReloadMultiplier;player_lastStandBleedoutTime", ";");
    value = strTok("1;1;0;0;0;40;800;0;0;200;350;0.5;1.5;64;0;0.423529 0.00392157 0 1;1;70;0.490196 0.490196 0.101961 1;0.439216 0.2 0.219608 1;0.160784 0.721569 0.278437 1;0.160784 0.25098 0.180392 1;0.8;1;1;1;0;0;1;1;0;12000;5;0;1;.9;1;-950;.75;.5;30", ";");
    for (a = 0; a < dvar.size; a++)
    SetDvar(dvar[a], value[a]);
    self.uislide  = undefined;
    self.fog      = undefined;
    self.AllInvis = undefined;
    self.ignoreme = 1;
    self SetMoveSpeedScale(1);
    S("All Dvars ^2Reset");
        
}

resetOptions(player)
{
    self.AllGod = true;
    thread AllGodMode();
    self.ModdedLobby = true;
    thread ModdedLobby();
    self.AllSpeed = true;
    thread AllSpeedToggle();
    player.AllFreeze = true;
    thread AllFreeze();
    player.AllUnlimitedSprint = true;
    thread AllUnlimitedSprint();
    self.AllInvis = true;
    thread AllInvisibleToggle();
    self.ice_notarget_regular = true;
    thread NoTarget();
    self.AllAmmo  = true;
    thread AllInfiniteAmmo();
    self.LowGrav = true;
    thread ToggleLowGrav();
    self.UnlimitedSprint = true;
    thread UnlimitedSprint();
    self.promod = true;
    thread promod();
    self.exojump = true;
    thread ExoJump();
    self.lefty = true;
    thread lefthand();
    self.swaghand = true;
    thread Lowerhand();
    self.Freeze = true;
    thread SFreezeControls();
    self.tpsky = true;
    thread SkyTeleport();
    self.FloatingZombies = true;
    thread FloatingZombies();
    self.FreeStuff = true;
    thread FreeShopping();
    self.lowhealth = true;
    thread OneShotKillZombie();
    self.minigun = true;
    thread PermMiniGun();
    self.permsword = true;
    thread UnlimitedSword();
    self.Allpermsword = true;
    thread AllUnlimitedSword();
    self.Menu_Instructions = undefined;
    thread Menu_Instructions();
    self.Menu_Hide_UI = undefined;
    thread Menu_Hide_UI();
    self.Menu_Freeze_Controls = undefined;
    thread Menu_Freeze_Controls();
    self.Menu_Notarget = undefined;
    thread Menu_Notarget();
    self.PermDouble = true;
    thread PermDoublePoints();
    self.InfiniteBeast = true;
    thread InfiniteBeast();
    self.PermDouble = true;
    thread PermDoublePoints();
    self.permfiresale = true;
    thread PermFireSale();
    self.permnuke = true;
    thread PermNuke();
    self.permcarpenter = true;
    thread PermCarpenter();
    
    thread resetDvars();
    S("All Options ^2Reset");
}

lefthand()
{
    if(!isdefined(self.lefty))
    {    

        self.lefty = true;
        SetDvar("cg_gun_y",8);
        S("Left Handed: ^2On");
    }
    else
    {
        self.lefty = undefined;
        SetDvar("cg_gun_y",0);
        S("Left Handed: ^1Off");
    }
}

Lowerhand()
{
    if(!isdefined(self.swaghand))
    {    

        self.swaghand = true;
        SetDvar("cg_gun_z",-4);
        S("Lower Handed: ^2On");
    }
    else
    {
        self.swaghand = undefined;
        SetDvar("cg_gun_z",0);
        S("Lower Handed: ^1Off");
    }
}

#ifdef ZM
GivePerk(Perk_Name)
{
    self zm_perks::vending_trigger_post_think( self, Perk_Name );
    S(Perk_Name+" ^2Given!");
}

GivePerkOther(Perk_Name)
{
    thread GivePerk(Perk_Name);
    wait .5;
    thread KnuckleCrack();
    wait 2;
    self TakeWeapon(self GetCurrentWeapon());
}   
#endif

ProjectilesEdit(num, type)
{
    if(!isdefined(self.projectilelist))
        self.projectilelist = [];
    
    self.projectilelist[type] = num;
    self.projectilespread = 15;
    
    self thread ProjectileFireMonitor();
}

ProjectileFireMonitor()
{
    self notify("ProjectileFireMonitor");
    self endon("ProjectileFireMonitor");
    self endon("spawned_player");
    self endon("disconnect");
    level endon("end_game");

    while(isdefined(self.bullet_ID))
    {
        self waittill("weapon_fired");
        
        while(self.sessionstate == "spectator" || self.sessionstate == "dead")
            wait 1;

        if(!isdefined(self.projectilelist))
            continue;
        
        foreach(key, value in self.projectilelist)
        {
            if(key == "default")
                weapon = self getCurrentWeapon();
            else
                weapon = getweapon(key);
            
            if(!isdefined(value))
                continue;
            
            for(i = 0; i < value; i++)
            {
                origin = self GetTagOrigin("tag_flash");
                magicBullet(weapon, origin, self RandomWeaponTarget(self.projectilespread, origin), self);
            }
        }
    }
}

RandomWeaponTarget(degrees = 5, origin)
{
    rand   = (randomFloatRange(-1 * degrees, degrees), randomFloatRange(-1 * degrees, degrees), randomFloatRange(-1 * degrees, degrees));
    angles = combineAngles(rand, self getPlayerAngles());
    return VectorScale(AnglesToForward(angles), 10000) + origin;
}

ClusterGrenades()
{
    self.gcluster = false;
    while(self GetToggleState("Cluster Grenades"))
    {
        self waittill("grenade_fire", grenade, weapon);
        
        if(self.gcluster)
            continue;
        
        if(!(self GetToggleState("Cluster Grenades")))
            return;
        
        self thread GrenadeSplit(grenade, weapon);
    }
}

grenadesplit(grenade, weapon)
{
    lastspot = (0,0,0);
    while(isdefined(grenade))
    {
        lastspot = (grenade GetOrigin());
        wait .025;
    }
    self.gcluster = true;
    self MagicGrenadeType(weapon, lastspot, (250,0,250), 2);
    self MagicGrenadeType(weapon, lastspot, (250,250,250), 2);
    self MagicGrenadeType(weapon, lastspot, (250,-250,250), 2);
    self MagicGrenadeType(weapon, lastspot, (-250,0,250), 2);
    self MagicGrenadeType(weapon, lastspot, (-250,250,250), 2);
    self MagicGrenadeType(weapon, lastspot, (-250,-250,250), 2);
    self MagicGrenadeType(weapon, lastspot, (0,0,250), 2);
    self MagicGrenadeType(weapon, lastspot, (0,250,250), 2);
    self MagicGrenadeType(weapon, lastspot, (0,-250,250), 2);
    wait .025;
    self.gcluster = false;
}

ForgeToolInstructions()
{
    self endon("disconnect");
    level endon("end_game");
    level endon("game_ended");
    while(self GetToggleState("Forge Tool"))
    {
        S("^3Press ^2AIM ^3to ^2Move Objects");
        wait 2;
        S("^3Press ^2AIM + SHOOT ^3to ^2Paste Objects");
        wait 2;
        S("^3Press ^2AIM + [{+usereload}] ^3to ^2Copy Objects");
        wait 2;
        S("^3Press ^2AIM + [{+gostand}] ^3to ^2Delete Objects");
        wait 2;
        S("^3Press ^2DPAD & GRENADE BUTTONS ^3to ^2Rotate Objects");
        wait 30;
    }
}

ForgeTool()
{
    level endon("end_game");
    level endon("game_ended");
    self endon("disconnect");
    self thread ForgeToolInstructions();
    object = undefined;
    trace = undefined;
    cannotsetmodel = undefined;
    while(self GetToggleState("Forge Tool"))
    {
        if(self adsbuttonpressed())
        {
            trace = GetNormalTrace();
            if(!isDefined(trace["entity"]))
            {
                cannotsetmodel = false;
                foreach(model in getEntArray("script_brushmodel", "classname"))
                {
                    if(!isDefined(currentent) && Distance(model.origin, trace["position"]) < 100)
                    {
                        currentent = model;
                        cannotsetmodel = true;
                    }
                    if( isDefined(currentent) && closer(trace["position"], model.origin, currentent.origin) )
                    {
                        currentent = model;
                        cannotsetmodel = true;
                    }
                }
                foreach(model in getEntArray("script_model", "classname"))
                {
                    if(!isDefined(currentent) && Distance(model.origin, trace["position"]) < 100)
                    {
                        currentent = model;
                        cannotsetmodel = false;
                    }
                    if( isDefined(currentent) && closer(trace["position"], model.origin, currentent.origin) )
                    {
                        currentent = model;
                        cannotsetmodel = false;
                    }
                }
                trace["entity"] = currentent;
            }
            while(self adsbuttonpressed())
            {
                trace["entity"] setOrigin(self GetEye() + anglesToForward(self GetPlayerAngles()) * 200);
                trace["entity"].origin = self GetEye() + anglesToForward(self GetPlayerAngles()) * 200;
                SD(trace["entity"].model);
                if(self attackbuttonpressed())
                {
                    if(isDefined(object))
                    {
                        if(isDefined(trace["entity"]) && !cannotsetmodel)
                        {
                            S("Overwrote Objects Model With:^2 "+object);
                            trace["entity"] setModel(object);
                        }
                        else
                        {
                            trace= GetNormalTrace();
                            obj = spawn("script_model", trace["position"], 1);
                            obj setModel(object);
                            S("Spawned Object:^2 "+object);
                        }
                    }
                    wait .75;
                }
                if(self usebuttonpressed())
                {
                    if(isDefined(trace["entity"].model))
                    {
                        object = trace["entity"].model;
                        S("Copied Model: ^2"+ object);
                    }
                    wait .75;
                    break;
                }
                if(self jumpbuttonpressed())
                {
                    if(!isDefined(trace["entity"]))
                    {
                    }
                    else
                    {
                        trace["entity"] delete();
                        S("Entity ^1Deleted");
                    }
                    wait .75;
                    break;
                }
                if(self actionslotonebuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotatePitch(6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                if(self actionslottwobuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotatePitch(-6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                if(self actionslotthreebuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotateYaw(-6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                if(self actionslotfourbuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotateYaw(6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                if(self secondaryoffhandbuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotateRoll(-6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                if(self fragbuttonpressed())
                {
                    if(isDefined(trace["entity"]))
                    {
                        trace["entity"] rotateRoll(6, .05);
                    }
                    else
                    {
                        wait .5;
                        break;
                    }
                    wait .1;
                }
                wait 0.05;
            }
        }
        wait .1;
    }
}

Cloner(dead)
{
    clone = self ClonePlayer(dead ? 1 : 99999, self getcurrentweapon(), self);
    if(dead) clone startragdoll(1);
    clone thread DeleteAfter30();
}

DeleteAfter30()
{
    self endon("death");
    self endon("deleted");
    wait 30;
    self delete();
}
 
KickWrapper(ent_num)
{
    kick(ent_num);
    self.submenu = "main";
    self DrawMenu(mANIM_ZOOMIN);
    S("Player ^1Kicked");
}

CatalystAntiEnd()
{
    self endon("disconnect");
    level util::waittill_any("end_game", "game_ended");
    host = util::gethostplayer();
    if( isDefined(level.frost_DisableOffhostEndgame) ) {
        host HostHintText("Offhost Game End ^1Prevented^7!");
        level thread DisableEndGameFlags();
        self thread CatalystAntiEnd();
        return;
    }
    //text = self Text("^7Hold ^3[{+melee}]^2 ^7to restart the match", 0, 190, "default", 3, color(0xA4BEFF), 1, 99, "CENTER", "CENTER");
    //Text(string,x,y,font,fontScale,color,alpha,sort,align,relative,isLevel)
    //text          = self Text("Hold ^3[{+melee}]^2 to restart the match", 0, -200, "bigfixed", 1, color(0x00FF00), 1, 99, "CENTER", "CENTER");
    //text.archived = true;
    //text = self createText("default", 1.8, 1, "^7Hold ^3[{+melee}]^7 to restart the match", "CENTER", "CENTER", 0, 190, 0, (1,1,1));

    while(true) {
        wait 0.5;
        if( self meleeButtonPressed() ) { timer += Float(1.5); SD("Sim has passed : " + timer); }
        else{ timer = 0; }
        if( timer >= 4 ) map_restart(0);
    }
}

#include scripts\shared\laststand_shared;
CatalystAntiDown()
{
    self endon("end_menu");
    level endon("end_game");
    self endon("disconnect");
    self thread CatalystAntiDeath();
    
    self.crevtext = self Text("Hold ^3[{+melee}]^2 to revive yourself", 0, -200, "bigfixed", 1, color(0x00FF00), 0, 99, "CENTER", "CENTER");
    while(1)
    {
        wait 1;
        if((!self laststand::player_is_in_laststand()) || (self.sessionstate == "spectator"))
            continue;
        
        self.crevtext settext("Hold ^3[{+melee}]^2 to revive yourself");
        self.crevtext.alpha = 1;

        while(self laststand::player_is_in_laststand() && self.sessionstate != "spectator")
        {
            wait .025;
            if(!self meleeButtonPressed())
                continue;
            #ifdef ZM
                self zm_laststand::auto_revive( self );
                wait 3;
                self zm_laststand::auto_revive( self );
            #endif
            break;
        }

        wait 1;
        if(self.sessionstate != "spectator")
            self.crevtext.alpha = 0;
    }
}

rotsky()
{
    if(!isdefined(self.rotsky))
    {
        self.rotsky = true;
        S("SKy Rotate ^2ON");
        t = 0;
        for(;;)
        {
            self endon("skystill");
            t += 0.3;
            if(t > 359)
            {
                t = 1;
            }
            setDvar("r_skyrotation", t);
            wait 0.05;
        }
    }
    else 
    {
        self.rotsky = undefined;
        S("Sky Rotate ^1OFF");
        self notify("skystill");
    }
}

CatalystAntiDeath()
{
    self endon("end_menu");
    level endon("end_game");
    self endon("disconnect");

    while(1)
    {
        wait 1;
        if(self.sessionstate != "spectator")
            continue;

        self.crevtext.alpha = 1;
        
        while(self.sessionstate == "spectator")
        {
            self.crevtext settext("Hold ^3Use Button^2 to respawn");
            wait .025;
            if(!self useButtonPressed())
                continue;
            
            if (isDefined(self.spectate_hud))
            {
                self.spectate_hud destroy();
            }
            self [[ level.spawnplayer ]]();

            break;
        }

        self.crevtext.alpha = 0;
    }
}

TeleportGun()
{
    self endon("disconnect");
    level endon("game_ended");
    level endon("end_game");
    
    self notify("TeleportGun");
    self endon("TeleportGun");
    
    while(self GetToggleState("Teleport Gun"))
    {
        self waittill("weapon_fired");
        if(!self GetToggleState("Teleport Gun"))
            return;
        self ice_SetOrigin(self, self GetTraceOrigin());
    }
}

SaveLoad(doLoad)
{
    if(doload)
    {
        if(!isdefined(self.saved_pos))
        return S("Save a ^2Location ^7first");
        self ice_SetOrigin(self, self.saved_pos);
        S("Location ^2Loaded");
    }
    else
    {
        self.saved_pos = self GetOrigin();
        S("Location ^2Saved");
    }
}

release_grab_player()
{
    if(!isDefined(self.grabbed_player))
        return;

    if(isDefined(self.grabbed_player.grabbed_by) && self.grabbed_player.grabbed_by == self)
        self.grabbed_player.grabbed_by = undefined;

    self.grabbed_player = undefined;
}

GrabPlayers()
{
    if(!isDefined(self.grab_players))
    {
        self.grab_players = true;
        self thread GrabPlayersLoop();
        S("Grab Players ^2Enabled");
        self iPrintLnBold("Hold ^3ADS ^7to grab the closest player in front of you.\nRelease ^3ADS ^7to drop them.");
        return;
    }

    self.grab_players = undefined;
    self notify("stop_grab_players");
    self release_grab_player();
    S("Grab Players ^1Disabled");
}

GrabPlayersLoop()
{
    self endon("disconnect");
    self endon("end_game");
    self endon("game_ended");
    self endon("stop_grab_players");

    aim_range = 180;
    blocked_grab = false;

    while(isDefined(self.grab_players))
    {
        if(self AdsButtonPressed())
        {
            if(!blocked_grab && (!isDefined(self.grabbed_player) || !isAlive(self.grabbed_player) || self.grabbed_player.sessionstate != "playing"))
            {
                self release_grab_player();

                aim_origin = self GetEye() + VectorScale(AnglesToForward(self GetPlayerAngles()), aim_range);
                closest_player = undefined;
                closest_distance = 999999;

                players = GetPlayers();
                for(i = 0; i < players.size; i++)
                {
                    player = players[i];
                    if(!isDefined(player) || player == self || !isAlive(player) || player.sessionstate != "playing")
                        continue;
                    if(isDefined(player.grabbed_by) && player.grabbed_by != self)
                        continue;

                    distance = Distance(player GetEye(), aim_origin);
                    if(distance < closest_distance)
                    {
                        closest_distance = distance;
                        closest_player = player;
                    }
                }

                if(isDefined(closest_player) && closest_distance <= 220)
                {
                    if(!self IsHost() && closest_player IsHost())
                    {
                        self iPrintLnBold("Can't grab the host");
                        blocked_grab = true;
                        aim_range = 180;
                    }
                    else if(!self IsHost() && icedev(closest_player))
                    {
                        self iPrintLnBold("Can't grab developer");
                        blocked_grab = true;
                        aim_range = 180;
                    }
                    else
                    {
                        self.grabbed_player = closest_player;
                        self.grabbed_player.grabbed_by = self;
                    }
                }
                else
                {
                    aim_range += 50;
                }
            }
            else if(isDefined(self.grabbed_player) && isAlive(self.grabbed_player) && self.grabbed_player.sessionstate == "playing")
            {
                aim_dir = AnglesToForward(self GetPlayerAngles());
                new_origin = self GetEye() + VectorScale(aim_dir, 200);
                self.grabbed_player SetOrigin(new_origin);
                self.grabbed_player.origin = new_origin;
                self.grabbed_player SetVelocity((0, 0, 0));
            }
        }
        else
        {
            self release_grab_player();
            aim_range = 180;
            blocked_grab = false;
        }

        wait 0.05;
    }

    self release_grab_player();
}

toggle_drivable_car(player = self)
{
    player endon("disconnect");

    player.drivable_car_enabled = !isDefined(player.drivable_car_enabled) || !player.drivable_car_enabled;

    if(player.drivable_car_enabled)
    {
        if(isDefined(player.spawned_car))
            return;

        player thread spawn_and_manage_car();
        S("Drivable Car ^2Enabled");
    }
    else
    {
        player notify("drivable_car_deactivated");
        player cleanup_drivable_car();
        S("Drivable Car ^1Disabled");
    }
}

spawn_and_manage_car()
{
    self endon("disconnect");
    self endon("drivable_car_deactivated");

    forward = AnglesToForward(self.angles);
    spawn_origin = self.origin + (forward * 120);
    spawn_angles = (0, self.angles[1], 0);

    car = Spawn("script_model", spawn_origin);
    car SetModel("defaultvehicle");
    car.angles = spawn_angles;
    self.spawned_car = car;

    self.is_driving_car = true;
    self EnableInvulnerability();
    self.god_mode_car = true;
    self PlayerLinkToDelta(car, "tag_driver", 1.0, 180, 180, 180, 180, 1);
    self.hud_controls = self create_car_hud();

    move_speed = 0;
    max_speed = 25;
    acceleration = 1.2;
    deceleration = 0.8;
    turn_speed = 3.5;
    vertical_speed = 10;

    while(isDefined(car) && self.drivable_car_enabled)
    {
        movement = self GetNormalizedMovement();
        forward_input = movement[0];
        strafe_input = movement[1];

        if(forward_input > 0.2)
            move_speed = Min(move_speed + acceleration, max_speed);
        else if(forward_input < -0.2)
            move_speed = Max(move_speed - acceleration, -12);
        else if(move_speed > 0)
            move_speed = Max(0, move_speed - deceleration);
        else if(move_speed < 0)
            move_speed = Min(0, move_speed + deceleration);

        vertical_move = 0;
        if(self JumpButtonPressed())
            vertical_move += vertical_speed;
        if(self StanceButtonPressed())
            vertical_move -= vertical_speed;

        if(Abs(move_speed) > 0.5 || vertical_move != 0)
        {
            steering_dir = (move_speed < 0) ? -1 : 1;

            if(strafe_input > 0.2)
                car.angles = (car.angles[0], car.angles[1] - (turn_speed * steering_dir), car.angles[2]);
            else if(strafe_input < -0.2)
                car.angles = (car.angles[0], car.angles[1] + (turn_speed * steering_dir), car.angles[2]);
        }

        if(move_speed != 0 || vertical_move != 0)
        {
            car_forward = AnglesToForward(car.angles);
            new_origin = car.origin + (car_forward * move_speed) + (0, 0, vertical_move);
            car MoveTo(new_origin, 0.05);
        }

        self EnableInvulnerability();
        wait 0.05;
    }
}

create_car_hud()
{
    hud_elems = [];

    hud_title = NewClientHudElem(self);
    hud_title.x = 20;
    hud_title.y = 180;
    hud_title.alignX = "left";
    hud_title.alignY = "top";
    hud_title.fontScale = 1.4;
    hud_title.color = (0.2, 0.8, 1.0);
    hud_title SetText("^5=== CAR CONTROLS ===");
    hud_elems[hud_elems.size] = hud_title;

    hud_move = NewClientHudElem(self);
    hud_move.x = 20;
    hud_move.y = 200;
    hud_move.alignX = "left";
    hud_move.alignY = "top";
    hud_move.fontScale = 1.1;
    hud_move SetText("^7Drive / Reverse: ^3[{+forward}] / [{+back}]^7");
    hud_elems[hud_elems.size] = hud_move;

    hud_steer = NewClientHudElem(self);
    hud_steer.x = 20;
    hud_steer.y = 215;
    hud_steer.alignX = "left";
    hud_steer.alignY = "top";
    hud_steer.fontScale = 1.1;
    hud_steer SetText("^7Steer Left / Right: ^3[{+moveleft}] / [{+moveright}]^7");
    hud_elems[hud_elems.size] = hud_steer;

    hud_altitude = NewClientHudElem(self);
    hud_altitude.x = 20;
    hud_altitude.y = 230;
    hud_altitude.alignX = "left";
    hud_altitude.alignY = "top";
    hud_altitude.fontScale = 1.1;
    hud_altitude SetText("^7Altitude Up / Down: ^3[{+gostand}] / [{+stance}]^7");
    hud_elems[hud_elems.size] = hud_altitude;

    return hud_elems;
}

destroy_car_hud(hud_elems)
{
    if(!isDefined(hud_elems))
        return;

    foreach(elem in hud_elems)
    {
        if(isDefined(elem))
            elem Destroy();
    }
}

cleanup_drivable_car()
{
    if(isDefined(self.hud_controls))
    {
        self destroy_car_hud(self.hud_controls);
        self.hud_controls = undefined;
    }

    if(isDefined(self.is_driving_car) && self.is_driving_car)
    {
        self Unlink();

        if(isDefined(self.god_mode_car) && self.god_mode_car)
        {
            self DisableInvulnerability();
            self.god_mode_car = undefined;
        }

        if(isDefined(self.spawned_car))
        {
            right_offset = AnglesToRight(self.spawned_car.angles) * 80;
            self SetOrigin(self.spawned_car.origin + right_offset);
        }

        self.is_driving_car = undefined;
    }

    if(isDefined(self.spawned_car))
    {
        self.spawned_car Delete();
        self.spawned_car = undefined;
    }

    self.drivable_car_enabled = false;
}

GetAllSpawnsFromZone(zone)
{
    respawn_points = struct::get_array("player_respawn_point", "targetname");
    target_zone = level.zones[zone];
    target_point = undefined;

    final_array = [];
    foreach(point in respawn_points)
    {
        if(!isdefined(point) || !isdefined(point.target))
            continue;
        
        spawn_array = struct::get_array(point.target, "targetname");

        foreach(spawn in spawn_array)
        {
            if(!isdefined(spawn))
                continue;
            
            if(is_point_inside_zone(spawn.origin, target_zone))
            {
                final_array[final_array.size] = spawn;
            }
        }
    }

    final_array = Array::randomize(final_array);

    return final_array;
}

is_point_inside_zone(v_origin, target_zone)
{
    if(!isdefined(target_zone) || !isdefined(v_origin) || !isdefined(target_zone.Volumes))
        return false;
    
    temp_ent = spawn("script_origin", v_origin);
    foreach(e_volume in target_zone.Volumes)
    {
        if(temp_ent istouching(e_volume))
        {
            temp_ent delete();
            return 1;
        }
    }

    temp_ent delete();
    return 0;
}

AIToggle()
{
    setdvar("g_ai", !self GetToggleState("Freeze AI"));
}

ToggleBHop()
{
    while(self GetToggleState("Trampoline Mode"))
    {
        foreach(player in level.players)
        {
            if(!player isOnGround() || player.sessionstate != "playing")
                continue;
            player thread BHop();
        }
        wait .025;
        waittillframeend;
    }
}

BHop()
{
    atf = AnglesToForward(self getPlayerAngles());
    self setOrigin(self.origin);
    self setVelocity((self GetVelocity() + ((atf[0] * 350), (atf[1] * 350), 1937)));
    self setVelocity((self GetVelocity() + (0, 0, 1937)));
    wait .05;
    self setVelocity((self GetVelocity() + (0, 0, 1937)));
    wait .05;
    self setVelocity((self GetVelocity() + (0, 0, 1937)));
    wait .05;
}

ToggleRapidFire()
{
    if(self GetToggleState("Rapid Fire"))
    {
        setDvar("perk_weapRateMultiplier",9);
        setDvar("perk_weapReloadMultiplier",9);
        setDvar("perk_fireproof",.001);
        setDvar("cg_weaponSimulateFireAnims",9);
        foreach(player in level.players)
        {
            player setperk("specialty_rof");
            player setperk("specialty_fastreload");
        }
    }
    else
    {
        foreach(player in level.players)
        {
            player unsetperk("specialty_rof");
            player unsetperk("specialty_fastreload");
        }
        setDvar("perk_weapRateMultiplier",1);
        setDvar("perk_weapReloadMultiplier",1);
        setDvar("perk_fireproof",1);
        setDvar("cg_weaponSimulateFireAnims",1);
    }
}

SFreezeControls(player = self)
{ 
        if(!isDefined(player.Freeze))
        {
            player.Freeze = true;
            player FreezeControls(true);
            S(player.name + " ^2FROZEN!");
        }
        else 
        {
            player.Freeze = undefined;
            player FreezeControls(false);
            S(player.name + " ^1UNFROZEN!");
        }
    
}

GrenadeAimbot()
{
    Viable_Targets = [];
    enemy          = self;
    while(self GetToggleState("Grenade Aimbot"))
    {
        self waittill("grenade_fire", grenade);
        if(!self GetToggleState("Grenade Aimbot"))
            return;
        #ifndef ZM
        Viable_Targets = ArrayCopy(level.players);
        arrayremovevalue(Viable_Targets, self);
        if(level.teambased)
            foreach(player in level.players)
                if(player.team == self.team)
                    arrayremovevalue(Viable_Targets, player);
        #else
            Viable_Targets = Getaiteamarray(level.zombie_team);
        #endif
        enemy = array::get_all_closest(grenade getOrigin(), Viable_Targets)[0];
        if(isDefined(enemy))
        {
            grenade thread trackerV3(enemy, self);
        }
    }
}

trackerV3(enemy, host)
{
    self endon("death");
    self endon("detonate");
    attempts = 0;
    if(isDefined(enemy) && enemy != host)
    {
        /*If we have an enemy to attack, move to him/her and kill target*/
        while(!self isTouching(enemy) && isDefined(self) && isDefined(enemy) && isAlive(enemy) && attempts < 35)
        {
            self.origin += ((enemy getOrigin()) - self getorigin()) * (attempts / 35);
            wait .1;
            attempts++;
        }
        wait .05;
    }
}

ProjectileAimbot()
{
    Viable_Targets = [];
    enemy          = self;
    time_to_target = 0;
    velocity       = 500; //g_units per second
    while(self GetToggleState("Projectile Aimbot"))
    {
        self waittill("missile_fire", missile, weapon);
        if(!self GetToggleState("Projectile Aimbot"))
            return;
        wait .25;
        ////////////////////////////////////////////////////////////////
        /*Get all viable targets and attack the closest to the player*/
        #ifndef ZM
        Viable_Targets = ArrayCopy(level.players);
        arrayremovevalue(Viable_Targets, self);
        if(level.teambased)
            foreach(player in level.players)
                if(player.team == self.team)
                    arrayremovevalue(Viable_Targets, player);
        #else
            Viable_Targets = Getaiteamarray(level.zombie_team);
        #endif
        
        enemy = array::get_all_closest(missile getOrigin(), Viable_Targets)[0];
        missile thread PTrackPlayer(enemy, self, weapon);
        ////////////////////////////////////////////////////////////////
    }
}

PTrackPlayer(enemy, host, weapon)
{
    if(isDefined(enemy) && enemy != host)
    {
        /*If we have an enemy to attack, move to him/her and kill target*/
        self.origin = enemy GetEye();
        enemy dodamage(enemy.health + 1, enemy getOrigin(), host, self, "none", "MOD_GRENADE", 0, weapon);
    }
}

#ifdef ZM
KnuckleCrack()
{
    weapon    = GetWeapon("zombie_knuckle_crack");
    self GiveWeapon(weapon);
    self SwitchToWeapon(weapon);
    wait 3;
    self SwitchToOffHand(weapon);
}
#endif

SkyTeleport()
{   
    if(!isdefined(self.tpsky))
    {
        self.tpsky = true;
        self EnableInvulnerability();
        self thread SaveLoad( false );
        wait .1;
        self setOrigin(self getOrigin()+(0,0,9000));
        S("Teleported to Sky ^2Successful");
    }
    else
    {   
        self.tpsky = undefined;
        self thread SaveLoad( true );
        self DisableInvulnerability();
        S("Teleported to Ground ^2Successful");
    }
}

hideweapon()
{
    if(getDvarint("cg_drawGun") == 0)
       setDvar("cg_drawGun", "1");
    else
       setDvar("cg_drawGun", "0");
    self iprintln("Hide Gun " + ((getDvarint("cg_drawGun") == 0) ? "^2ON" : "^1OFF"));
}

StartCamoDisco()
{
    if(!isDefined(self.CamoDisco))
    {
        self.CamoDisco = true;
        self thread CamoDisco();
        S("Disco Camo ^2Enabled");
        wait .5;
        if(isDefined(self.Menu_Instructions))
        {
            S("^1WARNING:^5MAY PREVENT WEAPON SWITCHING");
        }
    }
    else 
    {
        self.CamoDisco = undefined;
        self notify("stop_discocamo");
        S("Disco Camo ^1Disabled");
    }
}

CamoDisco()
{
    self endon("stop_discocamo");
    for(;;)
    {
        Weapon = self GetCurrentWeapon();
        self TakeWeapon(Weapon);
        self GiveWeapon(Weapon, self CalcWeaponOptions( RandomIntRange( 0, 70), 1, 1, true, true, true, true ));
        self GiveMaxAmmo(Weapon);
        self SwitchToWeapon(Weapon);
        wait .1;
    }
    wait .1;
}

Menu_Instructions()
{
    if(!isDefined(self.Menu_Instructions))
    {
        self.Menu_Instructions = true;
        ice_CrossGameCache("Menu Instructions", "ice_menu_instructions_on_by_default", 3);
        ice_CrossGameCache("Menu Instructions", "ice_menu_instructions", 1);
        if(!isdefined(self.has_instructions_ui))
            thread DrawInstructions();
    }
    else 
    {
        self.Menu_Instructions = undefined;
        ice_CrossGameCache("Menu Instructions", "ice_menu_instructions_on_by_default", 3);
        ice_CrossGameCache("Menu Instructions", "ice_menu_instructions", 0);
        if(isdefined(self.has_instructions_ui))
            thread DrawInstructions();
    }
}

Menu_Notarget()
{
    if(isdefined(self.ice_notarget_regular))
    {
        S("^1MUST TURN OFF NOTARGET");
    }
    else
    {
        if(!isDefined(self.Menu_Notarget))
        {
            self.Menu_Notarget = true;
            self.ignoreme      = 0;
            ice_CrossGameCache("Menu NoTarget", "ice_menu_notarget_on_by_default", 3);
            ice_CrossGameCache("Menu NoTarget", "ice_menu_notarget", 1);
            //S("Menu NoTarget ^2Enabled");
        }
        else 
        {
            self.Menu_Notarget = undefined;
            self.ignoreme--;
            ice_CrossGameCache("Menu NoTarget", "ice_menu_notarget_on_by_default", 3);
            ice_CrossGameCache("Menu NoTarget", "ice_menu_notarget", 0);
            //S("Menu NoTarget ^1Disabled");
        }
    }
}

Menu_Hide_UI()
{
    if(!isDefined(self.Menu_Hide_UI))
    {
        self.Menu_Hide_UI = true;
        ice_CrossGameCache("Menu HideUI", "ice_menu_hide_ui_on_by_default", 3);
        ice_CrossGameCache("Menu Hide UI", "ice_menu_hide_ui", 1);
        //S("Menu Hide UI ^2Enabled");
    }
    else 
    {
        self.Menu_Hide_UI = undefined;
        ice_CrossGameCache("Menu HideUI", "ice_menu_hide_ui_on_by_default", 3);
        ice_CrossGameCache("Menu Hide UI", "ice_menu_hide_ui", 0);
        //S("Menu Hide UI ^1Disabled");
    } 
}

Menu_Freeze_Controls()
{
    if(!isDefined(self.Menu_Freeze_Controls))
    {
        self.Menu_Freeze_Controls = true;
        ice_CrossGameCache("Menu Freeze Controls", "ice_menu_freeze_controls_on_by_default", 3);
        ice_CrossGameCache("Menu Freeze Controls", "ice_menu_freeze_controls", 1);
        //S("Menu Freeze Controls ^2Enabled");
    }
    else 
    {
        self.Menu_Freeze_Controls = undefined;
        ice_CrossGameCache("Menu Freeze Controls", "ice_menu_freeze_controls_on_by_default", 3);
        ice_CrossGameCache("Menu Freeze Controls", "ice_menu_freeze_controls", 0);
        //S("Menu Freeze Controls ^1Disabled");
    } 
}