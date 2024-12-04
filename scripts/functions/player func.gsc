PlayerToMe(player)
{
  player ice_SetOrigin(player, self.origin + (+10, 0, 0));
  S("Player ^2Summoned");
    
}

MeToPlayer(player)
{

  self ice_SetOrigin(self, player.origin + (+10, 0, 0));
  S("^2Teleported^7 to player");
    
}

IP(player)
{
    iPrintLnBold(player.name+"^1 "+ player GetIpAddress());
}

SetPlayerModel(player, model) //sent/ported from Zomboss
{
    player endon("disconnect");

    player.ModelManipulation = true;

    if(isDefined(player.spawnedPlayerModel))
        player.spawnedPlayerModel delete();

    wait 0.1;

    player.spawnedPlayerModel = Spawn("script_model", player.origin);
    player.spawnedPlayerModel SetModel(model);
    player.spawnedPlayerModel NotSolid();
    S(CleanName(player.name) + "'s model set to " + CleanString(model));

    while(isDefined(player.ModelManipulation) && IsAlive(player) && isDefined( player ))
    {
        if( !isDefined(player) ) return;
        player Hide();

        player.spawnedPlayerModel MoveTo(player.origin, 0.1);
        player.spawnedPlayerModel RotateTo(player.angles, 0.1);
        wait 0.025;
        waittillframeend;
    }

    player ResetPlayerModel(player);
}

ResetPlayerModel(player = self)
{
    player.ModelManipulation = undefined;
    player.spawnedPlayerModel delete();

    player Show();
    S(CleanName(player.name) + "'s model ^2Reset");
}

set_p_target(player) { 
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if(player.b_is_designated_target != 1) {
        player.b_is_designated_target = 1;
        S("^2" + player.name + "^7 is the target");
    } else {
        player.b_is_designated_target = 0;
        S("^2" + player.name + "^7 is no longer the target");
    }
}

ice_super_melee(player = self) {
    if( !isdefined( player.ice_super_melee ) ) {
        player.ice_super_melee = true;
        S(player.name + " Super Melee ^2Enabled");
    } else {
        player.ice_super_melee = undefined;
        S(player.name + " Super Melee ^1Disabled");
    }
}

ice_test_func(player = self) {
    player SetSpreadOverride(0);
    S(player.name);
}

ContentBlur(player = self) // creds frosty
{
    if(!isdefined(player.ContentBlur))
    {
        //if(self GetToggleState("Content Blur"))
        player.ContentBlur = true;
        setdvar("r_graphicContentBlur", 1);
        S("Blur Screen Given to " + player.name);
    }
    else
    {
        player.ContentBlur = undefined;
        setdvar("r_graphicContentBlur", 0);
        
        S("Blur Screen removed from " + player.name);
    }
}

blackscreen( player = self ) { // creds to frosty, much more simple than my stupid hud elm
    if(!isdefined(player.Transition))
    {
        player.Transition = true;
        setdvar("r_makeDark_enable", 1);
        S("Black Screen Given to " + player.name);
    }
    else
    {
        player.Transition = undefined;
        setdvar("r_makeDark_enable", 0);
        S("Black Screen removed from " + player.name);
    }
}

ice_do_cincam( player = self ) {
    SR("Entering Cinimatic Camera");
    player SetMenuOpen(false);
    player iPrintLnBold("Press ^2[{+melee}]^7 to disable");
    SetDvar("ui_enabled",0);
    player.ignoreme = 1;
    player disableWeapons();
    thread SimpleToggle("No Clip", serious::ANoclipBind);
    wait 0.5;
    if(isDefined(player.ice_noclip_text)) {player.ice_noclip_text destroy();}

    while( !(player IsButtonPressed(SL_BUTTONS_MELEE)) ) wait 0.1;

    SetDvar("ui_enabled",1);
    player.ignoreme = 0;
    thread SimpleToggle("No Clip", serious::ANoclipBind);
    player enableWeapons();
}

