#ifdef ZM
    #include scripts\zm\_zm_weapons;
    #include scripts\zm\_util;
    #include scripts\zm\_zm_audio;
    #include scripts\zm\_zm_score;
    #include scripts\zm\_zm_utility;
    #include scripts\shared\array_shared;
    #include scripts\shared\callbacks_shared;
    #include scripts\shared\system_shared;
#endif
#ifdef MP
    #include scripts\shared\weapons_shared;
    #include scripts\shared\array_shared;
#endif

#define aat_perc = self.aat_perc;
#define aat_ent = self.aat_ent;
#define aat_glob = self.aat_glob;
#define aat_at = self.aat_at;

award_weapon(weapon)
{
    ice_uem_xp_disable( self );
    //self TakeWeapon(self getcurrentweapon());
    self zm_weapons::weapon_give(weapon, 0);
    //self TakeWeapon(self getcurrentweapon());
    //self GiveWeapon(weapon);
    self givemaxammo(weapon);
    self switchtoweapon(weapon);
    S("Weapon ^2Given^7!  " + weapon.name);
}

ice_custom_damage(player = self, value, mode = 0) {
    if(mode == 0) { //hard damage
        if( value == 0 ) {
            player.ice_custom_weapon_damage = undefined;
            S("Damage set back to Default");
            return;
        }
        player.ice_custom_weapon_damage = value;
        ice_uem_xp_disable(player);
        S("Damage was set to " + value + " for ^2" + player.name);
    } 
    if(mode == 1) { //damage multiplier (global)
        if(value == 0) {
            level.ice_custom_weapon_damage_multiplier = undefined;
            S("Global Damage Multipler Set to Default");
            return;
        }
        level.ice_custom_weapon_damage_multiplier = value;
        S("Global Damage Multipler Set to " + value);
    }
}

ReturnCurrentWeapon(SavedAlias, dvarname) {
    w = self GetCurrentWeapon();
    SetDvar("ice_starter_pistol_cached", 1);
    thread ice_CrossGameCache( SavedAlias, dvarname, w.rootweapon.name);
    wait 3;
    S("You will spawn with this weapon next game");
}

Print_Current_Tactical(player = self) {
    nade = player zm_utility::get_player_tactical_grenade();
    S(nade.name);
}

RetrieveCachedWeapon(player) {
    //w = player GetCurrentWeapon();
    //player takeWeapon(w);
    //wait 0.025;
    //camo = randomInt(138);
    //New_Weapon_Index = GetWeapon( GetDvarString("ice_starter_pistol") );
    //player GiveWeapon(New_Weapon_Index, player CalcWeaponOptions(camo, 0, 0), 0);
    //player switchToWeapon(New_Weapon_Index);
    //thread RefilAmmo(player);
    DoDevLoadOut(player, 1);
    SR("Giving Starter Config Weapon...");
}

GetWeapAttachments( weapname )
{
    attachments = [];
    split = strtok(weapname, "+");
    for(i=1;i<split.size;i++)
        attachments[attachments.size] = split[i];
    return attachments;
}

ice_give_all_attachments(player = self) {
    player freezeControls(false);
    w = player GetCurrentWeapon();
    attachment_array = [];
    attachments = [ "reddot", "fmj", "damage", "fastreload", "stalker", "extclip", "suppressed", "grip", "rf", "steadyaim", "quickdraw", "extbarrel" ];
    camo = randomInt(138);
    foreach( id in attachments ) {
        if( !IsInArray(w.supportedAttachments, id) ) continue;
        //if( WeaponHasAttachment(w, id) ) continue;
        if( attachment_array.size >= 8 ) continue;
        array::add( attachment_array, id, 0 );
    }
    New_Weapon_Index = GetWeapon( w.rootweapon.name, attachment_array );
    if(New_Weapon_Index == undefined) { return; }
    player takeWeapon(w);
    player GiveWeapon(New_Weapon_Index, player CalcWeaponOptions(camo, 0, 0), 0);
    player switchToWeapon(New_Weapon_Index);
    SR("Giving All Attachments");
}

DoDevLoadOut(player = self, val = 0) {
    player freezeControls(false);
    w = player GetCurrentWeapon();
    if(val == 1) { w = GetWeapon( GetDvarString("ice_starter_pistol") ); }
    weapon_index = w.rootweapon.name;
    attachment_array = [];
    attachments = [ "suppressed", "damage", "reddot", "extbarrel", "extclip", "fmj", "grip", "quickdraw", "steadyaim" ];
    camo = 124;
    
    foreach( id in attachments ) {
        if( !IsInArray(w.supportedAttachments, id) ) continue;
        //if( WeaponHasAttachment(w, id) ) continue;
        if( attachment_array.size >= 8 ) continue;
        array::add( attachment_array, id, 0 );
    }

    New_Weapon_Index = GetWeapon( weapon_index, attachment_array );
    player takeWeapon( player GetCurrentWeapon() );
    player GiveWeapon(New_Weapon_Index, player CalcWeaponOptions(camo, 0, 0), 0);
    player switchToWeapon(New_Weapon_Index);
    S("Developer's Loadout ^2Given");
}

