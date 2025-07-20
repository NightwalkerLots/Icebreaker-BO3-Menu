FastBind() {
    self.ice_bind_listener = true;
    self.ice_fast_bind_1 = GetDvarInt("ice_fast_bind_1", SL_BUTTONS_SPRINT);
    while( self.ice_bind_listener == true ) {
        wait 0.025;
        if( !isDefined(self.ice_bind_listener) ) return;
        if( self IsButtonPressed(self.ice_fast_bind_1) && self IsButtonPressed(SL_BUTTONS_ADS) ) {
            self thread Draw_BindMenu();
            while( self IsButtonPressed(self.ice_fast_bind_1) && self IsButtonPressed(SL_BUTTONS_ADS) ) {
                wait 0.025;
            }
            continue;
        }
    }
}

ChangeFastBind( bind ) {
    self.ice_fast_bind_1 = bind;
    SetDvar("ice_fast_bind_1", bind);
    S("Fast Menu Bind Set to ^1" + bind);
}

Toggle_FastMenu_Enabled( ) {
    bool = GetDvarInt("ice_fast_menu_enabled", 1);
    if( !is_true(bool) ) {
        if( !isDefined( self.ice_bind_listener ) ) {
            self.ice_bind_listener = true;
            self thread FastBind();
        }
        SetDvar("ice_fast_menu_enabled", 1);
        S("Fast Menu ^2Enabled");
    } else {
        self.ice_bind_listener = undefined;
        SetDvar("ice_fast_menu_enabled", 0);
        S("Fast Menu ^1Disabled");
    }

}

Draw_BindMenu() { //most primitive menu base you'll ever see
    if( !isdefined(self.ice_bindmenu_open) ) {
        self.ice_bindmenu_open = true;
        self.ice_bindmenu_option["select"] = 0;
        self.ice_bindmenu_option["max"] = 10;
        if( isDefined( self.Menu_Notarget ) ) {
            self.ignoreme = 1;
        }
        if(isDefined(self.lui_alerts)) {
            self.lui_saved = 1;
            self.lui_alerts = undefined;
        }
        self thread BindMenu_Updater();
        self thread BindMenu_Draw_Shaders();
        while( self.ice_bindmenu_open == true ) {
            if( !isDefined(self.ice_bindmenu_open) ) return;
            wait 0.05;
            old_select = self.ice_bindmenu_option["select"];
            if(self IsButtonPressed(SL_BUTTONS_ADS)) {
                self.ice_bindmenu_option["select"] += 1;
                wait 0.1;
            }
            if(self IsButtonPressed(SL_BUTTONS_ATTACK)) {
                self.ice_bindmenu_option["select"] += -1;
                wait 0.1;
            }
            if(self IsButtonPressed(SL_BUTTONS_USE)) {
                self thread BindMenu_Do_Selected_Option(); 
                while ( self IsButtonPressed(SL_BUTTONS_USE) ) {
                    wait 0.025;
                }
                continue;
            }
            if( self.ice_bindmenu_option["select"] > self.ice_bindmenu_option["max"] ) {
                self.ice_bindmenu_option["select"] = 0;
            }
            if( self.ice_bindmenu_option["select"] < 0 ) {
                self.ice_bindmenu_option["select"] = self.ice_bindmenu_option["max"];
            }
            if( old_select != self.ice_bindmenu_option["select"] ) {
                self thread BindMenu_Updater();
            }
        }
    } else {
        self.ice_bindmenu_open = undefined;
        if( isDefined( self.Menu_Notarget ) ) {
            if( !isDefined( self.ice_notarget_regular ) ) self.ignoreme = 0;
        }
        if(self.lui_saved == 1) {
            self.lui_saved = 0;
            self.lui_alerts = true;
        }
        wait 0.025;
        foreach( ui in  self.ice_bindmenu_shader) {
            ui destroy();
        }
        self notify("kill_fastmenu");
        self closeluimenu(level.fastmenu_handle);
    }
}