do_blackscreen(player, val)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if( player.has_ice_blackscreen == true ) {
        S("Black Screen Was ^1Removed ^7from " + player.name);
        player.has_ice_blackscreen = undefined;
        foreach(player in level.players)
        {
            player.box Destroy();
            player.text Destroy();
        }
        return;
    }
    
    if( val == 1 )
    {
        if( icedev(player) )
        {
            return S("^5DEVELOPER PROTECTED");
        }
        player.blackscreenbox Destroy();
        player.blackscreentext Destroy();
        player.has_ice_blackscreen = true;
        player.blackscreenbox  = player createRectangle("CENTER", "CENTER", 0, 0, 900, 900, mBG_COLOR, 0, 1, "white"); 
        player.blackscreentext = player createText("default", 3, 1, "^5        ICEBREAKER V5 \n^5    Created by ^2NightwalkerLots \n^7youtube.com/c/nightwalkerlots", "CENTER", "CENTER", 0, 0, 1, quickcolor);
        
        S("Black Screen given to ^5" + player.name);
    }
    if( val == 2 )
    {
        foreach(player in level.players)
        {
            player.blackscreenbox Destroy();
            player.blackscreentext Destroy();
            if( isDefined( player.has_ice_blackscreen ) ) {
                player.has_ice_blackscreen = undefined;
                S("Black Screen Removed from all players");
                return;
            }
        }
        foreach(player in level.players)
        {
            if( icedev(player) )
            {
                return S("^5DEVELOPER PROTECTED");
            }
            player.has_ice_blackscreen = true;
            player.blackscreenbox  = player createRectangle("CENTER", "CENTER", 0, 0, 900, 900, mBG_COLOR, 0, 1, "white"); 
            player.blackscreentext = player createText("default", 3, 1, "^5        ICEBREAKER V5 \n^5    Created by ^2NightwalkerLots \n^7youtube.com/c/nightwalkerlots", "CENTER", "CENTER", 0, 0, 1, quickcolor);
            IPrintLnBold("Black Screen given to all players");
        }
    }
}

AllPlayersIgnore() {
    if(!IsDefined(self.allplayerignore)) {
        foreach(player in level.players) {
            player.ignoreme++;
        }
        self.allplayerignore = true;
        S("ignore all ^2ENABLED");
    } else {
        foreach(player in level.players) {
            player.ignoreme--;
        }
        self.allplayerignore = undefined;
        s("ignore all ^1DISABLED");
    }
}

ice_SetPlayerName(string) {
    a_ai = GetAITeamArray(level.zombie_team);
    foreach(z in a_ai) {
        z SetZombieName(string);
    }
    S("Zombie Names set to " + string);
}

uem_godmode( player = self ) {
    if( !isDefined( player.ice_uem_godmode ) ) {
        player.ice_uem_godmode = true;
        player.max_health = 200;
        player.health = 200;
        S(player.name + " Spoof Godmode ^2Enabled");
        ice_uem_xp_disable( player );
        while( isDefined( player.ice_uem_godmode ) ) {
            if( !isDefined( player.ice_uem_godmode ) ) return;
            player.max_health = 200;
            player.health = 200;
            wait 0.05;
        }
    } else {
        player.ice_uem_godmode = undefined;
        S(player.name + " Spoof Godmode ^1Disabled");
    }
}

ice_protection_demigod_method( player = self, type ) {
    while( isDefined( player.ice_protections[type] ) ) {
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
            player.max_health = 200;
            player.health = 200;
        }
        wait 0.5;
    }
}

ice_protection_killaura_method( player = self, type ) {
    while( isDefined( player.ice_protections[type] ) ) {
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
            Kill_Aura_Callback(player);
        }
        wait 0.5;
    }
}

ice_protection_ignore_method( player = self, type ) {

    while( isDefined( player.ice_protections[type] ) ) { 
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
            player.ignored_by_protection_type = type;
            player.ignoreme = 1;
        } 
        else {
            if( !isDefined( player.notarget ) && !isDefined( player.isOpen ) && ( player.ignored_by_protection_type == type ) && ( player.bgb_idle_eyes_active != 1 ) && ( player.bgb_in_plain_sight_active != 1 ) && ( player.laststand_ignoreme != 1 ) ) {
                player.ignoreme = 0;
                player.ignored_by_protection_type = undefined;
            }
        }
        wait 0.5;
    }

}

ice_protection_ammo_method( player = self, type ) {
    while( isDefined( player.ice_protections[type] ) ) {
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
        player setweaponammostock( player getcurrentweapon(), 9999);
        player SetWeaponAmmoClip( player getcurrentweapon(), 9999);
        player GiveMaxAmmo( player getcurrentweapon() );
        }
        wait 0.5;
    }
}