Add_Weapon_Attachment(player = self, id) {
    w = self GetCurrentWeapon();
    i = MakeLocalizedString(w.name);
    attachments = GetWeapAttachments( i );
    scopes = [ "reddot", "reflex", "acog", "dualoptic", "ir", "holo" ];
    camo = randomInt(138);
    if( !IsInArray(w.supportedAttachments, id) ) return S("Weapon does not Support Attachment");
    if( WeaponHasAttachment(w, id) ) return S("Weapon already has Attachment");
    if( IsInArray(scopes, id) ) {
        foreach( s in scopes ) {
            attachments = removeFromArray( attachments, s );
        }
    }
    array::add( attachments, id, 0 );
    New_Weapon_Index = GetWeapon( w.rootweapon.name, attachments );
    player takeWeapon(w);
    player GiveWeapon(New_Weapon_Index, player CalcWeaponOptions(camo, 0, 0), 0);
    player switchToWeapon(New_Weapon_Index);
    S("Added " + id + " To Weapon");
}

ice_do_fireworks_summon_callback(player = self, weapon = "ray_gun", victim = self, smeansofdeath) {
    if( smeansofdeath == "MOD_UNKNOWN" ||smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE" ) return;
    //needs to avoid double trigger or will crash
    weapon_index = GetWeapon(weapon);
    victim zm_aat_fire_works::fire_works_summon(player, weapon_index);
}

ice_enable_firework_damage(player = self) {
    if( !isDefined(player.ice_firework_damage) ) {
        player.ice_firework_damage = true;
        ice_uem_xp_disable(player);
        S("Firework Damage ^2Enabled ^7for " + player.name);
    } else {
        player.ice_firework_damage = undefined;
        S("Firework Damage ^1Disabled ^7for " + player.name);
    }
}

ice_set_beacon_fx(fx) {
    level.ice_beacon_fx_type = level._effect[fx];
    S(fx + " ^2Applied");
}

ice_set_beacon_model( m ) {
    model = MakeLocalizedString(m);
    if( isDefined( level.mdl_beacon ) ) {
        level.mdl_beacon SetModel( model );
        level.ice_beacon_model = model;
        S("Beacon Model set to " + model);
    }
}

ice_spawn_killaura_beacon(summoner = self) {
    if( !isDefined(summoner.ice_has_killaura_beacon) ) {
        if( !isDefined( level.ice_beacon_fx_type ) ) { level.ice_beacon_fx_type = level._effect["tesla_shock"]; }
        if( !isDefined( level.ice_beacon_model ) ) { level.ice_beacon_model = "tag_origin"; }
        summoner.ice_has_killaura_beacon = true;
        s_pos = summoner.origin + vectorscale((0, 0, 1), 20); 
        mdl_beacon = modelSpawner(s_pos, level.ice_beacon_model, summoner.angles);
        level.mdl_beacon = mdl_beacon;
        ice_uem_xp_disable(summoner);
        S("KillAura Beacon ^2Spawned");

        while ( summoner.ice_has_killaura_beacon == true ) {
            if( !isDefined(summoner.ice_has_killaura_beacon) ) return;
            if( mdl_beacon.trigger.ice_is_triggered == true ) {
                mdl_beacon.trigger.ice_is_triggered = undefined;
                ice_spawn_killaura_beacon();
                return;
            }
            //ice_playfx("tesla_shock", level.mdl_beacon);
            effect = PlayFXOnTag( level.ice_beacon_fx_type, level.mdl_beacon, "tag_origin" );
            triggerFx( effect );
            Kill_Aura_Callback(level.mdl_beacon);
            wait 0.5;
        }
    } else {
        summoner.ice_has_killaura_beacon = undefined;
        mdl_beacon.trigger setHintString("");
        mdl_beacon.trigger delete();
        level.mdl_beacon delete();
        S("KillAura Beacon ^1Removed");
    }
    
}

ice_toggle_fireworks_turret(summoner = self, weapon = "ray_gun") {
    if( !isDefined( summoner.ice_fireworks_turret ) ) {
        weapon_index = GetWeapon(weapon);
        s_pos = summoner.origin;
        v_firing_pos = s_pos + vectorscale((0, 0, 1), 56);
        v_start_yaw = vectortoangles(v_firing_pos - s_pos);
        v_start_yaw = (0, v_start_yaw[1], 0);
        mdl_weapon = zm_utility::spawn_weapon_model(weapon_index, undefined, s_pos, v_start_yaw);
        mdl_weapon.owner = summoner;
        mdl_weapon.b_aat_fire_works_weapon = 1;
        mdl_weapon.allow_zombie_to_target_ai = 1;
        mdl_weapon thread clientfield::set("zm_aat_fire_works", 1);
        mdl_weapon moveto(v_firing_pos, 0.5);
        summoner.ice_fireworks_turret = mdl_weapon;
        wait 0.025;
        S("Firworks Turret ^2Summoned");
        while(1)
        {
            if( !isDefined( summoner.ice_fireworks_turret ) ) {
                mdl_weapon thread clientfield::set("zm_aat_fire_works", 0);
                mdl_weapon delete();
                return;
            }
            zombie = mdl_weapon zm_aat_fire_works::zm_aat_fire_works_get_target();
            if(!isdefined(zombie))
            {
                v_curr_yaw = (0, randomintrange(0, 360), 0);
                v_target_pos = mdl_weapon.origin + vectorscale(anglestoforward(v_curr_yaw), 40);
            }
            else
            {
                v_target_pos = zombie getcentroid();
            }
            mdl_weapon.angles = vectortoangles(v_target_pos - mdl_weapon.origin);
            v_flash_pos = mdl_weapon gettagorigin("tag_flash");
            mdl_weapon dontinterpolate();
            magicbullet(weapon_index, v_flash_pos, v_target_pos, mdl_weapon);
            util::wait_network_frame();
            wait 0.025;
        }
    } else {
        summoner.ice_fireworks_turret clientfield::set("zm_aat_fire_works", 0);
        wait 0.025;
        summoner.ice_fireworks_turret delete();
        summoner.ice_fireworks_turret = undefined;
        S("Fireworks Turret ^1Disabled");
    }
}

award_weapon_other(weapon, player, takeweapon = true)
{
    ice_uem_xp_disable( player );
    if( takeweapon ) { 
        player FreezeControls(false);
        player TakeWeapon(self getcurrentweapon()); 
    }
    player zm_weapons::weapon_give(weapon, 0);
    player switchtoweapon(weapon);
    player givemaxammo(weapon);
    S("Weapon ^2Given^7! ^7to " + player.name);
}

WeaponPackMultiplier( param ) { //adding weapon damage is triggered via event listener `ice_PurchaseListener()`
    switch (param) {
        case "Enable":
            if( !isDefined(level.ice_host_notivs) ) {
                thread ToggleHostNotivs();
            }
            level.frost_multi_pap = true;
            S("Multi PaP adds Damage + 1.5 Each");
        break;

        case "Disable":
            level.frost_multi_pap = undefined;
            S("Multi PaP Damage ^1Disabled");
        break;

        case "Print":
            get_weap = self getCurrentWeapon();
            if( !isDefined(self.frost_weapon_mult[get_weap.name]) ) mult = 0;
            else mult = MakeLocalizedString(self.frost_weapon_mult[get_weap.name]);
            self iPrintLnBold(mult);
        break;

        case "Cheat Add":
            get_weap = self getCurrentWeapon();
            weapon_name = get_weap.name;

            if( !isDefined(self.frost_weapon_mult)) self.frost_weapon_mult = [];
            if( !isDefined( self.frost_weapon_mult[weapon_name] ) ) {
                self.frost_weapon_mult[weapon_name] = Float(1.5);
                first = true;
            }

            if(!is_true(first)) self.frost_weapon_mult[weapon_name] = self.frost_weapon_mult[weapon_name] + Float(1.5);
            mult = MakeLocalizedString(self.frost_weapon_mult[weapon_name]);
            self iPrintLnBold("Weapon damage multiplier is now x" + mult);
        break;
    }
}


toggleRicochetBullets()
{
    if( !isDefined( self.ricochetBullet ) )
    {
        self endon("stop_ricochet");
        self.ricochetBullet = true;
        S("Ricochet Bullets ^2Enabled");
        while( isDefined( self.ricochetBullet ) )  
        { 
            self waittill("weapon_fired"); 
            self ricochetBullets( 5 );
        } 
    }
    else 
    {
        self.ricochetBullet = undefined;
        self notify("stop_ricochet");
        S("Ricochet Bullets ^1Disabled");
    }
}

ricochetBullets( times = 1, weapon = self getCurrentWeapon() )
{ 
    incident = anglestoforward( self getplayerangles() ); 
    trace = bullettrace(self getEye(), self getEye() + incident*100000, 0, self); 
    reflection = incident - (2 * trace["normal"] * vectorDot( incident, trace["normal"] )); 
    magicbullet( weapon, trace["position"], trace["position"] + (reflection*100000) ); 
    wait .1; 
    for(i=0;i<times;i++) 
    { 
        trace = bullettrace( trace["position"], trace["position"] + (reflection*100000), 0, self ); 
        incident = reflection; 
        reflection = incident - (2 * trace["normal"] * vectorDot( incident, trace["normal"] )); 
        magicbullet(weapon, trace["position"], trace["position"] + ( reflection*100000 )); 
        wait .1;
    } 
}

ice_shoot_grenades(player) {
    if(!isDefined(player.ice_grenade_bullets)) {
        player.ice_grenade_bullets = true;
        S("Grenade Bullets ^2Enabled");
        while(player.ice_grenade_bullets == true) {
            if(!isDefined(player.ice_grenade_bullets)) return;
            name = player getCurrentWeapon();
            player waittill("weapon_fired");
            v_facing = anglestoforward(player.angles);
            player MagicGrenadeType(level.var_77eb3698, player GetEye(), v_facing * 2000 , 0.5);
        }
    } else {
        player.ice_grenade_bullets = undefined;
        S("Grenade Bullets ^1Disabled");
    }
}

ice_shoot_ww_grenades(player) {
    if(!isDefined(player.ice_wwgrenade_bullets)) {
        player.ice_wwgrenade_bullets = true;
        S("WW Grenade Bullets ^2Enabled");
        while(player.ice_wwgrenade_bullets == true) {
            if(!isDefined(player.ice_wwgrenade_bullets)) return;
            name = player getCurrentWeapon();
            player waittill("weapon_fired");
            v_facing = anglestoforward(player.angles);
            player MagicGrenadeType(level.w_widows_wine_grenade, player GetEye(), v_facing * 2000 , 0.5);
        }
    } else {
        player.ice_wwgrenade_bullets = undefined;
        S("WW Grenade Bullets ^1Disabled");
    }
}

SetProjectiles(i, val, val2)
{
    if(val == 0) // do type
    {
        self.gamevars["magicbullet"] = false;
        if(!isDefined(self.gamevars["magicbullet"]) || self.gamevars["magicbullet"] == false)
        {
            self.gamevars["magicbullet"] = true;
            S(val2 + " ^2ON");
            while(self.gamevars["magicbullet"])
            {
                self waittill( "weapon_fired" );
                if(self.gamevars["magicbullet"] == false)
                    continue;
                MagicBullet( GetWeapon( i ), self GetEye(), BulletTrace(self GetEye(), self GetEye() + AnglesToForward(self GetPlayerAngles()) * 100000, false, self)["position"], self);
                wait .025;
            }
        }
    }
    if(val == 1) // reset
    {
        self.gamevars["magicbullet"] = false;
        self ProjectilesEdit(0, "minigun");
        self ProjectilesEdit(0, "default");
        self ProjectilesEdit(0, "launcher_standard_upgraded");
        self.bullet_ID = undefined;
        self.minigun_bt = undefined;
        S("Projectiles ^1OFF");
    }
    if(val == 2) //custom
    {
        self.bullet_ID = true;
        self ProjectilesEdit(val2, i);
        S("Bullet ID changed to " + val2);
    }
    if(val == 3)  //minigun toggle
    {
        if(!isdefined(self.minigun_bt))
        {
            self.minigun_bt = true;
            self ProjectilesEdit(1, "minigun");
            S("Mini Gun Bullets ^2ON");
        }
    }
}


do_aat_slider(mode, num)
{ //func is long asf for no reason
    if(!isdefined(self.has_customAAT))
    {
        self.aat_perc = .25;
        self.aat_ent = 60;
        self.aat_glob = 60;
        self.aat_at = 60;
    }
    height = 110; 
    width = 170;  
    xPOS = 60;
    yPOS = -75;
    width_xOFF = (width/2) + xPOS;
    aat = ["zm_aat_turned", "zm_aat_dead_wire", "zm_aat_fire_works", "zm_aat_thunder_wall", "zm_aat_blast_furnace"];
    if( mode == 0 ) 
    {
        if( num == 0) //reset
        {
            foreach(string in aat)
            {
                level.AAT[string].percentage = .25;
                level.AAT[string].cooldown_time_entity = 60;
                level.AAT[string].cooldown_time_attacker = 60;
                level.AAT[string].cooldown_time_global = 60;
            }
            self.has_customAAT = undefined;
            self.aat_perc = .25;
            self.aat_ent = 60;
            self.aat_glob = 60;
            self.aat_at = 60;
            S("All AAT Reset");
        }
        if( num == 1) //draw debug menu
        {
            if(!isdefined(self.has_aatui))
            {
                self.has_aatui = true;
                wait .1;
                box = self createRectangle("CENTER", "CENTER", xPOS, yPOS, 60, 20, mBG_COLOR, 0, 0, "white"); 
                box FadeOverTime(.3);
                box.alpha = .7;
                box ScaleOverTime(.3, width, height);
                bottom = self createRectangle("CENTER", "CENTER", (xPOS -1), yPOS - (height/2), width, 3, iceblue, 2, 0, "white");
                bottom FadeOverTime(.3);
                bottom.alpha =1;
                right = self createRectangle("CENTER", "CENTER", width_xOFF, yPOS, 3, 2 + height, iceblue, 2, 0, "white");
                right FadeOverTime(.3);
                right.alpha =1;    
                top = self createRectangle("CENTER", "CENTER", (xPOS -1), yPOS + (height/2), width, 3, iceblue, 2, 0, "white"); 
                top.alpha FadeOverTime(.3);
                top.alpha = 1;   
                left = self createRectangle("CENTER", "CENTER", width_xOFF - (2* width/2), yPOS, 3, 2 + height, iceblue, 2, 0, "white"); 
                left FadeOverTime(.3);
                left.alpha = 1;   
                title = self createText("default", 1.5, 1, "^5AAT DEBUG", "CENTER", "CENTER", (xPOS -1), (yPOS + 10) - (height/2), 0, quickcolor);
                title FadeOverTime(.3);
                title.alpha = 1;
                debug_stats = self createText("default", 1.5, 1, "Loading...", "CENTER", "CENTER", (width_xOFF + 65) - (2* width/2), (yPOS + 30) - (height/2), 0, quickcolor);
                debug_stats FadeOverTime(.3);
                debug_stats.alpha = 1;

                self.aat_ui["box"] = box; 
                self.aat_ui["right"] = right;
                self.aat_ui["left"] = left; 
                self.aat_ui["top"] = top;
                self.aat_ui["bottom"] = bottom;
                self.aat_ui["title"] = title;
                self.aat_ui["debug_stats"] = debug_stats; 
                
            }
            else
            {   
                self.has_aatui = undefined;
                foreach(ui in self.aat_ui)
                {
                    ui Destroy();
                }
                S("Killed AAT GUI");
            }
            while(isdefined(self.has_aatui))
            {
                debug_stats SetText("Activation Chance :^1 " + aat_perc + "\n^7Entity Cooldown :^1 " + aat_ent + "\n^7Attacker Cooldown :^1 " + aat_at + "\n^7Global Cooldown :^1 " + aat_glob);
                wait .2;
            }
        }
    }
    if( mode == 1 ) //activation chance
    {
        if( num == 0 )
        {
            if( aat_perc > 0 )
            {
                self.aat_perc = (aat_perc - 0.05);
                foreach(string in aat)
                {
                    level.AAT[string].percentage = aat_perc;
                }
                S("AAT Activation Chance set to ^2" + aat_perc);
            }
            if( aat_perc <= 0 )
            {
                S("^1Lowest AAT Chance");
            }
        }
        if( num == 1 )
        {
            if( aat_perc < 1 )
            {
                self.aat_perc = (aat_perc + 0.05);
                foreach(string in aat)
                {
                    level.AAT[string].percentage = aat_perc;
                }
                S("AAT Activation Chance set to ^2" + aat_perc);
            }
            if (aat_perc >= 1 )
            {
                S("^1Max AAT Chance");
            }
        }
        self.has_customAAT = true;
    }
    if( mode == 2 ) //Attacker Cooldown
    {
        if( num == 0 )
        {
            if( aat_at > 0 )
            {
                self.aat_at = (aat_at - 5);
                foreach(string in aat)
                {
                    level.AAT[string].cooldown_time_attacker = aat_at;
                }
                S("AAT Attacker Cooldown set to ^2 " + aat_at);
            }
            if( aat_at <= 0 )
            {   
                S("^1Lowest AAT Attacker Cooldown");
            }
        }
        if( num == 1 )
        {
            self.aat_at = (aat_at + 5);
            foreach(string in aat)
            {
                level.AAT[string].cooldown_time_attacker = aat_at;
            }
            S("AAT Attacker Cooldown set to ^2 " + aat_at);
        }
        self.has_customAAT = true;
    }
    if( mode == 3 ) //entity cooldown
    {
        if( num == 0 )
        {
            if( aat_glob > 0 )
            {
                self.aat_glob = (aat_glob - 5);
                foreach(string in aat)
                {
                    level.AAT[string].cooldown_time_global = aat_glob;
                }
                S("AAT Global Cooldown set to ^2 " + aat_glob);
            }
            if( aat_glob <= 0 )
            {   
                S("^1Lowest AAT Entity Cooldown");
            }
        }
        if( num == 1 )
        {
            self.aat_glob = (aat_glob + 5);
            foreach(string in aat)
            {
                level.AAT[string].cooldown_time_global = aat_glob;
            }
            S("AAT Global Cooldown set to ^2 " + aat_glob);
        }
        self.has_customAAT = true;
    }
    if( mode == 4 ) //Global cooldown
    {
        if( num == 0 )
        {
            if( aat_ent > 0 )
            {
                self.aat_ent = (aat_ent - 5);
                foreach(string in aat)
                {
                    level.AAT[string].cooldown_time_entity = aat_ent;
                }
                S("AAT Entity Cooldown set to ^2 " + aat_ent);
            }
            if( aat_ent <= 0 )
            {   
                S("^1Lowest AAT Entity Cooldown");
            }
        }
        if( num == 1 )
        {
            self.aat_ent = (aat_ent + 5);
            foreach(string in aat)
            {
                level.AAT[string].cooldown_time_entity = aat_ent;
            }
            S("AAT Entity Cooldown set to ^2 " + aat_ent);
        }
        self.has_customAAT = true;
    }
}

IceGiveRandomWeapon( player = self) {
    weapons = EnumerateWeapons("weapon");

    new_weapon = weapons[RandomInt(weapons.size)];
    player zm_weapons::weapon_give(new_weapon, 0);
    S("Weapon Given :^1 " + new_weapon.displayname);
}

do_aat_cooldown()
{
    StringAry = ["zm_aat_turned", "zm_aat_dead_wire", "zm_aat_fire_works", "zm_aat_thunder_wall", "zm_aat_blast_furnace"];
    
    if(!isdefined(self.no_aat_cooldown))
    {
        foreach(a in StringAry)
        {
            level.AAT[a].percentage = 1;
            level.AAT[a].cooldown_time_entity = 0;
            level.AAT[a].cooldown_time_attacker = 0;
            level.AAT[a].cooldown_time_global = 0;
        }
        self.no_aat_cooldown = true;
        S("No AAT cooldown ^2ON");
    }
    else 
    {
        foreach(a in StringAry)
        {
            level.AAT[a].percentage = .25;
            level.AAT[a].cooldown_time_entity = 60;
            level.AAT[a].cooldown_time_attacker = 60;
            level.AAT[a].cooldown_time_global = 60;
        }
        self.no_aat_cooldown = undefined;
        S("No AAT cooldown ^1OFF");
    }
}

FumigatorGive(player)
{
    player clientfield::set_to_player("pod_sprayer_held", 1);
    player.var_abe77dc0 = 1;
    level flag::set("any_player_has_pod_sprayer");
    player thread shadowsuishow("zmInventory.widget_sprayer");
    S("Fumigator awarded");
}

#ifdef ZM
#include scripts\zm\_zm_weapons;

IsUpgradedWeapon(weapon)
{
  #ifdef ZM
  return self zm_weapons::is_weapon_upgraded(weapon);
  #endif
  return false;
}
#endif

uem_pack_weapon( player = self ) {
    var_7750a3aa = player function_1239e0ad_( player GetCurrentWeapon() );
    if( var_7750a3aa.var_a39a2843 == 11 ) return S("^1! ^7Max Enchantment Reached");
    ice_uem_xp_disable( player );
    var_7750a3aa.var_a39a2843 = var_7750a3aa.var_a39a2843 + 1;

    if( var_7750a3aa.var_a39a2843 == 2 ) es = "Rare";
    if( var_7750a3aa.var_a39a2843 == 3 ) es = "Epic";
    if( var_7750a3aa.var_a39a2843 == 4 ) es = "Legendary";
    if( var_7750a3aa.var_a39a2843 == 5 ) es = "Mythic";
    if( var_7750a3aa.var_a39a2843 == 6 ) es = "Exotic";
    if( var_7750a3aa.var_a39a2843 == 7 ) es = "Divine";
    if( var_7750a3aa.var_a39a2843 == 8 ) es = "Eternal";
    if( var_7750a3aa.var_a39a2843 == 9 ) es = "Cosmic";
    if( var_7750a3aa.var_a39a2843 == 10 ) es = "Celestial";
    if( var_7750a3aa.var_a39a2843 == 11 ) es = "Ultimate";

    S( es + " Enchantment ^2Applied");
}

ice_spoof_headdrama( player = self ) {
    if( !isDefined( player.ice_perm_headdrama ) ) {
        player.ice_perm_headdrama = true;
        S("Perm Head Drama ^2Enabled");
        player endon("disconnect");
        while ( isDefined( player.ice_perm_headdrama ) ) {
            if( !isDefined( player.ice_perm_headdrama ) ) return;
            player setperk("specialty_locdamagecountsasheadshot");
            wait 7;
        }
    } else {
        player.ice_perm_headdrama = undefined;
            player unsetperk("specialty_locdamagecountsasheadshot");
        S("Perm Head Drama ^1Disabled");
    }
}

givewonder(Weapon_Name)
{
    ice_uem_xp_disable( self );
    Weapon5 = self GetCurrentWeapon();
    //  self TakeWeapon(Weapon5);
    Weapon4 = GetWeapon(Weapon_Name);
    self zm_weapons::weapon_give(Weapon4);
    self SwitchToWeapon(Weapon4);
    S(Weapon_Name+" ^2GIVEN^7!");
}

 tomb_staff_give( id, player = self ) {
    
    player notify("watch_staff_usage");
    player SetActionSlot(3, "weapon", level.var_2b2f83e5);
    player thread givewonder(id);
    player SetActionSlot(3, "weapon", GetWeapon("staff_revive"));
    player clientfield::set_player_uimodel("hudItems.showDpadLeft_Staff", 1);

}

givewonderNoTake(Weapon_Name)
 {
    ice_uem_xp_disable( self );
    Weapon5 = self GetCurrentWeapon();
    Weapon4 = GetWeapon(Weapon_Name);
    self zm_weapons::weapon_give(Weapon4);
    S(Weapon_Name+" ^2GIVEN^7!");
 }

UnlimitedSword()
{
  if(!isdefined(self.permsword))
    {   
        self.permsword = true;
        self GadgetPowerSet(0, 100);
        S("Unlimited Gadget^2Enabled");
    }
    else
    {
        self.permsword = undefined;
        S("Unlimted Gadget ^1Disabled");
    }
    while(isdefined(self.permsword))
    {
        self GadgetPowerSet(0, 100);
        wait 0.5;
    }
}

ice_do_rapidfire(player = self) {
    if(!isDefined(self.ice_rapidfire)) {
        player.ice_rapidfire = true;
        S("Rapid Fire ^2Enabled");

        player endon("ice_stop_rapid_fire");
        while(player.ice_rapidfire == true) {
            wait 0.025;
            while( !player IsButtonPressed(SL_BUTTONS_ATTACK) ) wait 0.025;
            targs = array::get_all_closest(player.origin, GetAITeamArray(level.zombie_team), array::filter(GetAITeamArray(level.zombie_team), true, ::aimbot_exclude, player.team));
            target = targs[0]; 
            player thread fakeShoot(player);
        }
    } else {
        player notify("ice_stop_rapid_fire");
        player.ice_rapidfire = undefined;
        S("Rapid Fire ^1Disabled");
    }
}

PermMiniGun()
{
    if (!isDefined(self.minigun)) 
    {
        self.minigun = true;
        S("Perm MiniGun ^2Enabled");
    } 
    else 
    {
        self.minigun = undefined;
        S("Perm MiniGun ^1Disabled");
    }
    while(isDefined(self.minigun))
    {
         self SummonPowerUp("minigun");
         wait 31;
    }
}
 
toggle_tombstone()
{
    if(!IsDefined(self.tombtoggle)) {
        self.tombtoggle = true;
        S("Tombstone ^2ENABLED");
        while(IsDefined(self.tombtoggle)) {
            if((!self laststand::player_is_in_laststand()) || (self.sessionstate != "spectator")) {
                self thread Save_Setup();
                wait 4;
            }
        }
    }
    else {
        self.tombtoggle = undefined;
        S("Tombstone ^1DISABLED");
    }
}
 
do_tombstone(){
    if(IsDefined(self.tombtoggle)) {
        self freezeControls(false);
        SR("TOMBSTONE ^2ACTIVATING");
        self EnableInvulnerability();
        wait .4;
        self TakeAllWeapons();
        wait .2;
        
        thread PlayerZombiePerksToggle(self);
        //self thread award_bgb("zm_bgb_perkaholic");
        wait 3;
        if(IsDefined(self.saved_weapons["1"])) {
            return self thread Give_Saved_Weapons();
        }
        wait 5;
        self DisableInvulnerability();
    }
}
 
Save_Setup() {
    //self freezeControls(false);
    //S("Saving Current Weapons...");
    //offhand = self GetCurrentOffhand();
    current_weap = self GetCurrentWeapon();
    weapons      = self GetWeaponsList();
    if(self.sessionstate == "spectator") {
        self.pausetombstone = true;
    }
    if((self laststand::player_is_in_laststand()) || (self.sessionstate == "spectator")) return;
    
    
    if(IsDefined(self.pausetombstone)) return;
    
    self.saved_weapons["1"] = weapons[0];
    self.saved_weapons["2"] = weapons[1];
    self.saved_weapons["3"] = weapons[2];
    self.saved_weapons["4"] = weapons[3];
    self.saved_weapons["5"] = weapons[4];
    self.saved_weapons["6"] = weapons[5];
    self.saved_weapons["7"] = weapons[6];
    self.saved_weapons["8"] = weapons[7];
    self.saved_weapons["9"] = weapons[8];
    self.saved_weapons["10"] = weapons[9];
    //S("ALL WEAPONS ^2SAVED");
}

Give_Saved_Weapons() {
    thread SR("Giving Saved Weapons...");
    wait .5;
    if(!IsDefined(self.saved_weapons["1"])) {
        return S("^1No Weapons Saved");
    }
    self takeAllWeapons();
    self zm_weapons::weapon_give(self.saved_weapons["1"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["2"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["3"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["4"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["5"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["6"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["7"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["8"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["9"]);
    wait .2;
    self zm_weapons::weapon_give(self.saved_weapons["10"]);
    wait .2;
    S("ALL SAVED WEAPONS ^2GIVEN");
    self.pausetombstone = undefined;
    wait .3;
    if(IsDefined(self.tombtoggle)) {
        self.tombtoggle = undefined;
        self thread toggle_tombstone();
    }
    //self.ice_weapons_saved = true;
}

ManageLoadOut( param ) {
    switch (param) {
        case "save":
        self Save_Setup();
        self iPrintLnBold("Current LoadOut Saved");
        break;

        case "load":
        if(IsDefined(self.saved_weapons["1"])) {
            return self thread Give_Saved_Weapons();
        } else{
            self iPrintLnBold("No LoadOut Saved");
        }
        break;
    }
}

InfiniteExplosionDamage( player = self ) {
    player.frost_explosion_damage_infinite = isDefined(player.frost_explosion_damage_infinite) ? undefined : true;

    if(is_true(player.frost_explosion_damage_infinite)) {
        S("Infinit Exposion Damage ^2Enabled");
    } else {
        S("Infinit Exposion Damage ^1Disabled");
    }
}
 
InfiniteAmmo(player = self)
{
    player endon("disconnect");
    level endon("end_game");
    level endon("game_ended");
    
    while(player GetToggleState("Infinite Ammo"))
    {
        weapon  = player GetCurrentWeapon();
        offhand = player GetCurrentOffhand();
        
        if(weapon != level.weaponNone)
        {
            player SetWeaponAmmoClip(weapon, 1337);
            player givemaxammo(weapon);
        }
        
        player setWeaponAmmoClip( self.current_lethal_grenade, 99 );
        player setWeaponAmmoClip( self.current_tactical_grenade, 99 );
        
        if(offhand != level.weaponNone)
            player givemaxammo(offhand);
        
        player util::waittill_any("weapon_fired", "grenade_fire", "missile_fire", "weapon_change");
    }
}

DropWeaponWrapper()
{
    self dropitem(self GetCurrentWeapon());
    S("^1Dropped");
}

DropAllWeps()
{
    foreach(weapon in self GetWeaponsList())
    {
        self dropItem(weapon);
    }
    S("All ^1Dropped");
  
}

DropAllTheWeps()
{
    self endon("disconnect");
    self endon("death");
    self notify("DropAllTheWeps");
    self endon("DropAllTheWeps");
    
    self TakeAllWeapons(); 
    foreach(weapon in EnumerateWeapons("weapon"))
    {
        self giveweapon(weapon);
        self SwitchToWeaponImmediate(weapon);
        self DropItem(weapon);
        S("^1Dropping");
        wait .1;
        
        
    }
}

ice_sethitmarker_color( player = self, mode = "normal", color = (0,0,0), coloralias ) {
    if( mode == "normal" ) {
        player.ice_hitmarker_color = color;
        S(player.name + "'s HitMarker Color set to " + coloralias);
    } 
    if( mode == "rainbow" ) {
        player.ice_hitmarker_color = "rainbow";
        S(player.name + "'s HitMarker Color set to " + coloralias);
    }
}

ice_test_weaponlimit( limit ) { //changes the weapon limit given by mulekick
    level.additionalprimaryweapon_limit = limit;
    setdvar("additionalprimaryweapon_limit", limit);
    S("Weapon limit to ^1" + limit);
}

SetMaxWeapons(player, number)
{
    if(!isdefined(player))
        return;

    if(!isdefined(level.maxweaponsarray))
        level.maxweaponsarray = [];
    
    level.maxweaponsarray[player GetEntityNumber()] = number;
    S(CleanName(player.name) + " has been allowed ^2" + number + "^7 weapons");
    if( player ishost() ) Setdvar( "PersonalWeaponLimit", number );
}

ToggleRandomAAT(player = self) {
    player.frost_random_aat_triggers = isDefined(player.frost_random_aat_triggers) ? undefined : true;

    if( isDefined(player.frost_random_aat_triggers) ) {
        S("Random AATs ^2Enabled");
    } else {
        S("Random AATs ^1Disabled");
    }
}

Frost_DoRandomAAT(death, attacker, mod, weapon) { // function is ran on the zombie through actordamage overide

    if( isDefined(self.frost_aat_triggered) ) return;
    if( !isDefined(attacker) ) return;
    if( isDefined(self.frost_aat_none) ) {
        if( !isDefined( self.frost_aat_reroll_count ) ) {
            self.frost_aat_reroll_count = int(0);
            return;
        }
        self.frost_aat_reroll_count++;
        if( 6 <= int(self.frost_aat_reroll_count) ) {
            self.frost_aat_none = undefined;
        } else {
            return;
        }
    }

    chance = RandomInt(40);
    if( chance == 1 ) { self thread zm_aat_turned::result(death, attacker, mod, weapon); aat = "t7_hud_zm_aat_turned"; }
    if( chance == 3 ) { self thread zm_aat_thunder_wall::result(death, attacker, mod, weapon); aat = "t7_hud_zm_aat_thunderwall"; }
    if( chance == 5 ) { self thread zm_aat_fire_works::result(death, attacker, mod, weapon); aat = "t7_hud_zm_aat_fireworks"; }
    if( chance == 7 ) { self thread zm_aat_dead_wire::result(death, attacker, mod, weapon); aat = "t7_hud_zm_aat_deadwire"; }
    if( chance == 9 ) { self thread zm_aat_blast_furnace::result(death, attacker, mod, weapon); aat = "t7_hud_zm_aat_blastfurnace"; }

    if( isDefined(aat) ) {
        self.frost_aat_triggered = true;
        attacker thread ice_show_hit_marker(aat);
    } else {
        self.frost_aat_none = true;
    }
}