DR_UploadStats(  ) {
    level notify("between_round_over");
}

DR_Free_Bank_Withdraw( ) {
    level.var_5caba3af = 0;
    level.var_af636bb1 = 0;
    S("No Fee For Bank Withdraw ^2Enabled");
}

DR_Max_Bank_Account( player = self ) {
    player.var_cbe5509c = 999999999;
    S("Bank Maxed - Withdraw Your Funds");
}

DR_Toggle_MoneyMan( player = self ) {
    if(!isdefined(player.MoneyMan)) {
        player.MoneyMan = true;
        S("Money Man ^2Enabled");
        player endon("stop_MoneyMan");
        while(player.MoneyMan == true) {
            wait 0.25;
            playfx(level._effect["zm_banking_withdraw"], player GetEye() + vectorscale((0, 0, 3), 10));
            playfx(level._effect["zm_banking_withdraw"], player GetEye());
        }
    }
    else {
        player.MoneyMan = undefined;
        player notify("stop_MoneyMan");
        S("Money Man ^1Disabled");
    }
}