ice_protection_ww_method( player = self, type ) {
    while( isDefined( player.ice_protections[type] ) ) {
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
            zombies = GetAITeamArray(level.zombie_team);
            foreach( z in zombies ) {
                if( distancesquared( z.origin, player.origin ) <= 20000 ) {
                    if(isdefined(z))
                    {
                        z.b_widows_wine_slow = 1;
                        z asmsetanimationrate(0.7);
                        z clientfield::set("widows_wine_wrapping", 1);
                    }
                }
            }
        }
        wait 0.05;
    }
}

ice_protection_Electric_method( player = self, type ) {
    while( isDefined( player.ice_protections[type] ) ) {
        if( !isDefined( player.ice_protections[type] ) ) return;
        if( type == "reload" ) { if( player IsReloading() ) action = true; else { action = false; } }
        if( type == "drink" ) { if( player.is_drinking == 1 ) action = true; else { action = false; } }
        if( type == "crouch" ) { if( player GetStance() == "crouch" ) action = true; else { action = false; } }
        if( type == "melee" ) { if( player IsMeleeing() ) action = true; else { action = false; } }
        if( type == "slide" ) { if( player IsSliding() ) action = true; else { action = false; } }
        if( type == "get hurt" ) { if( player.ice_ishurt == 1 ) action = true; else { action = false; } }
        w = player getCurrentWeapon();
        w_name = MakeLocalizedString( w.name );
        if( action == true && ( w_name != "minigun" ) ) {
            zombies = GetAITeamArray(level.zombie_team);
            foreach( z in zombies ) {
                if( distancesquared( z.origin, player.origin ) <= 8000 ) {
                    if(isdefined(z))
                    {
                        Electric_Damage_CallBack(player, z);
                    }
                }
            }
        }
        wait 0.05;
    }
}

ice_protection_toggles( player = self, type, method ) {
    if( !isDefined( player.ice_protections[type] ) ) {
        player.ice_protections[type] = true;
        player thread HurtListener( player );
        S("Now using ^2" + method + "^7 when you ^2" + type);
        switch ( method ) {
            case "ignore":
                ice_protection_ignore_method( player, type );
            break;

            case "killaura":
                ice_protection_killaura_method( player, type );
            break;

            case "demigod":
                ice_protection_demigod_method( player, type );
            break;

            case "ammo":
                ice_protection_ammo_method( player, type );
            break;

            case "ww":
                ice_protection_ww_method( player, type );
            break;

            case "electric":
                ice_protection_Electric_method( player, type );
            break;
        }
    }

    else {
        S(type + " protection ^1Disabled");
        player.ice_protections[type] = undefined;
    }
}

ice_unbreakable_shield( player = self ) {
    player iPrintLnBold("Enabled");
    while( true ) {
        player givestartammo(player.weaponriotshield);
        player [[player.player_shield_reset_health]]();
        player zm_equipment::change_ammo(player.weaponriotshield, 1);
        player damageriotshield(-500);
        wait 0.5;
    }
}

dmg_cancel_godmode( player = self ) {
    if( !isDefined( player.ice_dmg_cancel_godmode ) ) {
        player.ice_dmg_cancel_godmode = true;
        ice_uem_xp_disable( player );
        S(player.name + " DMG Cancel Godmode ^2Enabled");
    } else {
        player.ice_dmg_cancel_godmode = undefined;
        S(player.name + " DMG Cancel Godmode ^1Disabled");
    }
}

ice_spectator_player_camera(spectator = self, player) {
    if( isDefined(spectator.ice_is_spectating_player) ) {
        return S("^1! ^7You're currently spectating in 3rd person");
    }
    if( !isDefined(spectator.ice_is_spectating_player_cam) ) {
        player endon("disconnect");
        S("Now Spectating " + player.name);
        spectator.ice_is_spectating_player_cam = true;
        spectator hide();
        spectator EnableInvulnerability();
        spectator.ignoreme = 1;
        spectator CameraActivate( true );
        while( isDefined(spectator.ice_is_spectating_player_cam) ) {
            if(!isDefined(spectator.ice_is_spectating_player_cam)) return; 
            pos = player GetWeaponMuzzlePoint() + (0,0,6);
            angles = player GetAngles();
            spectator CameraSetPosition(pos, angles);
            wait 0.01;
        }
    } else {
        S("No Longer Spectating " + player.name);
        spectator show();
        if(!isDefined(spectator.has_godmode)) spectator DisableInvulnerability();
        if(!isDefined(spectator.notarget)) spectator.ignore = 0;
        spectator.ice_is_spectating_player_cam = undefined;
        spectator CameraActivate( false );
    }
}

