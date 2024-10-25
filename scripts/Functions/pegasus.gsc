PegasusWing(player = self) 
{

    setdvar("pegasus_wings_enabled", 1);
    if (getdvarint("pegasus_wings_enabled") == 1) 
    {
        player.Cosmetics = isDefined(player.Cosmetics) ? undefined : true;

        if (isDefined(player.Cosmetics)) 
        {
            player attach("pegasus_wings", "tag_stowed_back");
        }
         else 
         {
            player Detach("pegasus_wings", "tag_stowed_back");
        }
    } 
    else 
    {
        // If the DVAR is not enabled, ensure wings are detached
        player Detach("pegasus_wings", "tag_stowed_back");
        setdvar("pegasus_wings_enabled", 0);
        player.Cosmetics = undefined;
    }
}

PegasusHalo(player = self)
{
    player.Cosmetics2 = isDefined(player.Cosmetics2) ? undefined : true;

    if(isDefined(player.Cosmetics2))
    {
        player attach("pegasus_halo", "j_head");
    }
    else
    {
        player Detach("pegasus_halo", "j_head");
    }
}

PegasusSoda(player = self)
{
    player.Cosmetics3 = isDefined(player.Cosmetics3) ? undefined : true;

    if(isDefined(player.Cosmetics3))
    {
        player attach("pegasus_smitty_soda_hat", "j_head");
    }
    else
    {
        player Detach("pegasus_smitty_soda_hat", "j_head");
    }
}

rankskip(value,player)
{
    i = int( player.var_1c43abc3 );
    if( value == "minus" ) value = (i - 2);
    if( value == "add" ) value = (i + 1);
    player.var_1c43abc3 = int(value);
    self.var_b93089b6 = self.var_188c9f4d;  //var_b93089b6 current xp
    player notify("zom_kill");
    peg_uploadstats();
    S("Set " + CleanName(player.name) + "'s Rank to " + value);
}

GiveTokens(value, player, remove = false)
{     
    if( remove == true ) value = ( 0 - value );
    player.var_b93089b6 = self.var_188c9f4d;
    player.var_1c43abc3 = self.var_1c43abc3 + value;
    player.var_b712fe05 = 20;
    player.var_e9d0cac4 = self.var_e9d0cac4 + value;
    player notify("zom_kill");
    peg_uploadstats();
}

// All functions above made by zomboss

peg_do_exfil(  ) {
    foreach( player in level.players ) {
        player thread peg_uploadstats();
        player thread peg_stat_caching();
    }

    level.var_8ffb6f8 = 1;
    wait(0.05);
    level notify("end_game");
}

peg_uploadstats(  ) {
    self.var_490614ec setmodel("pegasus_progress_meter_backing");
}

peg_stat_caching( ) {
    if(level.var_2af34812 < 23)
	{
		self.var_b93089b6 = self.var_188c9f4d;
		self.var_b712fe05 = 20;
		self notify("zom_kill");
	}
	else if(level.var_2af34812 < 48)
	{
		self.var_b93089b6 = self.var_188c9f4d;
		self.var_1c43abc3++;
		self.var_b712fe05 = 20;
		self.var_e9d0cac4++;
		self notify("zom_kill");
	}
	else if(level.var_2af34812 < 73)
	{
		self.var_b93089b6 = self.var_188c9f4d;
		self.var_1c43abc3 = self.var_1c43abc3 + 2;
		self.var_b712fe05 = 20;
		self.var_e9d0cac4 = self.var_e9d0cac4 + 2;
		self notify("zom_kill");
	}
	else if(level.var_2af34812 > 73)
	{
		self.var_b93089b6 = self.var_188c9f4d;
		self.var_1c43abc3 = self.var_1c43abc3 + 3;
		self.var_b712fe05 = 20;
		self.var_e9d0cac4 = self.var_e9d0cac4 + 3;
		self notify("zom_kill");
		
	}
}

peg_function_d9064d69(var_a6c2dc79) // built-in mod message alert function
{
	level notify("hash_6fdd246a");
	level endon("hash_6fdd246a");
	foreach(player in getplayers())
	{
		player SetControllerUIModelValue("pegasus_call_outs", var_a6c2dc79);
	}
	wait(3);
	foreach(player in getplayers())
	{
		player SetControllerUIModelValue("pegasus_call_outs", "fade");
	}
}