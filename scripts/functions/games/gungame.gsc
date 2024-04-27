gungame_init(  ) {
    level.gg_gun_order = ["pistol_standard", "pistol_burst", "pistol_fullauto", "smg_standard", "smg_burst", "sniper_powerbolt", "ar_marksman", "shotgun_precision", "ar_accurate", "sniper_fastsemi", "lmg_light", "ray_gun"];
    thread SR("Starting Gun game"); 
    iPrintLnBold("Welcome to Gun Game!!");
    self freezeControls(false);
    foreach( p in level.players) {
        p Save_Setup();
        p thread gg_logic( p );
    }
}

gg_give_next_weap( player = self) {
    next_weapon = level.gg_gun_order[ player.gg_current_weapon ];
    //iPrintLnBold(next_weapon);
    k = GetWeapon("bowie_knife");
    weapon1 = Getweapon(next_weapon);
    player takeAllWeapons();
    player zm_weapons::weapon_give(weapon1);
    player zm_weapons::weapon_give(k);
    player SwitchToWeapon(weapon1);
    wait 0.8;
    player iPrintLnBold("New Gun Given");
    player setweaponammostock( player getcurrentweapon(), 9999);
    player SetWeaponAmmoClip( player getcurrentweapon(), 9999);
    player GiveMaxAmmo( player getcurrentweapon() );
}

gg_discontinue() {
    foreach( p in level.players ) {
        //p notify("ice_ggdone");
        p.gg_ended = 1;
    }
}

gg_logic( p = self ) {
    p.needed_score = 0;
    p.gg_current_weapon = 0;
    p endon("disconnect");
    p endon("ice_ggdone");
    while( true ) {
        gg_give_next_weap(p);
        p.gg_current_weapon++;  
        if( p.gg_current_weapon > level.gg_gun_order.size ) {
            p thread Give_Saved_Weapons();
            iPrintLnBold(p.name + " Won Gun Game"); 
            thread gg_discontinue();
            return;
        }
        p.needed_score = p.score + 800;
        p iPrintLnBold("You need to reach ^1" + p.needed_score + "^7 score for next weapon");
        while( p.score < p.needed_score ) {
            if(p.gg_ended == 1) {
                p.gg_ended = undefined;
                p thread Give_Saved_Weapons();
                return;
            }
            wait 0.5;
        }
        wait 1;
    }
}