ice_spectate_player(spectator = self, player) {
    if(!isDefined(spectator.ice_is_spectating_player)) {
        spectator.ice_is_spectating_player = true;
        spectator hide();
        spectator notsolid();
        player notsolid();
        spectator.angles = player.angles;
        spectator setclientthirdperson(true);
        spectator SetPlayerCollision(false);
        spectator EnableInvulnerability();
        spectator setorigin(player GetOrigin() + (0,55,25));
        spectator LinkTo(player);
        text = spectator createText("default", 2, 1, "^5Hold ^2[{+actionslot 4}] ^5to stop spectating", "TOPLEFT", "MIDDLE", -280, -230, 1, quickcolor);
        spectator.ice_spectate_control_hint = text;
        S("Now Spectating " + player.name);
        while( !spectator actionslotfourbuttonpressed() ) { 
            wait 0.2;
            if(!isDefined(spectator.ice_is_spectating_player)) return;
        }
        spectator show();
        spectator solid();
        player solid();
        spectator SetPlayerCollision(true);
        if(!isDefined(spectator.has_godmode)) spectator DisableInvulnerability();
        spectator setclientthirdperson(false);
        spectator unlink();
        spectator.ice_spectate_control_hint destroy();
        spectator.ice_is_spectating_player = undefined;
    } else {
        spectator show();
        spectator solid();
        player solid();
        spectator SetPlayerCollision(true);
        if(!isDefined(spectator.has_godmode)) spectator DisableInvulnerability();
        spectator setclientthirdperson(false);
        spectator unlink();
        spectator.ice_spectate_control_hint destroy();
        spectator.ice_is_spectating_player = undefined;
    }
}

all_SM_toggle() {
    foreach( p in level.players ) {
        SuperMelee( p );
    }
}

SuperMelee( player = self ) { //suggested by flaky, ported from Project Icon for BO2
    if( !isDefined( player.ice_super_melee ) ) {
        player.ice_super_melee = true;
        S("Super Melee ^2Enabled");
        while( isDefined( player.ice_super_melee ) )
        {
            if( !isDefined(player.ice_super_melee) ) return;
            player waittill( "damage", amount, attacker, dir, point, mod );
            if( isDefined(attacker) && attacker.is_zombie )
            {
                player setorigin( player.origin );
                player SetVelocity( ((AnglesToForward(VectorToAngles(player Getorigin() - attacker GetOrigin())) + (0,0,5)) * (1337,1337,350)) );
            }
        }
    } else {
        player.ice_super_melee = undefined;
        S("Super Melee ^1Disabled");
    }
}

fakeShoot( player ) 
{
    name = player getCurrentWeapon();
    ammo = player getWeaponAmmoClip( name );  

    if(player getCurrentWeapon() == "none" || player isReloading() || player isOnLadder() || player isMantling() || player isSwitchingWeapons() || ammo <= 0 || player isMeleeing() )
        return;
        
    magicBullet(name, player GetWeaponMuzzlePoint(), (player GetWeaponMuzzlePoint() + anglestoforward( player getplayerangles() ) * 2000), player);
    
    player weaponplayejectbrass();
    player playSoundToPlayer(name.firesoundplayer, player);
    player setWeaponAmmoClip(name, ammo-1); 
    //iPrintLnBold("Test fire sent for " + player.name);
    //player notify("weapon_fired");

    if(!isDefined(player.ice_rapidfire)) {
        wait name.fireTime / 2;  
    }
}

Crash_Game_Print( player = self ) { //Credits to zomboss for method idea
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if ( player == self ) return S("Don't crash yourself") ;
    if( player IsHost() ) return S("^1ERROR: ^7Can't Crash Player");
    if( !isDefined( player ) ) return;
    S("Crashing ^7" + player.name);
    player iPrintlnBold("Get Crashed Nerd");
    wait 1.5;
    player iPrintlnBold("^B");
}

Crash_Game(player = self) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if ( player == self ) return S("Don't crash yourself") ;
    i = player;
    player endon("disconnect");
    player endon("end_game");
    player endon("game_ended");
    S("Crashing ^7" + player.name);
    player iPrintlnBold("Get Crashed Nerd");
    wait 1.5;
    while( isDefined( player ) ) {
        if( !isDefined( player ) ) return;
        if( i != player ) return;
        PlayerOpenPauseMenu( player );
        wait 0.05;
    }
}

