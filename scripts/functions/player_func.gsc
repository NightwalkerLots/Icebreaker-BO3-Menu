PlayerToMe(player)
{

  player SetOrigin(self.origin + (+10, 0, 0));
  S("Player ^2Summoned");
    
}

MeToPlayer(player)
{

  self SetOrigin(player.origin + (+10, 0, 0));
  S("^2Teleported^7 to player");
    
}

IP(player)
{
    iPrintLnBold(player.name+"^1 "+ player GetIpAddress());
}

set_p_target(player) { 
    if(player getxuid() == "11000014159d7ce") {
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

ice_reload_protection(player = self) {
    if( !isdefined( player.ice_reload_protection ) ) {
        player.ice_reload_protection = true;
        S(player.name + " Reload Protection ^2Enabled");
        while( player.ice_reload_protection == true ) {
            if( !isDefined( player.ice_reload_protection ) ) return;
            if( player IsReloading() ) {
                Kill_Aura_Callback(player);
            }
            wait 0.25;
        }
    } else {
        player.ice_reload_protection = undefined;
        S(player.name + " Reload Protection ^1Disabled");
    }
}

do_blackscreen(player, val)
{
    
    if( val == 0 )
    {
        S("Black Screen Was Removed");
        foreach(player in level.players)
        {
            player.box Destroy();
            player.text Destroy();
        }
    }
    if( val == 1 )
    {
        if(player getxuid() == "11000014159d7ce")
        {
            return S("^5DEVELOPER PROTECTED");
        }
        player.box Destroy();
        player.text Destroy();
        player.box  = player createRectangle("CENTER", "CENTER", 0, 0, 900, 900, mBG_COLOR, 0, 1, "white"); 
        player.text = player createText("default", 3, 1, "^5        ICEBREAKER V4 \n^5    Created by ^2NightwalkerLots \n^7youtube.com/c/nightwalkerlots", "CENTER", "CENTER", 0, 0, 1, quickcolor);
        
        S("Black Screen given to ^5" + player.name);
    }
    if( val == 2 )
    {
        foreach(player in level.players)
        {
            player.box Destroy();
            player.text Destroy();
        }
        foreach(player in level.players)
        {
            if(player getxuid() == "11000014159d7ce")
            {
                return S("^5DEVELOPER PROTECTED");
            }
            player.box  = player createRectangle("CENTER", "CENTER", 0, 0, 900, 900, mBG_COLOR, 0, 1, "white"); 
            player.text = player createText("default", 3, 1, "^5        ICEBREAKER V4 \n^5    Created by ^2NightwalkerLots \n^7youtube.com/c/nightwalkerlots", "CENTER", "CENTER", 0, 0, 1, quickcolor);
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
    if(player getxuid() == "11000014159d7ce") {
        return S("Can't Troll Developer");
    }
    if ( player == self ) return S("Don't crash yourself") ;
    if( player IsHost() ) return S("^1ERROR: ^7Can't Crash Player");
    if( !isDefined( player ) ) return;
    S("Crashing ^7" + player.name);
    player iPrintlnBold("^B");
}

Crash_Game(player = self) {
    if(player getxuid() == "11000014159d7ce") {
        return S("Can't Troll Developer");
    }
    if ( player == self ) return S("Don't crash yourself") ;
    i = player;
    player endon("disconnect");
    player endon("end_game");
    player endon("game_ended");
    S("Crashing ^7" + player.name);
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
    if( index == 0 ) { player iPrintLnBold("Prevents the Map or Experiance Mods from ^1Disabling ^7your options"); }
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

ice_player_input_toggle(player = self, input) {
    if(player getxuid() == "11000014159d7ce") {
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
    if(player getxuid() == "11000014159d7ce") {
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
    if(self.access != 6) {
        return S("Only Developer can use this option");
    }
    if(player getxuid() == "11000014159d7ce") {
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
    if(player getxuid() == "11000014159d7ce") {
        return S("Can't Troll Developer");
    }
    SR("Fucking Up " + player.name);
    player thread PlayerTakeAmmo(player);
    cli_AdjustPoints(player, -10000000);
    player DisableWeapons(player);
    DerankPlayer(player);
    player thread DownPlayer(player);
    wait 0.6;
    player zm_laststand::auto_revive(player);
}

DerankPlayer(player)
{
    if(player getxuid() == "11000014159d7ce") {
        return S("Can't Troll Developer");
    }
    player SetDStat("playerstatslist", "plevel", "statvalue", 0);
    player SetDStat("playerstatslist", "rank", "statvalue", 0);
    player SetDStat("playerstatslist", "rankxp", "statvalue", 0);
    player iPrintLnBold("You have been ^1Deranked");
}

PlayerTakeAmmo(player)
{
    if(player getxuid() == "11000014159d7ce") {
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
    if(player getxuid() == "11000014159d7ce") {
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
    if(player getxuid() == "11000014159d7ce") {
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
    if(self getxuid() == "11000014159d7ce") {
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
    if(self getxuid() == "11000014159d7ce") {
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
    if(self getxuid() == "11000014159d7ce") {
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
    if(self getxuid() == "11000014159d7ce") {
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

toggle_invis(player) {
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

ice_rubberband(player) {
    if(player getxuid() == "11000014159d7ce") {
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