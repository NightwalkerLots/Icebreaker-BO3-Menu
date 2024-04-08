draw_player_info(player) {
    if(!isDefined(self.has_p_info)) {
        self.has_p_info = true;
        self.has_quick_ui = undefined;
        Redraw_Quickui();
        self notify("kill_quickUI");
        self.quick_ui["text"] SetText( Update_PInfo_String(player) );
        //self.quick_ui["text"] destroy();
        //self Draw_PInfo_LUI_Text( Update_PInfo_String(player) );
        S("Showing info for ^2" + player.name);
        wait 0.2;
        //self thread Pinfo_Updater(player);
    }
    else {
        self.has_p_info = undefined;
        foreach(ui in self.quick_ui)
        {
            ui destroy();
        }
        //self closeluimenu(self.pinfo_lui_text);
        //self notify("kill_pinfo_text");
        S("Removed Player Info");
    }
}

Pinfo_Updater(player) {
    while(1) {
        wait 0.3;
        if(!isDefined(self.has_p_info)) return;
        //self.quick_ui["text"] SetText( Update_PInfo_String(player) );
        self Draw_PInfo_LUI_Text( Update_PInfo_String(player) );
    }
}

Update_PInfo_String(player) {
    if(!isDefined(player.access)) {
        player.access = 0;
    }
    m = level.status_strings[player.access];
    if(player.access == 5) {
        m = "Session Host";
    }
    if(player.access == 6) {
        m = "Developer";
    }
    
    w = player GetCurrentWeapon();
    distance = distancesquared(self.origin, player.origin);
    i_dist = (distance / 1000);
    bgb = "None";
    //player_ip += StrTok(player.ice_ip, "Public Addr: ")[0];
    if( player.bgb != "none" ) {
        string = GobblegumName(player.bgb);
        bgb = MakeLocalizedString(string);
    }

    player.info_string = undefined;
    player.info_string = "";
    player.info_string += "^2" + player.name + "^7's Info :\n";
    player.info_string += "Distance : ^1" + i_dist + "\n";
    //player.info_string += "Rank : ^1" + player.ice_rank + "^7\n";
    //player.info_string += "Level : ^1" + player.ice_level + "^7\n";
    player.info_string += "^7Health : ^1" + player.health + "\n";
    player.info_string += "^7Perks : ^1" + player.num_perks + "\n";
    player.info_string += "^7Weapon : ^1" + w.rootweapon.name + "\n";
    player.info_string += "^7Menu Access : " + m + "\n";
    player.info_string += "^7XUID : ^1" + player.ice_xuid + "\n";
    player.info_string += "^7SteamID64(Dec) : ^1" + player.ice_steam_id + "\n";
    player.info_string += "^7" + player.ice_ip + "\n";
    player.info_string += "^7BGB : " + bgb;
    return player.info_string;
}

Draw_PInfo_LUI_Text(str_msg) 
{
    self closeluimenu(self.pinfo_lui_text);
    
    self.pinfo_lui_text = self openluimenu("HudElementText");
    self setluimenudata(self.pinfo_lui_text, "x", -350);
    self setluimenudata(self.pinfo_lui_text, "scale", 0.4);
    self setluimenudata(self.pinfo_lui_text, "y", 135);
    self setluimenudata(self.pinfo_lui_text, "alignment", 1);
    self setluimenudata(self.pinfo_lui_text, "width", 1200);
    self lui::set_color(self.pinfo_lui_text, (1, 1, 1));
    self setluimenudata(self.pinfo_lui_text, "text", str_msg);
    //self waittill("kill_pinfo_text");
	//if(!isDefined(self.has_p_info)){
    //    self closeluimenu(self.pinfo_lui_text);
    //    self iPrintLnBold("debug kill was done");
    //    return;
    //} 
}