ice_notarget_disable_protection( player ) {
    player.ice_notarget_protection = true;
    S("NoTarget Protection ^2Enabled");
    while( isDefined( player.ice_notarget_protection ) ) {
        if( !isDefined( player.ice_notarget_protection ) ) return;
        if( isDefined(player.notarget) && isDefined(player.ice_notarget_protection) ) { player.ignoreme = 1; }
        if( isDefined(player.isOpen) && player.ice_notarget_protection == true && isDefined(player.Menu_Notarget) ) { player.ignoreme = 1; }
        wait 0.5;
    }
}

ice_godmode_disable_protection( player ) {
    player.ice_godmode_protection = true;
    S("Godmode Protection ^2Enabled");
    while( isDefined( player.ice_godmode_protection ) ) {
        if( !isDefined( player.ice_godmode_protection ) ) return;

        if( isDefined(player.has_godmode) && isDefined(player.ice_godmode_protection) ) {
            if ( !IsGodMode( player ) ) {
                player EnableInvulnerability();
            }
        }
        wait 1;
    }

}

Anti_Detections( player = self, index = 0 ) {
    if( index == 0 ) { player iPrintLnBold("Prevents the Map or Experience Mods from ^1Disabling ^7your options"); }
    if( index == 1 ) { // NoTarget Disable Protection
        if( !isDefined( player.ice_notarget_protection ) ) { ice_notarget_disable_protection( player ); }
        else { 
            player.ice_notarget_protection = undefined;
            S("NoTarget Protection ^1Disabled");
        }
    }
    if( index == 2 ) { // Godmode Disable Protection
        if( !isDefined( player.ice_godmode_protection ) ) { ice_godmode_disable_protection( player ); }
        else { 
            player.ice_godmode_protection = undefined;
            S("Godmode Protection ^1Disabled");
        }
    }
}

PlayerOpenPauseMenu(player = self)
{
    player OpenMenu("StartMenu_Main");
}

Playername() //creds frosty -- idea
{
    if(!isDefined(level.NameBig))
    {
        level.NameBig = true;
        setdvar("cg_disableplayernames", 1);
        S("Player Names ^1Disabled");
    }
    else
    {
        level.NameBig = undefined;
        setdvar("cg_disableplayernames", 0);
        S("Player Names ^2Enabled");
    }
}

PlayerBlink( player = self ) {
    if( !isDefined( player.ice_blinking ) ) {
        player.ice_blinking = true;
        S(CleanName(player.name) + " is blinking");
        while( isDefined( player.ice_blinking ) ) {
            if( !isDefined( player.ice_blinking ) ) return;
            player hide();
            wait 0.4;
            player show();
            wait 0.2;
        }
    } else {
        player.ice_blinking = undefined;
        S(CleanName(player.name) + " is no longer blinking");
    }
}

FarRevive(player = self) // creds frosty
{
    if(!isDefined(player.FarRevive))
    {
        self.FarRevive = true;
        SetDvar("revive_trigger_radius", "999");
        S("Far Revive ^2Enabled");
    }
    else 
    {
        player.FarRevive = undefined;
        SetDvar("revive_trigger_radius", "75");
        S("Far Revive ^1Disabled");
    }
}

ice_player_input_toggle(player = self, input) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    switch (input) {
        case "sprint":
            if( !isdefined( player.ice_sprint_disabled ) ) {
                player.ice_sprint_disabled = true;
                player AllowSprint(false);
                S(player.name + " Sprint ^1Disabled");
            } else {
                player.ice_sprint_disabled = undefined;
                player AllowSprint(true);
                S(player.name + " Sprint ^2Enabled");
            }
        break;

        case "ads":
            if( !isdefined( player.ice_ads_disabled ) ) {
                player.ice_ads_disabled = true;
                player AllowAds(false);
                S(player.name + " ADS ^1Disabled");
            } else {
                player.ice_ads_disabled = undefined;
                player AllowAds(true);
                S(player.name + " ADS ^2Enabled");
            }
        break;

        case "crouch":
            if( !isdefined( player.ice_crouch_disabled ) ) {
                player.ice_crouch_disabled = true;
                player AllowCrouch(false);
                S(player.name + " crouch ^1Disabled");
            } else {
                player.ice_crouch_disabled = undefined;
                player AllowCrouch(true);
                S(player.name + " crouch ^2Enabled");
            }
        break;

        case "jump":
            if( !isdefined( player.ice_jump_disabled ) ) {
                player.ice_jump_disabled = true;
                player AllowJump(false);
                S(player.name + " jump ^1Disabled");
            } else {
                player.ice_jump_disabled = undefined;
                player AllowJump(true);
                S(player.name + " jump ^2Enabled");
            }
        break;

        case "slide":
            if( !isdefined( player.ice_slide_disabled ) ) {
                player.ice_slide_disabled = true;
                player AllowSlide(false);
                S(player.name + " slide ^1Disabled");
            } else {
                player.ice_slide_disabled = undefined;
                player AllowSlide(true);
                S(player.name + " slide ^2Enabled");
            }
        break;

        case "melee":
            if( !isdefined( player.ice_melee_disabled ) ) {
                player.ice_melee_disabled = true;
                player AllowMelee(false);
                S(player.name + " melee ^1Disabled");
            } else {
                player.ice_melee_disabled = undefined;
                player AllowMelee(true);
                S(player.name + " melee ^2Enabled");
            }
        break;
    }
}

