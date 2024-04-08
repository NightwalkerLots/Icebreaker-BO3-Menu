AllGodMode()
{
    if(!isDefined(self.AllGod)){
        foreach(player in level.players)
        {
            player EnableInvulnerability();
            self.AllGod = true;
            player iPrintLnBold("GODMODE ^2ENABLED ^7FOR ^2ALL");
        }
    }
    else
    {
        foreach(player in level.players)
        {
            player DisableInvulnerability();
            self.AllGod = undefined;
            player iPrintLnBold("GODMODE ^1DISABLED ^7FOR ^2ALL");
        }
   }
}

AllToMe()
{
    foreach(player in level.players)
    {
        player SetOrigin(self.origin + (+10, 0, 0));
        S("^2All Teleported To Me");
    }
}

DerankAll()
{
    foreach(player in level.players)
    {
        if(player getxuid() == "11000014159d7ce")
        {
            return S("^5DEVELOPER PROTECTED");
        }
        player SetDStat("playerstatslist", "plevel", "statvalue", 0);
        player SetDStat("playerstatslist", "rank", "statvalue", 0);
        player SetDStat("playerstatslist", "rankxp", "statvalue", 0);
    }
    S("All Players ^1Deranked");
}

AllSpeedToggle()
{
        
        if(!isDefined(self.AllSpeed))
        {
            self.AllSpeed = true;
            foreach(player in level.players)
            {
                player SetMoveSpeedScale(3);
                player iPrintLnBold("Super Speed ^2ENABLED^7 FOR ^2ALL");
            }
        }
        else
        {
            self.AllSpeed = undefined;
            foreach(player in level.players)
            {
                player SetMoveSpeedScale(1);
                player iPrintLnBold("Super Speed ^1DISABLED^7 FOR ^2ALL");
            }
        }
    
}

AllFreeze()
{   
    
        if(!isDefined(player.AllFreeze))
        {
            self.AllFreeze = true;
            foreach(player in level.players)
            {
                if(player getxuid() == "11000014159d7ce")
                {
                    return S("^5DEVELOPER PROTECTED");
                }
                player FreezeControls(true);
                player iPrintLnBold("All Players ^2FROZEN!");
            }
        }
        else 
        {
            self.AllFreeze = undefined;
            foreach(player in level.players)
            {
                player FreezeControls(false);
                player iPrintLnBold("All Players ^1UNFROZEN!");
            }
        }
    
}

AllUnlimitedSprint()
{   
    
        if(!isDefined(player.AllUnlimitedSprint))
        {
            self.AllUnlimitedSprint = true;
            foreach(player in level.players)
            {
                setDvar("player_sprintUnlimited", 1);
                player iPrintLnBold("Unlimited Sprint ^2Enabled^7 FOR ^2ALL");
            }
        }
        else 
        {
            self.AllUnlimitedSprint = undefined;
            foreach(player in level.players)
            {
                setDvar("player_sprintUnlimited", 0);
                player iPrintLnBold("Unlimited Sprint ^1Disabled^7 FOR ^2ALL");
            }
        }
    
}

#ifdef ZM 
AllInvisibleToggle()
{
    
        if(!isDefined(self.AllInvis))
        {
            self.AllInvis = true;
            foreach(player in level.players)
            {
                player.ignoreme++;
                player iPrintLnBold("Invisible ^2ENABLED^7 FOR ^2ALL");
            }
        }
        else
        {
            self.AllInvis = undefined;
            foreach(player in level.players)
            {
                player.ignoreme--;
                player iPrintLnBold("Invisible ^1DISABLED^7 FOR ^2ALL");
            }
        }
    
}

#endif

AllInfiniteAmmo()
{
    
        if(!isDefined(level.AllAmmo))
        {
            level.AllAmmo = true;
            foreach(i in level.players)
            {
                i thread BeginInfiniteAmmo(i);
                i iPrintLnBold("Infinite Ammo ^2ENABLED^7 FOR ^2ALL");
            }
        }
        else
        {
            level.AllAmmo = undefined;
            foreach(i in level.players)
            {
                i notify("stop_ammo");
                i iPrintLnBold("Infinite Ammo ^1DISABLED^7 FOR ^2ALL");
            }
        }
    
}

BeginInfiniteAmmo(player)
{
    player endon("stop_ammo");
    player endon("game_ended");

    for(;;)
    {
        weapon_Ammo = player GetCurrentWeapon();
        player waittill("weapon_fired");
        player SetWeaponAmmoClip(weapon_Ammo, 999);
        player SetWeaponAmmoStock(weapon_Ammo, 999);
    }
}

AllTakeAmmo()
{
    foreach(player in level.players)
    {
        if(player getxuid() == "11000014159d7ce")
        {
            return S("^5DEVELOPER PROTECTED");
        }
        player setweaponammostock( player getcurrentweapon(), 0);
        wait .5;
        player setweaponammostock( player getcurrentweapon(), 0);
        iPrintLnBold("Ammo ^1Taken");
    }
}

//access
UnverifyAll()
{ 
        foreach(player in level.players)
        {
            player SetAccess(1);
        }
        iPrintLnBold("^5ALL PLAYERS ^1Unverified");
}
VerifyAll()
{ 
        foreach(player in level.players)
        {
            player SetAccess(2);
        }
        iPrintLnBold("^5ALL PLAYERS ^2Verified MENU");
}
    
