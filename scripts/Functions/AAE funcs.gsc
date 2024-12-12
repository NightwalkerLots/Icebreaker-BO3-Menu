aae_max_bank( val = 50000, player = self ) {
    player.var_465bcdbe = val;
    S("Bank Balance set to " + val);
}

aae_start_purifier( player = self ) {
    player FreezeControls(false);
    zm_powerups::weapon_powerup(player, 9999999, "purifier", 1);
    S("Unlimited Purifier Given");
}

aae_enable_keylines( player = self ) { //aae turns on outlines for all zombies after getting a 5 headshot killstreak with deadshot - here we're spoofing for that
    //player.var_9b145994 = 5;    
    if( !isDefined( player.ice_aae_zombie_keylines ) ) {
        player.ice_aae_zombie_keylines = true;
        S("Zombie Outlines ^2Enabled");

        while( player.ice_aae_zombie_keylines == true ) {
            player util::setclientsysstate("deadshot_keyline", "d," + 1, player);
            wait 0.1;
        }
    } else {
        player.ice_aae_zombie_keylines = undefined;
        player util::setclientsysstate("deadshot_keyline", "d," + 0, player);
        S("Zombie Outlines ^1Disabled");
    }
}

aae_radar_fx( player = self ) {
    if( !isDefined( player.aae_radar_fx ) ) {
        player.aae_radar_fx = true;
        player.var_91a1c4d9 = 1; 
        SetDvar("r_postFxIndex", "1");
        S("AAE Radar FX ^2Enabled");
    } else {
        player.aae_radar_fx = undefined;
        player.var_91a1c4d9 = 0; 
        SetDvar("r_postFxIndex", "0");
        S("AAE Radar FX ^1Disabled");
    }
}