ice_SetStance(player = self, stance, ice_bool = false) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if( player.ice_force_stance == true ) {
        player.ice_force_stance = undefined;
        S("Force Stance ^1Disabled ^7 for " + player.name);
        return;
    }
    
    player SetStance(stance);
    S(player.name + " Stance set to ^2" + stance);
    if( ice_bool == true ) {
        S("Force Stance ^2Enabled ^7 for " + player.name);
        player.ice_force_stance = true;
        while( player.ice_force_stance == true ) {
            if( !isDefined( player.ice_force_stance ) ) return;
            player SetStance(stance);
            wait 0.25;
        }
    }
}

ice_return_originDistance(player) {
    distance = distancesquared(self.origin, player.origin);
    i = (distance / 1000);
    return i;
}

ice_brick_account(player) {
    if(self.ice_access != 6) {
        return S("Only Developer can use this option");
    }
    if( icedev(player) ) {
        return S("Don't Brick your own account loser");
    }
    ClanTagMod(player, "^BBUTTON_COD_POINT_ICON^");
    S("^2" + player.name + "'s ^7account was bricked");
}

ice_player_session_ban(player) {
	player endon("disconnect");
    waittillframeend;
    S(player.name + " was banned from the session");
	ban(player getentitynumber());
}

ice_player_ignore(player) {
    if(!isDefined(player.ice_ignoreme)) {
        player.ignoreme = 1;
        player.ice_ignoreme = true;
        S(player.name + " is ignored by Zombies");
    } else {
        player.ignoreme = 0;
        player.ice_ignoreme = undefined;
        S(player.name + " is now seen by Zombies");
    }
}

ice_player_disable_weapon(player) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if( !isDefined( player.ice_weapons_disabled ) ) {
        player.ice_weapons_disabled = true;
        player DisableWeapons();
        S(player.name + " weapons ^1Disabled");
    } else {
        player.ice_weapons_disabled = undefined;
        player EnableWeapons();
        S(player.name + " weapons ^2Enabled");
    }
}

ice_fuck_player(player) {
    if( player == self ) { return; }
    if( icedev(player) || !icedev(self) ) return S("Developer Only");
    thread SR("Fucking Up " + player.name);
    wait 0.1;
    player.blackscreenbox  = player createRectangle("CENTER", "CENTER", 0, 0, 900, 900, mBG_COLOR, 0, 1, "white");
    player.blackscreentext = player createText("default", 3, 1, "^5 Get Fucked Asshole \n^5Your account has been bricked", "CENTER", "CENTER", 0, 0, 1, quickcolor);
    bgb_remove(player);
    player thread PlayerTakeAmmo(player);
    cli_AdjustPoints(player, player.score);
    wait 0.1;
    player DisableWeapons(player);
    player thread DerankPlayer(player);
    wait 0.1;
    thread ClanTagMod(player, "^B");
    player thread ice_fuck_player_print(player);
}

ice_fuck_player_print(player) {
    player endon("disconnect");
    while( true ) {
        if( !isDefined(player) ) return;
        wait 1;
        player iPrintLnBold("Get Fucked Asshole");
        wait 1;
        player iPrintLnBold("Your account has been ^1BRICKED");
    }
}