BindMenu_Draw_Shaders() {
    foreach( ui in  self.ice_bindmenu_shader) {
        ui destroy();
    }

    bind_x = -155;
    bind_y = -100;
    box_w = 98;
    box_h = 190;

    width_xOFF = (box_w/2) + bind_x;
    
    box = self createRectangle("CENTER", "CENTER", bind_x, bind_y, 10, 60, mBG_COLOR, 0, 0, "white"); 
    box FadeOverTime(.1);
    box.alpha = .55;
    box ScaleOverTime(.3, box_w, box_h);
    top = self createRectangle("CENTER", "CENTER", bind_x, bind_y - (box_h/2) - 2, box_w, 3, iceblue, 2, 0, "white");
    top FadeOverTime(.3);
    top.alpha = 1;
    bottom = self createRectangle("CENTER", "CENTER", bind_x, bind_y + (box_h/2) + 2, box_w, 3, iceblue, 2, 0, "white");
    bottom FadeOverTime(.3);
    bottom.alpha = 1;
    left = self createRectangle("CENTER", "CENTER", width_xOFF - (2 * box_w/2), bind_y, 3, 7 + box_h, iceblue, 2, 0, "white"); 
    left FadeOverTime(.1);
    left.alpha = 1;   
    right = self createRectangle("CENTER", "CENTER", width_xOFF, bind_y, 3, 7 + box_h, iceblue, 2, 0, "white"); 
    right FadeOverTime(.1);
    right.alpha = 1; 

    self.ice_bindmenu_shader["box"] = box;
    self.ice_bindmenu_shader["top"] = top;
    self.ice_bindmenu_shader["bottom"] = bottom;
    self.ice_bindmenu_shader["left"] = left;
    self.ice_bindmenu_shader["right"] = right;
}

BindMenu_Do_Selected_Option() {
    if(Bind_Option_Selected(0)) { thread godmode_toggle(); }
    if(Bind_Option_Selected(1)) { thread toggle_demi(); }
    if(Bind_Option_Selected(2)) { thread PO_Trigger(7); }
    if(Bind_Option_Selected(3)) { thread PlayerZombiePerksToggle(self); } 
    if(Bind_Option_Selected(4)) { thread UnlimitedSprint(); }
    if(Bind_Option_Selected(5)) { thread RefilAmmo(self); }
    if(Bind_Option_Selected(6)) { thread toggle_unlimited_ammo(); }
    if(Bind_Option_Selected(7)) { thread toggle_tombstone(); }
    if(Bind_Option_Selected(8)) { thread zmb_killaura(self); }
    if(Bind_Option_Selected(9)) { AdjustPoints(3000); }
    if(Bind_Option_Selected(10)) { thread NoTarget(); }
}

lui_fastmenu_draw(str_msg)
{
    self closeluimenu(level.fastmenu_handle);
    
    
    level.fastmenu_handle = self openluimenu("HudElementText");
    self setluimenudata(level.fastmenu_handle, "x", -230);
    self setluimenudata(level.fastmenu_handle, "y", 70);
    self setluimenudata(level.fastmenu_handle, "scale", 0.5);

    self setluimenudata(level.fastmenu_handle, "alignment", 2);
    self setluimenudata(level.fastmenu_handle, "width", 1280);
    self lui::set_color(level.fastmenu_handle, (1, 1, 1));

    self setluimenudata(level.fastmenu_handle, "text", str_msg);
    self waittill("kill_fastmenu");
	self closeluimenu(level.fastmenu_handle);
	level.fastmenu_handle = undefined;
}

BindMenu_Updater() { // hard coded to high hell
    
    if( !isDefined(self.ice_bindmenu_open) ) return;
    self.ice_bindmenu_option["String"] = "";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(0) ? "^2" + "Godmode \n"            : "^7" + "Godmode \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(1) ? "^2" + "Demi-God \n"           : "^7" + "Demi-God \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(2) ? "^2" + "Trigger PhoenixUP \n"     : "^7" + "Trigger PhoenixUP \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(3) ? "^2" + "Give All Perks \n"     : "^7" + "Give All Perks \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(4) ? "^2" + "Infinite Sprint \n"    : "^7" + "Infinite Sprint \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(5) ? "^2" + "Refill Ammo \n"        : "^7" + "Refill Ammo \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(6) ? "^2" + "Unlimited Ammo \n"     : "^7" + "Unlimited Ammo \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(7) ? "^2" + "Tombstone \n"          : "^7" + "Tombstone \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(8) ? "^2" + "Kill Aura \n"          : "^7" + "Kill Aura \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(9) ? "^2" + "+3000 Points \n"       : "^7" + "+3000 Points \n";
    self.ice_bindmenu_option["String"] +=  Bind_Option_Selected(10) ? "^2" + "No Target"              : "^7" + "No Target";

    self thread lui_fastmenu_draw(self.ice_bindmenu_option["String"]);
    
}

Bind_Option_Selected(val) {
    if( self.ice_bindmenu_option["select"] == val ) { return true; }
    else { return false; }
}