// self.var_38ff2464  // Var defined on zombie for if it's burning or not
//var_3bf16dd6 = GetEntArray("trig_fire", "targetname"); // There's a running thread for each trig you run into that never resolve
//if you delete those triggers, then is_touching() returns true, so using damage overide instead
//level.script = "zm_town" // 

TR_RemovePerksHud(  ) { //the map uses baked in perk shaders that take up hud space, put these funcs into menu open/closed logic
    self notify("tr_kill_perkhud");
    if( !isDefined(self.perk_hud) ) return;
    foreach( hud in self.perk_hud ) {
        hud Destroy();
        hud Delete();
        waittillframeend;
    }
    self.perk_hud = undefined;
}

TR_RestorePerkHud( ) {
    self endon("tr_kill_perkhud");
    if( isDefined(self.perk_hud) ) return;
    foreach( perk in self.perks_active ) {
        self thread function_2582b006(perk, TR_FetchPerkShader( perk ));
        wait 0.5;
    }
}

TR_DisableBurning() {
    level.TR_DisableBurning = isDefined(level.TR_DisableBurning) ? undefined : true;

    if( !isDefined(level.TR_DisableBurning) ) {
        S("Burning Damage Enabled");
    } else {
        S("Burning Damage Disabled");
    }
}

TR_BurningOveride() { //slap this inside of playerdamage overide, and run this function if MOD == "MOD_BURNED" or "MOD_UNKNOWN" // then make the overide return;
    self notify("hash_b90e804"); //stops current burning
    self.var_383acc7a = 1;  //some parts check if you're already burning and return if so
    self clientfield::set("burn", 0);
    self notify("burn_finished");
}

TR_FetchPerkShader( perk ) {
    switch (perk) {
        case "specialty_additionalprimaryweapon":
            return "t6_specialty_additionalprimaryweapon";
        break;

        case "specialty_immunecounteruav":
            return "madgaz_banana_colada";
        break;

        case "specialty_proximityprotection":
            return "madgaz_bull_ice_blast";
        break;

        case "specialty_flashprotection":
            return "madgaz_crusader_ale";
        break;

        case "specialty_deadshot":
            return "t6_specialty_deadshot";
        break;

        case "specialty_doubletap2":
            return "t6_specialty_doubletap2";
        break;

        case "specialty_electriccherry":
            return "t6_specialty_electriccherry";
        break;

        case "specialty_armorvest":
            return "t6_specialty_armorvest";
        break;

        case "specialty_flakjacket":
            return "madgaz_moonshine";
        break;

        case "specialty_phdflopper":
            return "t6_specialty_phdflopper";
        break;

        case "specialty_quickrevive":
            return "t6_specialty_quickrevive";
        break;

        case "specialty_fastreload":
            return "t6_specialty_fastreload";
        break;

        case "specialty_staminup":
            return "t6_specialty_staminup";
        break;

        case "specialty_tombstone":
            return "t6_specialty_tombstone";
        break;

        case "specialty_vultureaid":
            return "t6_specialty_vultureaid";
        break;

        case "specialty_whoswho":
            return "t6_specialty_whoswho";
        break;

        case "specialty_widowswine":
            return "t6_specialty_widowswine";
        break;
    }
}

function_2582b006(perk, shader) //how the map draws the perkhud shaders
{
	if(!isdefined(self.perk_hud))
	{
		self.perk_hud = [];
	}
	if(!isdefined(shader))
	{
		shader = "t6_specialty_vultureaid";
	}
	if(perk == "specialty_vultureaid")
	{
		var_b19ebcc0 = newClientHudElem(self);
		var_b19ebcc0.foreground = 0;
		var_b19ebcc0.sort = 0.5;
		var_b19ebcc0.hidewheninmenu = 1;
		var_b19ebcc0.alignX = "left";
		var_b19ebcc0.alignY = "bottom";
		var_b19ebcc0.horzAlign = "left";
		var_b19ebcc0.vertAlign = "bottom";
		var_b19ebcc0.x = 80 + self.perk_hud.size * 25 - 5;
		var_b19ebcc0.y = var_b19ebcc0.y - 20;
		var_b19ebcc0.alpha = 0;
		var_b19ebcc0 SetShader("zm_hud_stink_ani_green", 48, 48);
		var_5cb34d80 = newClientHudElem(self);
		var_5cb34d80.foreground = 0;
		var_5cb34d80.sort = 0.5;
		var_5cb34d80.hidewheninmenu = 1;
		var_5cb34d80.alignX = "left";
		var_5cb34d80.alignY = "bottom";
		var_5cb34d80.horzAlign = "left";
		var_5cb34d80.vertAlign = "bottom";
		var_5cb34d80.x = 80 + self.perk_hud.size * 25 - 7;
		var_5cb34d80.y = var_5cb34d80.y - 20 + 12;
		var_5cb34d80.alpha = 0;
		var_5cb34d80 SetShader("specialty_vulture_zombies_glow", 48, 48);
	}
	hud = newClientHudElem(self);
	hud.perk = perk;
	hud.foreground = 0;
	hud.sort = 0.5;
	hud.hidewheninmenu = 1;
	hud.alignX = "left";
	hud.alignY = "bottom";
	hud.horzAlign = "left";
	hud.vertAlign = "bottom";
	hud.x = 80 + self.perk_hud.size * 25;
	hud.y = hud.y - 20;
	hud.alpha = 0;
	hud SetShader(shader, 48, 48);
	hud ScaleOverTime(0.5, 24, 24);
	hud fadeOverTime(0.5);
	hud.alpha = 1;
	if(isdefined(var_b19ebcc0))
	{
		hud.var_9fb7b404 = var_b19ebcc0;
	}
	if(isdefined(var_5cb34d80))
	{
		hud.var_8e808124 = var_5cb34d80;
	}
	self.perk_hud[self.perk_hud.size] = hud;
	return;
}