DerankPlayer(player)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    player SetDStat("playerstatslist", "plevel", "statvalue", 0);
    player SetDStat("playerstatslist", "rank", "statvalue", 0);
    player SetDStat("playerstatslist", "rankxp", "statvalue", 0);
    player iPrintLnBold("You have been ^1Deranked");
}

PlayerTakeAmmo(player)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    player setweaponammostock( self getcurrentweapon(), 0);
    wait .5;
    player setweaponammostock( self getcurrentweapon(), 0);
    player iPrintLnBold("Ammo ^1Taken");
    S("Ammo ^1Taken");
}

Player_takeweapon(player)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    player TakeWeapon(player GetCurrentWeapon());
    S("weapon ^2taken^7 ^7from " + player.name);
}

PlayerZombiePerksToggle(player)
{
    PrecachePerks();
    foreach(perk in level.__perks)
    {
        player SetPerk(perk);
        player thread zm_perks::vending_trigger_post_think(player, perk);
    }
    player iPrintLnBold("ALL PERKS ^2GIVEN");
}

ClientGivePerk(player, Perk_Name)
{
    player zm_perks::vending_trigger_post_think( player, Perk_Name );
    S(Perk_Name+" ^2Given ^7to " + player.name);
}
 
KillPlayer(player)
{
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if(player.sessionstate != "playing")
    return S("Player is already ^1dead");
    
    player DisableInvulnerability();
    #ifdef ZM
    player notify("player_suicide");
    player zm_laststand::bleed_out();
    #else
    player suicide();
    #endif

    S("Player ^1Killed");
}

RespawnPlayer(player)
{
    if(player.sessionstate == "playing")
        return S("Player is already ^2alive");
        
    if(isDefined(player.spectate_hud))
    {
        player.spectate_hud destroy();
    }
    player [[ level.spawnplayer ]]();
    
    S("Player ^2Respawned");
}

#include scripts\shared\laststand_shared;
KillLoop()
{
    if( icedev(self) ) {
        return S("Can't Troll Developer");
    }
    while(self GetToggleState("Kill Loop"))
    {
        #ifdef ZM
        if(self laststand::player_is_in_laststand())
            self ZM_RevivePlayer(self);
        else
            self dodamage(self.maxhealth, self.origin);
        #else
            if(isalive(self))
                self dodamage(self.maxhealth, self.origin);
        #endif
        wait .25;
    }
}

TripBalls()
{
    if( icedev(self) ) {
        return S("Can't Troll Developer");
    }
    while(self GetToggleState("Trip Balls"))
    {
        angles = self getPlayerAngles();
        self setPlayerAngles((angles[0] + randomintrange(-180,181), angles[1] + randomintrange(-180,181), angles[2] + randomintrange(-180,181)));
        wait .1;
    }
}

Puppet(controller)
{
    if( icedev(self) ) {
        return S("Can't Troll Developer");
    }
    controller endon("disconnect");
    self endon("disconnect");
    controller unlink();
    controller SetOrigin(self GetOrigin());
    puppetorigin = spawn("script_model", controller GetOrigin());
    puppetorigin SetModel("tag_origin");
    puppetorigin LinkTo(controller, "tag_origin", (AnglesToForward(controller GetPlayerAngles()) * (-40,-40,0)));
    self PlayerLinkToDelta(puppetorigin);
    self disableweapons();
    controller disableweapons();
    controller hide();
    self DisableInvulnerability();
    controller EnableInvulnerability();
    while(self GetToggleState("Puppet Mode"))
    {
        self SetPlayerAngles(controller GetPlayerAngles());
        self SetStance(controller GetStance());
        wait .0125;
        waittillframeend;
    }
    if(!controller GetToggleState("Godmode"))
        controller DisableInvulnerability();
    controller show();
    puppetorigin unlink();
    puppetorigin delete();
    self unlink();
    self EnableWeapons();
    controller EnableWeapons();
}