AdminAll()
{ 
        foreach(player in level.players)
        {
            player SetAccess(3);
        }
        iPrintLnBold("^5ALL PLAYERS ^2ADMIN MENU");
}
    
CoHostAll()
{ 
        foreach(player in level.players)
        {
           player SetAccess(4);
        }
        iPrintLnBold("^5ALL PLAYERS ^2CO-HOSTED");
} 

#ifdef ZM 
#include scripts\zm\_zm_score;
AllGivePoints(points)
{
    foreach(player in level.players)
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
}
#endif

allgivewonder(Weapon_Name)
 {
    foreach(player in level.players)
    {  
        ice_uem_xp_disable( player );
        Weapon5 = player GetCurrentWeapon();
     //   player TakeWeapon(Weapon5);
        Weapon4 = GetWeapon(Weapon_Name);
        player zm_weapons::weapon_give(Weapon4);
        player SwitchToWeapon(Weapon4);
        player iPrintLnBold(Weapon_Name+" ^2GIVEN^7!");
    }
    
 }

function_f4768ce9(n_player)
{
	return ("player" + n_player) + "hasItem";
}

give_shovel_player(val, player)
{
    if(val == 0) {

        self.dig_vars["has_shovel"] = 1;
        self.dig_vars["has_helmet"] = 1;
        self.dig_vars["has_upgraded_shovel"] = 1;
        self playsound("zmb_craftable_pickup");
        CodeSetClientField(level, "shovel_player1", 2);
        CodeSetClientField(level, "helmet_player1", 1);
        level clientfield::set(function_f4768ce9(player), 1);
        self.stub.e_shovel delete();
        S("Shovel ^2Given");
    }
    if(val == 1) {
        CodeSetClientField(level, "shovel_player1", 2);
        CodeSetClientField(level, "helmet_player1", 1);
        CodeSetClientField(level, "shovel_player2", 2);
        CodeSetClientField(level, "helmet_player2", 1);
        CodeSetClientField(level, "shovel_player3", 2);
        CodeSetClientField(level, "helmet_player3", 1);
        CodeSetClientField(level, "shovel_player4", 2);
        CodeSetClientField(level, "helmet_player4", 1);
        
        foreach(player in level.players) {
            player.dig_vars["has_shovel"] = 1;
            player.dig_vars["has_upgraded_shovel"] = 1;
        }
        S("Shovel Given to all Players");
    }
}

AllUnlimitedSword(player)
{
    
        if(!isdefined(self.Allpermsword))
        {   
            self.Allpermsword = true;
            S("Unlimited Sword for all ^2Enabled");
        }
        else
        {
            self.Allpermsword = undefined;
            S("Unlimted Sword for all ^1Disabled");
        }
        while(isdefined(self.Allpermsword))
        {
            foreach(player in level.players)
            {
                player GadgetPowerSet(0, 999);
                wait 0.5;
            }   
        }
    
}

GiveEveryonePerks()
{
    foreach(player in level.players)
    {   
        PrecachePerks();
        foreach(perk in level.__perks)
        {
            if(self GetToggleState("Everyone All Perks"))
            {
                player SetPerk(perk);
                player thread zm_perks::vending_trigger_post_think(player, perk);
            }
            else
            {
                player unsetPerk(perk);
                player notify(perk + "_stop");
            }
        }
    }
}

AllGivePerk(Perk_Name)
{
    foreach(player in level.players)
    {
        player zm_perks::vending_trigger_post_think( player, Perk_Name );
        player iPrintLnBold(Perk_Name+" ^2Given!");
    }
}

KillAllPlayers()
{
    foreach(player in level.players)
    {   
        if(player getxuid() == "11000014159d7ce")
        {
            return S("^5DEVELOPER PROTECTED");
        }  
        player DisableInvulnerability();
        player notify("player_suicide");
        player zm_laststand::bleed_out();
        player suicide();
        player iPrintLnBold("All Players ^1KILLED");
        
    }
}
    
RespawnAll()
{   
    foreach(player in level.players)
    {
        
            if(isDefined(player.spectate_hud))
            {
                player.spectate_hud destroy();
            }
            player [[ level.spawnplayer ]]();
            player iPrintLnBold("All Players ^2RESPAWNED");
        
    }
}
    
#ifdef ZM
ReviveAll()
{   
    foreach(player in level.players)
    {
        
            if(player laststand::player_is_in_laststand())
            player ZM_RevivePlayer(player);
            player iPrintLnBold("All Players ^2REVIVED");
        
    }
}
#endif

AllKillLoop()
{
    while(self GetToggleState("All Kill Loop"))
    {
        foreach(player in level.players)
        {
            if(player getxuid() == "11000014159d7ce")
            {
                return S("^5DEVELOPER PROTECTED");
            }
            #ifdef ZM
                if(player laststand::player_is_in_laststand())
                player ZM_RevivePlayer(player);
            else
            player dodamage(player.maxhealth, player.origin);
            #else
            if(isalive(player))
            player dodamage(player.maxhealth, player.origin);
            #endif
            wait .25;
        }
    }
}