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

DR_SetRank( rank ) {
    switch ( rank ) {
        case "0":
        self.var_37f38876["total_time_played"].var_9368ba0c = 0;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 0;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0;
        break;

        case "1":
        self.var_37f38876["total_time_played"].var_9368ba0c = 3600;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 50;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0.005;
        break;

        case "2":
        self.var_37f38876["total_time_played"].var_9368ba0c = 18000;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 100;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0.013;   
        break;

        case "3":
        self.var_37f38876["total_time_played"].var_9368ba0c = 54000;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 250;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0.054;
        break;

        case "4":
        self.var_37f38876["total_time_played"].var_9368ba0c = 108000;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 500;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0.13;
        break;

        case "5":
        self.var_37f38876["total_time_played"].var_9368ba0c = 216000;
        self.var_37f38876["weighted_rounds"].var_9368ba0c = 1000;
        self.var_37f38876["weighted_downs"].var_9368ba0c = 0.26;
        break;
    }
    S("You map rank is now " + rank);
    DR_UploadStats();
}

function_f72aa954(var_257fc497) //Util Func for the map - needed for some code
{
    if(!isdefined(self.var_37f38876) || !isdefined(self.var_37f38876[var_257fc497]))
    {
        return undefined;
    }
    return self.var_37f38876[var_257fc497].var_9368ba0c;
}

function_aaac31f8()
{
	var_9e79c15 = [];
	var_dfcc01fd = self function_f72aa954(level.var_69b5172f + "weapon");
	var_9e79c15["weapon"] = function_c4d5ec1f(var_dfcc01fd);
	var_9e79c15["lh_clip"] = self function_f72aa954(level.var_69b5172f + "lh_clip");
	var_9e79c15["clip"] = self function_f72aa954(level.var_69b5172f + "clip");
	var_9e79c15["stock"] = self function_f72aa954(level.var_69b5172f + "stock");
	var_9e79c15["alt_clip"] = self function_f72aa954(level.var_69b5172f + "alt_clip");
	var_9e79c15["alt_stock"] = self function_f72aa954(level.var_69b5172f + "alt_stock");
	var_9e79c15["aat"] = self function_f72aa954(level.var_69b5172f + "aat");
	var_9e79c15["camo"] = function_b6b79a0(self function_f72aa954(level.var_69b5172f + "camo_index"));
	var_9e79c15["weapon"].var_6a9ca4ac = var_9e79c15["camo"];
	return var_9e79c15;
}

DR_set_fridge_weapon(  ) { // shit doesn't work
    level.var_69b5172f = "wpn_locker_";
    self.var_9e79c15["weapon"] = "t6_xl_hamr_up";
    self.var_d29dde70 = self function_aaac31f8();
    SD("Fridge Weapon was set");
    SD( MakeLocalizedString(self.var_d29dde70) );
    DR_UploadStats();
}

DR_perma_install_script( player = self ) {
    thread progress_bar("Enabling InstaKill Perma-Perk Effect", 0.4);
    SummonPowerUp("insta_kill");
    wait 1;
    zombie_utility::set_zombie_var("zombie_powerup_insta_kill_time", 1, undefined, undefined, true);
    zombie_utility::set_zombie_var("zombie_insta_kill", 0, undefined, undefined, false);
    zombie_utility::set_zombie_var("zombie_powerup_insta_kill_on", 0, undefined, undefined, true);
    self.var_eb9c5258["zombie_powerup_insta_kill_ug_time"] = 0;
    self.var_eb9c5258["zombie_powerup_insta_kill_ug_on"] = 0;
    self notify("hash_128f8789");
    self notify("hash_818905b5");
    self notify("hash_35c06a37");
	self.var_7fe16eb9 = 0;
    //level.var_7b63c6af = 1;

    wait 1.1;
    self notify("hash_32bcf18a");
    self notify("hash_d497ed8");

	level.var_4cf213 = 1;
    level.var_2a6e5316 = 999999999;
    self.var_eb9c5258["zombie_powerup_insta_kill_ug_on"] = 1;
    self.var_eb9c5258["zombie_powerup_insta_kill_ug_time"] = 999999999;
	self.var_7fe16eb9 = 1;
    self.var_698f7e["insta_kill"] = 1;
    self.var_cbe7006f["pers_insta_kill"] = 1;
    SummonPowerUp("insta_kill");
    zombie_utility::set_zombie_var("zombie_powerup_insta_kill_on", 1, undefined, undefined, true);
    zombie_utility::set_zombie_var("zombie_powerup_insta_kill_time", 999999999, undefined, undefined, true); // length of insta kill
    zombie_utility::set_zombie_var("zombie_insta_kill", 1, undefined, undefined, true);
    self iPrintLnBold("^2Enabled ^7; ^1Perma Perk UI may not show");
}