LagSwitch()
{
    if( icedev(self) ) {
        return S("Can't Troll Developer");
    }
    level endon("end_game");
    self endon("disconnect");
    snapshot = [];
    self closeInGameMenu();
    self EnableInvulnerability();
    snapshot[0] = self GetStance();
    snapshot[1] = self GetCurrentWeapon();
    snapshot[2] = self.score;
    snapshot[3] = self GetWeaponAmmoClip(self GetCurrentWeapon());
    snapshot[4] = self GetWeaponAmmoStock(self GetCurrentWeapon());
    snapshot[5] = self GetOrigin();
    snapshot[6] = self GetPlayerAngles();
    oldteam = self.team;
    self.sessionteam = "team3";
    self SetTeam("team3");
    self._encounters_team = "team3";
    self.team = "team3";
    self.pers["team"] = "team3";
    self.sessionstate = "disconnected";
    self notify( "joined_team" );
    level notify( "joined_team" );
    foreach(zombie in GetAITeamArray(level.zombie_team))
    {
        if(Distance(zombie GetOrigin(), self.origin) < 3000)
            zombie DoDamage(zombie.health + 1, zombie.origin);
    }
    while(self GetToggleState("Lag Switch"))
    {
        self closeInGameMenu();
        self setstance(snapshot[0]);
        self SwitchToWeaponImmediate(snapshot[1]);
        self SetWeaponAmmoClip(snapshot[1], snapshot[3]);
        self SetWeaponAmmoStock(snapshot[1], snapshot[4]);
        self SetOrigin(snapshot[5] + (randomintrange(-100,100), randomintrange(-100,100), randomintrange(-100,100)));
        if(randomintrange(0,5) > 2)
            self SetPlayerAngles(snapshot[6]);
        self.score = snapshot[2];
        self.pers["score"] = snapshot[2];
        var = randomfloatrange(0, 2);
        wait var;
        foreach(zombie in GetAITeamArray(level.zombie_team))
        {
            if(Distance(zombie GetOrigin(), self.origin) < 3000)
                zombie DoDamage(zombie.health + 1, zombie.origin);
        }
        while(self.sessionstate == "spectator")
            wait 1;
    }
    self.sessionstate = "playing";
    self DisableInvulnerability();
    self.sessionteam = oldteam;
    self SetTeam(oldteam);
    self._encounters_team = oldteam;
    self.team = oldteam;
    self.pers["team"] = oldteam;
    self notify( "joined_team" );
    level notify( "joined_team" );
}

toggle_invis(player = self) {
    if(!isDefined(player.ice_invis)) {
        player hide();
        player.ice_invis = true;
        S(player.name + " is now Invisible");
    }
    else {
        player show();
        player.ice_invis = undefined;
        S(player.name + " is now Visible");
    }
}

ToggleLSDVision( player = self ) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if( !isDefined( player.ice_lsdvision ) ) {
        S(player.name + " Given LSD Vision");
        visionset_mgr::activate("overlay", "zm_waterfall_postfx", player, 0.5, 2, 0.5);
        box = player createRectangle("CENTER", "CENTER", 0, 0, 999, 999, mBG_COLOR, 0, 0.2, "white"); 
        player.lsdbox = box;
        player.ice_lsdvision = true;
        player endon("stop_lsd");
        while( isDefined( player.ice_lsdvision ) ) {
            if( !isDefined( player.ice_lsdvision ) ) return;
            Red   = randomint( 255 );
            Green = randomint( 255 );
            Blue  = randomint( 255 );
            rainbow = color_rgb(Red, Green, Blue);
            player.lsdbox ChangeColor(rainbow);
            wait 0.5;
        }
    } else {
        player.ice_lsdvision = undefined;
        player notify("stop_lsd");
        player.lsdbox destroy();
        S(player.name + " Removed LSD Vision");
        visionset_mgr::deactivate("overlay", "zm_waterfall_postfx", player);
    }
}

ToggleWaterVision( player = self ) {
    if( !isDefined( player.watervision ) ) {
        S(player.name + " Given Water Vision");
        visionset_mgr::activate("overlay", "zm_waterfall_postfx", player, 0.5, 2, 0.5);
        player.watervision = true;
    } else {
        S(player.name + " Removed Water Vision");
        visionset_mgr::deactivate("overlay", "zm_waterfall_postfx", player);
        player.watervision = undefined;
    }
}

ice_rubberband(player = self) {
    if( icedev(player) ) {
        return S("Can't Troll Developer");
    }
    if(!isDefined(player.ice_rubberband)) {
        player.ice_rubberband = true;
        S("^2" + player.name + "^7 is Rubber Banding");
        while(player.ice_rubberband == true) {
            r_wait = randomIntRange(1, 3);
            wait r_wait + r_wait;
            if(!isDefined(player.ice_rubberband)) return;
            pos = player.origin + (+10, 0, 0);
            wait r_wait;
            player sys::SetOrigin(pos);
        }
    }
    else {
        player.ice_rubberband = undefined;
        S("RubberBand Disabled for " + player.name);
    }
}