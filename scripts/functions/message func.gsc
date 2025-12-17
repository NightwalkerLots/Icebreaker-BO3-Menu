#include scripts\shared\hud_message_shared;
#include scripts\shared\popups_shared;
#include scripts\shared\hud_util_shared;

#define iceblue = self.icecolor;
#define messagecolor = self.messagecolor;

#define fadetime = 3;

Print_button_Loop() {
    level._ice_buttons = ["^BBUTTON_ZM_VIAL_ICON^", "^BBUTTON_UNLOCK_TOKEN^", "^BBUTTON_UNLOCK_TOKEN_CP^", "^BBUTTON_CRYPTO_KEY_ICON^", "^BBUTTON_COD_POINT_ICON^", "^BBUTTON_REGISTERED_SYMBOL^"];
   
    reset = 0;
    while(1) {
        wait 0.2;
        self.ice_button_loop["old_select"] = self.ice_button_loop["select"];
        self.ice_button_loop["select"] = RandomIntRange(0, 5);
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        if( self.ice_button_loop["select"] == self.ice_button_loop["old_select"] ) { self.ice_button_loop["select"] = RandomIntRange(0, 5); }
        i = level._ice_buttons[self.ice_button_loop["select"]];
        printforall(i + i + i + i + i + i + i);
        reset = (reset + 1);
        if(reset >= 12) return;
    }
}

Do_ButtonSpam( player = self ) {
    player thread Print_button_Loop();
}

print_origin(player) {
    S(Player.name + "^2 " + player.origin);
}

Print_Supported_Attachments() {
    w = self GetCurrentWeapon();
    i = MakeLocalizedString(w.name);
    m = "";
    foreach( a in w.supportedAttachments ) {
        m += a + "\n";
    }
    _error(m);
}

Print_Current_Weapon() {
    w = self GetCurrentWeapon();
    i = MakeLocalizedString(w.name);
    S(i); 
    return i;
}

ToggleHostNotivs(  ) {
    level.ice_host_notivs = isDefined(level.ice_host_notivs) ? undefined : true;
    if( isDefined( level.ice_host_notivs) ) { 
        S("Event notifications ^2Enabled"); 
        ActivateEventListener();
    }
    else { 
        S("Event notifications ^1Disabled"); 
        level notify("stop_all_event_listeners");
    }
}

LUI_createRectangle( alignment, x, y, width, height, rgb, shader, alpha, sort )
{
    if( !isDefined( self.shaderimage.size ) ) {
        size = 0;
    } else {
        size = self.shaderimage.size;
    }
    boxElem = self OpenLUIMenu( "HudElementImage" );
    //0 - LEFT | 1 - RIGHT | 2 - CENTER
    self SetLuiMenuData( boxElem, "alignment", alignment );
    self SetLuiMenuData( boxElem, "x", x );
    self SetLuiMenuData( boxElem, "y", y );
    self SetLuiMenuData( boxElem, "width", width );
    self SetLuiMenuData( boxElem, "height", height );
    self SetLuiMenuData( boxElem, "alpha", alpha );
    self SetLuiMenuData( boxElem, "material", shader );
    self SetLuiMenuData( boxElem, "sort", sort );
    self SetLuiMenuData( boxElem, "foreground", true );

    self SetLUIMenuData( boxElem, "red", rgb[0] );
    self SetLUIMenuData( boxElem, "green", rgb[1] );
    self SetLUIMenuData( boxElem, "blue", rgb[2] );
    self.shaderimage[size] = boxElem;
    return boxElem;
}

S(i, sound = true)
{ //most complicated shortcut made probs
    if(!isdefined(self.lui_alerts)) {
        self iPrintLnBold(i);
    }
    if( isDefined(level.var_48258012) ) {
        peg_function_d9064d69(i);
        return;
    }
    if(isdefined(self.lui_alerts)) {
        if(self laststand::player_is_in_laststand()) {
            self iPrintLnBold(i);
            self notify("kill_lui");
            self closeluimenu(level.scene_error_hud);
            
            return;
        }
        self thread lui_draw(i);
        if(sound == true) self playsoundtoplayer(self.ice_menuselect_sound, self);  
    }
}

SR(i) {
    if(!isdefined(self.lui_alerts)) {
        return self iPrintLnBold(i);
    }
    t = 0;
    self endon("kill_sr");
    while(t < 20) {
        wait 0.1;
        c = RandomIntRange(1, 7);
        if(c == lc) { c = RandomIntRange(1, 7); }
        if(c == lc) { c = RandomIntRange(1, 7); }
        if(c == lc) { c = RandomIntRange(1, 7); }
        if(c == lc) { c = RandomIntRange(1, 7); }
        lc = c;
        S("^" + c + i, false);
        t++;
        if(t == 20) return;
    }
}

progress_bar(name, speed) {
    self thread pbar_cleanup();
    self.ice_pbar["bar"] = self hud::createprimaryprogressbar();
    self.ice_pbar["bar"] hud::updatebar(0.01, speed);
    self.ice_pbar["speed"] = speed;
    t = ( speed - (2/speed) );
    done = speed - t;
    self.ice_pbar["texthud"] = newclienthudelem(self);
    self.ice_pbar["texthud"].alignx = "center";
    self.ice_pbar["texthud"].aligny = "middle";
    self.ice_pbar["texthud"].horzalign = "center";
    self.ice_pbar["texthud"].vertalign = "bottom";
    self.ice_pbar["texthud"].y = -350;
    self.ice_pbar["texthud"].foreground = 1;
    self.ice_pbar["texthud"].font = "default";
    self.ice_pbar["texthud"].fontscale = 2;
    self.ice_pbar["texthud"].alpha = 1;
    self.ice_pbar["texthud"].color = (1, 1, 1);
    self.ice_pbar["texthud"] settext(name);

    wait done;
    self thread pbar_cleanup();
}

pbar_cleanup() {
    self.ice_pbar["texthud"] Destroy();
    self.ice_pbar["bar"] hud::destroyelem();
}

P(player, i)
{
    player IPrintLnBold(i);
}

printforall(message)
{
    if(message && isDefined(message))
    iprintlnbold(message);
}

printforself(message)
{
    if(message && isDefined(message))
    S(message);
}

TW(message)
{
    self hud_message::hintMessage(message);
}

UserMessage(Message, player)
{
    foreach(Client in level.players)
    {
        Client iPrintLnBold(player.name+" "+Message);
    }
} 

UserMessage_self(Message, player)
{
    foreach(Client in level.players)
    {
        Client iPrintLnBold(player.name+" "+Message+" "+self.name);
    }
} 

Display_yes_message( method = "print" ) {
    random_messages = [ "Yes", "absolutely", "Sure", "For Sure", "affirmitive", "Yup", "I'm For it" ];
    i = Array::random(random_messages);

    if( method == "print" ) printforall(i);
    if( method == "hint" ) CustomHintText(i);
}

Display_no_message( method = "print" ) {
    random_messages = [ "No", "Absolutely Not", "That'll be a no", "Nope", "I don't think so", "Negative" ];
    i = Array::random(random_messages);

    if( method == "print" ) printforall(i);
    if( method == "hint" ) CustomHintText(i);
}

Display_maybe_message( method = "print" ) {
    random_messages = [ "Maybe", "Not sure", "Will have to think", "I'll think about it", "Hmm...", "Not sure on that" ];
    i = Array::random(random_messages);

    if( method == "print" ) printforall(i);
    if( method == "hint" ) CustomHintText(i);

}

Display_Random_ModMessage( method = "print" ) {
    level._ice_buttons = ["^BBUTTON_ZM_VIAL_ICON^ ", "^BBUTTON_UNLOCK_TOKEN^ ", "^BBUTTON_UNLOCK_TOKEN_CP^ ", "^BBUTTON_CRYPTO_KEY_ICON^ ", "^BBUTTON_COD_POINT_ICON^ ", "^BBUTTON_REGISTERED_SYMBOL^ "];
    b1 = Array::random(level._ice_buttons);
    b2 = Array::random(level._ice_buttons);
    b3 = Array::random(level._ice_buttons);
    b4 = Array::random(level._ice_buttons);
    b5 = Array::random(level._ice_buttons);
    c = RandomIntRange(1, 7);
    cc = "^" + c;
    random_messages = [ 
        "Still No ^2Pickles",
        "It's Just a prank bro",
        cc + "It's Just a prank bro",
        "^5WHO IS ^1HACKING???",
        "^5 ASK LIAM FOR THE ^1STORE^7!!",
        "^5ICEBREAKER V5 ^7Mod Menu!",
        "Welcome to my Lobby",
        cc + "Welcome to my Lobby",
        "All Players ^2Co-Hosted^7!",
        "They did surgey on a grape",
        cc + "They did surgey on a grape",
        "Do you Like my gaming chair?",
        cc + "Do you Like my gaming chair?",
        "^5Icebreaker ^7is the best menu",
        "Who wants some free ^BBUTTON_ZM_VIAL_ICON^?",
        "Who wants some free ^BBUTTON_COD_POINT_ICON^?",
        cc + b4 + b5 + b1 + b2 +  " Ayoo? " + b1 + b2 + b3 + b4,
        cc + b4 + b5 + b1 + b2 +  " Mad Cause Bad " + b1 + b2 + b3 + b4,
        cc + b4 + b5 + b1 + b2 +  " Who asked " + b1 + b2 + b3 + b4,
        cc + b4 + b5 + b1 + b2 +  " Cope " + b1 + b2 + b3 + b4,
        self.name + " is your host!!" + b2 + b3,
        b1 + b1 + " ^5ICEBREAKER V5 ^7" + b4 + b4,
        b1 + b1 + cc + " ICEBREAKER V5 ^7" + b4 + b4
    ];
    i = Array::random(random_messages);
    if( method == "print" ) printforall(i);
    if( method == "hint" ) CustomHintText(i);
}

Redraw_Quickui()
{
    if(isdefined(self.has_quick_ui) || isdefined(self.has_p_info))
    {
        foreach(ui in self.quick_ui)
        {
            ui destroy();
        }
        delta_height = 7;
        e_options    = 0;
        buffer       = 0;
        starter      = 0;
        
        if(isdefined(self.has_godmode)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.unlimited_ammo)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.UnlimitedSprint)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.FreeStuff)) {
            delta_height += 5;
            e_options++;
        }  
        if(e_options == 4) buffer = 6;
        if(e_options == 0) starter = 6;
        
        parent_xPOS = -300; 
        parent_yPOS = -70; 
        p_info_x = 0;
        p_info_y = 0;
        
        width  = 135;  //160
        
        
        if(isDefined(self.has_p_info)) {
            width = 170;
            parent_xPOS  = -280;
            parent_yPOS  = -67; 
            p_info_x     = -20;
            p_info_y     = 10;
            delta_height = 70;
            e_options    = 4;
        }
        height = 70 + delta_height  + (4 * e_options); //125
        width_xOFF = (width/2) + parent_xPOS;
        test_h = (delta_height / 2 ) + e_options + buffer ;
        wait .1;
        box = self createRectangle("CENTER", "CENTER", parent_xPOS + quick_xOFF, parent_yPOS + quick_yOFF - 3, 60, 20, mBG_COLOR, 0, 0, "white"); 
        box FadeOverTime(.1);
        box.alpha = .55;
        box ScaleOverTime(.3, width, height);
        bottom = self createRectangle("CENTER", "CENTER", (parent_xPOS -1) + quick_xOFF, parent_yPOS - (height/2) + quick_yOFF - 3, width, 3, iceblue, 2, 0, "white");
        bottom FadeOverTime(.3);
        bottom.alpha = 1;
        right        = self createRectangle("CENTER", "CENTER", width_xOFF + quick_xOFF , parent_yPOS + quick_yOFF - 3, 3, 2 + height, iceblue, 2, 0, "white");
        right FadeOverTime(.1);
        right.alpha =1;    
        top = self createRectangle("CENTER", "CENTER", (parent_xPOS -1) + quick_xOFF, parent_yPOS + (height/2) + quick_yOFF - 3, width, 3, iceblue, 2, 0, "white"); 
        top.alpha FadeOverTime(.1);
        top.alpha = 1;   
        left = self createRectangle("CENTER", "CENTER", width_xOFF - (2* width/2) + quick_xOFF, parent_yPOS + quick_yOFF - 3, 3, 2 + height, iceblue, 2, 0, "white"); 
        left FadeOverTime(.1);
        left.alpha = 1;   
        text       = self createText("default", 1.1, 1, Update_QuickString(), "TOPLEFT", "MIDDLE", parent_xPOS + quick_xOFF + -45 + p_info_x, parent_yPOS + quick_yOFF + -30 - test_h - ((delta_height / 4) - 2) + p_info_y, 0, quickcolor);
        text FadeOverTime(.1);
        text.alpha = 1;

        self.quick_ui["box"] = box; 
        self.quick_ui["right"] = right;
        self.quick_ui["left"] = left; 
        self.quick_ui["top"] = top;
        self.quick_ui["bottom"] = bottom;
        self.quick_ui["text"] = text;
    }
    wait 0.6;
    thread Do_QuickUIupdate();
    thread Do_QuickUI_Listener();
    //self.quick_cooldown = undefined;
}

crosshair(bool, value) {
    if(!isdefined(self.cross_size_vertical)) {self.cross_size_vertical = 10;}
    if(!isdefined(self.cross_size_horizontal)) {self.cross_size_horizontal = 10;}
    if(!Isdefined(self.cross_thickness)) {self.cross_thickness = 1;}
    
    if(!IsDefined(self.cross_color)) {self.cross_color = iceblue;}
    
    
    if(bool == 1) { //turn on
        if(!isdefined(self.draw_crosshair)) {
            S("Crosshair is now ^2ON");
            self.draw_crosshair = true;
            SetDvar("cg_drawCrosshair", 0);
            vertical = self createRectangle("CENTER", "CENTER", 0, 0, self.cross_thickness, self.cross_size_vertical, self.cross_color, 0, 0, "white");
            vertical FadeOverTime(.3);
            vertical.alpha = 1; 
            
            horizontal = self createRectangle("CENTER", "CENTER", 0, 0, self.cross_size_horizontal, self.cross_thickness, self.cross_color, 0, 0, "white");
            horizontal FadeOverTime(.3);
            horizontal.alpha = 1; 
            self.crosshair_ui["vertical"] = vertical;
            self.crosshair_ui["horizontal"] = horizontal;
        } else {
            S("Crosshair is now ^1OFF");
            foreach(ui in self.crosshair_ui)
            {
                ui destroy();
            }  
            SetDvar("cg_drawCrosshair", 1);
            self.draw_crosshair = undefined;
        }
    }
    if(bool == 2) { //change color
        self.cross_color = value;
        if(isdefined(self.crosshair_ui)) {
            foreach(elm in Array("vertical","horizontal"))
            {
                self.crosshair_ui[elm] ChangeColor(value);
            }
        }
    }
    if(bool == 3) { //change length
        if(value == 0) { //length increase
            self.cross_size_vertical   = (self.cross_size_vertical + 1);
            self.cross_size_horizontal = (self.cross_size_horizontal + 1);
            S("Length is now ^2" + self.cross_size_horizontal);
            if(isdefined(self.crosshair_ui)) {
                thread crosshair(20, 0);
            }
        }
        if(value == 1) { //length decrease
            self.cross_size_vertical   = (self.cross_size_vertical - 1);
            self.cross_size_horizontal = (self.cross_size_horizontal - 1);
            S("Length is now ^2" + self.cross_size_horizontal);
            if(isdefined(self.crosshair_ui)) {
                thread crosshair(20, 0);
            }
        }
    }
    if(bool == 4) { //change thickness
        if(value == 0) { //thickness increase
            self.cross_thickness = (self.cross_thickness + 1);
            S("Thickness is now ^2" + self.cross_thickness);
            if(isdefined(self.crosshair_ui)) {
                thread crosshair(20, 0);
            }
        }
        if(value == 1) { //thickness decrease
            self.cross_thickness = (self.cross_thickness - 1);
            S("Thickness is now ^2" + self.cross_thickness);
            if(isdefined(self.crosshair_ui)) {
                thread crosshair(20, 0);
            }
        }
    }
    
    
    if(bool == 20) { //redraw crosshair
        foreach(ui in self.crosshair_ui)
        {
            ui destroy();
        } 
        vertical = self createRectangle("CENTER", "CENTER", 0, 0, self.cross_thickness, self.cross_size_vertical, self.cross_color, 0, 0, "white");
        vertical FadeOverTime(.7);
        vertical.alpha = 1; 
        
        horizontal = self createRectangle("CENTER", "CENTER", 0, 0, self.cross_size_horizontal, self.cross_thickness, self.cross_color, 0, 0, "white");
        horizontal FadeOverTime(.7);
        horizontal.alpha = 1; 
        self.crosshair_ui["vertical"] = vertical;
        self.crosshair_ui["horizontal"] = horizontal;
    }
}

//rec   align, relative, x, y, width, height, color, sort, alpha, shader
//text   font,fontSize, sorts, text, align, relative, x, y, alpha, color
toggle_quick_ui()
{
    if(!isdefined(self.has_quick_ui))
    {
        foreach(ui in self.quick_ui)
        {
            ui destroy();
        }
        
        delta_height = 7;
        e_options    = 0;
        buffer       = 0;
        starter      = 0;
        if(isdefined(self.has_godmode)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.unlimited_ammo)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.UnlimitedSprint)) {
            delta_height += 5;
            e_options++;
        }  
        if(isdefined(self.FreeStuff)) {
            delta_height += 5;
            e_options++;
        }  
        if(e_options == 4) buffer = 6;
        if(e_options == 0) starter = 6;
        
        parent_xPOS = -300; 
        parent_yPOS = -70; 

        height = 70 + delta_height  + (4 * e_options); //125
        width  = 135;  //160
        test_h = (delta_height / 2 ) + e_options + buffer ;

        width_xOFF = (width/2) + parent_xPOS;
        wait .1;
        box = self createRectangle("CENTER", "CENTER", parent_xPOS + quick_xOFF, parent_yPOS + quick_yOFF - 3, 60, 20, mBG_COLOR, 0, 0, "white"); 
        box FadeOverTime(.1);
        box.alpha = .55;
        box ScaleOverTime(.3, width, height);
        bottom = self createRectangle("CENTER", "CENTER", (parent_xPOS -1) + quick_xOFF, parent_yPOS - (height/2) + quick_yOFF - 3, width, 3, iceblue, 2, 0, "white");
        bottom FadeOverTime(.3);
        bottom.alpha = 1;
        right        = self createRectangle("CENTER", "CENTER", width_xOFF + quick_xOFF , parent_yPOS + quick_yOFF - 3, 3, 2 + height, iceblue, 2, 0, "white");
        right FadeOverTime(.1);
        right.alpha =1;    
        top = self createRectangle("CENTER", "CENTER", (parent_xPOS -1) + quick_xOFF, parent_yPOS + (height/2) + quick_yOFF - 3, width, 3, iceblue, 2, 0, "white"); 
        top.alpha FadeOverTime(.1);
        top.alpha = 1;   
        left = self createRectangle("CENTER", "CENTER", width_xOFF - (2* width/2) + quick_xOFF, parent_yPOS + quick_yOFF - 3, 3, 2 + height, iceblue, 2, 0, "white"); 
        left FadeOverTime(.1);
        left.alpha = 1;   
        text       = self createText("default", 1.1, 1, Update_QuickString(), "TOPLEFT", "MIDDLE", parent_xPOS + quick_xOFF + -45, parent_yPOS + quick_yOFF + -30 - test_h, 0, quickcolor);
        text FadeOverTime(.1);
        text.alpha = 1;


        self.quick_ui["box"] = box; 
        self.quick_ui["right"] = right;
        self.quick_ui["left"] = left; 
        self.quick_ui["top"] = top;
        self.quick_ui["bottom"] = bottom;
        self.quick_ui["text"] = text;
        
        //self.save_quick_ui_state = true;
        S("Quick Mods UI ^2ON");
        self.has_quick_ui = true;
        thread Do_QuickUIupdate();
        thread Do_QuickUI_Listener();
    }
    else 
    {
        S("Quick Mods UI ^1OFF");
        self notify("kill_quickUI");
        foreach(ui in self.quick_ui)
        {
            ui destroy();
        }
        //self.save_quick_ui_state = undefined;
        self.has_quick_ui = undefined;
    }
}

Do_QuickUI_Listener() {
    self endon("kill_quickUI");
    while(isdefined(self.has_quick_ui)) {
        self waittill("update_quickUI");
        self.quick_cooldown = true;
        foreach(ui in self.quick_ui)
        {
            ui destroy();
        }
        wait .025;
        thread Redraw_Quickui();
        thread QuickCooldown_set();
        self notify("kill_quickUI");
    }
}

Do_QuickUIupdate()
{
    self endon("kill_quickUI");
    while(isdefined(self.has_quick_ui))
    {
        wait .4;
        if(!isdefined(self.quick_cooldown))
        {
            //self.quick_cooldown = true;
            //self.quick_ui["text"] SetText(self quickMenuStringUpdate());
            self.quick_ui["text"] SetText( Update_QuickString() );
        }
    }
}

QuickCooldown_set()
{
    wait 0.4;
    self.quick_cooldown = undefined;
}

Update_QuickString()
{
    self.quickstring = "";
    if( !isDefined( self.ice_protections ) ) { p = 0; } else { p = self.ice_protections.size; }
    if(isdefined(self.has_godmode)) self.quickstring += "Godmode : ^2ON\n";
    if(isdefined(self.unlimited_ammo)) self.quickstring += "^7Unlimited Ammo : ^2ON\n";
    if(isdefined(self.UnlimitedSprint)) self.quickstring += "^7Unlimited Sprint : ^2ON\n";
    if(isdefined(self.FreeStuff)) self.quickstring += "^7Free Shopping : ^2ON\n";
    
    self.quickstring += "^7Ignore Me : ^1" + self.ignoreme + "\n";
    self.quickstring += ("^7Health : ^1" + self.health + "\n");
    self.quickstring += ("^7Protections : ^1" + p + "\n");
    self.quickstring += ("^7Perks : ^1" + self.num_perks + "\n");
    //self.quickstring += ("^7Zombie Count : ^1" + getZombz().size + "\n");
    //self.quickstring += ("^7Zombies Left : ^1" + level.zombie_total);
    return self.quickstring;
}

quickMenuStringUpdate()
{
    boolAry = [];//leave empty
    textAry = [];//leave empty
    
    boolAry = [ isDefined( self.has_godmode ),isDefined( self.unlimited_ammo ),isDefined( self.UnlimitedSprint ),isDefined( self.FreeStuff ),isDefined( self.ice_notarget_regular ), "zmcounter", "health", "killcount" /*, isDefined( variable )*/ ];
    textAry = [ "Godmode", "Unlimited Ammo:", "Unlimited Sprint:", "Free Shopping:", "No Target:", "Zombies Left: ^5", "^7Health^7 :^1 ", "^7Kill Count :^1 " /*, "String"*/];

    self.quickstring = "";
    for(i=0;i<boolAry.size;i++) 
    {
        if(boolAry[i]=="zmcounter"){
            self.quickstring += textAry[i]+getZombz().size+"\n";
        }
        else if(boolAry[i]=="health"){
            self.quickstring += textAry[i]+ self.health +"\n";
        }
        else if(boolAry[i]=="killcount"){
            killcount = isdefined(self.killcount) ? self.killcount : 0;
            self.quickstring += textAry[i]+killcount+"\n";
        }
        else if(!isDefined( boolAry[i] ) || !boolAry[i])
            self.quickstring += textAry[i]+ " ^1OFF^7 \n";
        else if(boolAry[i] == true)
            self.quickstring += textAry[i]+ " ^2ON^7 \n";        
    }
    self thread QuickCooldown_set();
    S("Quick Updated");
    return self.quickstring;
}

toggle_ui_message()
{
    if(!isdefined(self.has_ui_test))
    {
        self.messagecolor = color(0xffffff);
        S("UI Message ^2ON");
        self.has_ui_test = true;
    }
    else 
    {
        S("UI Message ^1OFF");
        self.has_ui_test = undefined;
        foreach(player in level.players)
        {
            player.element_2 destroy();
        }
        if(isdefined(self.has_ui_rainbow))
        {
            thread toggle_ui_rainbow();
        }
    }
}

toggle_ui_rainbow()
{
    if(!isdefined(self.has_ui_rainbow))
    {
        if(isdefined(self.has_ui_test))
        {
            S("UI Rainbow ^2ON");
            self.has_ui_rainbow = true;
            thread do_rainbow_message1();
        }
        else 
        {
            S("^1MUST HAVE UI MESSAGE ENABLED");
        }
    }
    else 
    {
        S("UI Rainbow ^1OFF");
        self.has_ui_rainbow = undefined;
        self.messagecolor = color(0xffffff);
    }
}

ice_client_print(string, player = self) {
    ClientPrint(player, string);
}

do_rainbow_message1()
{
    while(isdefined(self.has_ui_rainbow))
    {
        foreach(player in level.players)
        {
            m_Red   = randomint( 255 );
            m_Green = randomint( 255 );
            m_Blue  = randomint( 255 );

            message_rgb = color_rgb(m_Red, m_Green, m_Blue);
            player.element_2 ChangeColor(message_rgb);
            wait .6;
        }
    }
}

toggle_zc_bind( player = self ) {
    if( !isDefined( player.zc_bind ) ) {
        player.zc_bind = true;
        thread S("Zombie Count Bind ^2Enabled");
        player iPrintLnBold("Press ^1Interact ^7to print zombies left");

        while( isDefined( player.zc_bind ) ) {
            if( !isDefined( player.zc_bind ) ) return;
            while( !IsButtonPressed( SL_BUTTONS_USE ) ) wait 0.1;
            if( !isDefined( player.zc_bind ) ) return;
            if( IsButtonPressed( SL_BUTTONS_USE ) && !isDefined(player.isOpen) ){
                i = ( level.zombie_total + getZombz().size );
                thread S("^1"+ i +" ^7Zombies Left");
            }
            wait 2;
        }
    } else {
        player.zc_bind = undefined;
        S("Zombie Count Bind ^1Disabled");
    }
}

ice_rainbow_discord_advert( elm ) {
    while( isDefined(level.ice_discord_advert) ) {
        if( !isDefined(level.ice_discord_advert) ) return;
        Red   = randomint( 255 );
        Green = randomint( 255 );
        Blue  = randomint( 255 );
        rainbow = color_rgb(Red, Green, Blue);
        elm ChangeColor(rainbow);
        wait 1;
    }
}

ice_display_discord_advert(  ) {
    if( !isDefined( level.ice_discord_advert ) ) {
        level.ice_discord_advert = true;
        message = "Icebreaker V5 - Discord.gg/e6GKUsbFaE";
        foreach( p in level.players ) {
            elm = p createText("small", 1, 1.5, message, "CENTER", "CENTER", 0, -233, 0, (1,1,1));
            elm FadeOverTime(fadetime);
            elm.alpha = 1;
            p thread ice_rainbow_discord_advert( elm );
            p.ice_discord_advert_text = elm; 
        }
        S("Discord Advert ^2Enabled");
    } else {
        level.ice_discord_advert = undefined;
        S("Discord Advert ^1Disabled");
        foreach(p in level.players) {
            p.ice_discord_advert_text destroy();
        }
    }
}

//font,fontSize, sorts, text, align, relative, x, y, alpha, color
quickbind_instructions_draw( bool = true ) {
    fadetime = int(1);
    bind3 = self.ice_keybind3;
    bind2 = self.ice_keybind2;
    message = "^5QuickBinds ^7: ^5Press ^1[{+actionslot 4}] ^5for " + MakeLocalizedString(bind3) + " ^7/ ^1[{+actionslot 2}] ^5for " + MakeLocalizedString(bind2);
    message = MakeLocalizedString(message);
    if( bool ) {
        if( !isDefined( level.ice_game_started ) ) { while( level.ice_game_started != 1 ) wait 0.5; }
        elm = self createText("small", 1, 1, message, "CENTER", "CENTER", 0, 235, 0,(1,1,1));
        self.quickbindtext = elm;
        elm FadeOverTime(fadetime);
        elm.alpha = 1;
    } else {
        if( !isDefined(self.quickbindtext) ) return;
        elm = self.quickbindtext;
        elm FadeOverTime(fadetime);
        elm.alpha = 0;
        wait 1.1;
        elm destroy();
        self.quickbindtext = undefined;
    }
}

//align, relative, x, y, width, height, color, sort, alpha, shader
do_menu_welcome()
{
    boxblack = self createRectangle("CENTER", "CENTER", 0, 190, 100, 10, (0,0,0), 0, 0, "white"); 
    top_line = self createRectangle("CENTER", "CENTER", 0, 165, 90, 1, self.icecolor, 1, 0, "white");
    bottom_line = self createRectangle("CENTER", "CENTER", 0, 217, 90, 1, self.icecolor, 1, 0, "white");

    boxblack FadeOverTime(fadetime);
    boxblack.alpha = 0.55; 
    boxblack ScaleOverTime(1.5, 390, 50);

    top_line FadeOverTime(fadetime);
    top_line.alpha = 0.75; 
    top_line ScaleOverTime(1.5, 390, 5);

    bottom_line FadeOverTime(fadetime);
    bottom_line.alpha = 0.75; 
    bottom_line ScaleOverTime(1.5, 390, 5);
    wait .10;
    welcome1 = self CustomFadeTop("WELCOME^7 " + self.name + " ^7TO ^5ICEBREAKER V5");
    wait .75;
    welcome4 = self CustomFadeTop("^5Press ^2[{+speed_throw}]^5 AND ^2[{+melee}]^5 to ^2OPEN");
    wait .75;
    welcome2 = self CustomFadeTop("^5Discord.gg/UQ56g9a");
    wait .75;
    welcome3 = self CustomFadeTop("^5DEVELOPED BY ^2NIGHTWALKERLOTS");
    wait .75;
    boxblack FadeOverTime(1.7);
    boxblack.alpha = 0;
    boxblack ScaleOverTime(1.7, 100, 10);

    top_line ScaleOverTime(1.7, 10, 5);
    top_line FadeOverTime(fadetime);
    top_line.alpha = 0; 

    bottom_line ScaleOverTime(1.7, 10, 5);
    bottom_line FadeOverTime(fadetime);
    bottom_line.alpha = 0; 
    wait 3;
    bottom_line destroy();
    top_line    destroy();
    boxblack    destroy();
    welcome1    destroy();
    welcome2    destroy();
    welcome3    destroy();
    welcome4    destroy();
    wait .1;

}

CustomHintText( text, show_for_time = 5, font_scale = 1.75, ypos = 340 ) {
    foreach(player in getplayers())
	{
		player thread zm_equipment::show_hint_text(text, show_for_time, font_scale, ypos);
	}
}

HostHintText1( text, show_for_time = 5, font_scale = 1.4, ypos = 340 ) {
    foreach(player in getplayers()) {
       if( player IsHost() ) {
            player notify("hide_equipment_hint_text");
            wait 0.01;
            player zm_equipment::show_hint_text(text, show_for_time, font_scale, ypos);
       }
    }
}

HostHintText(text, player = undefined) {
    if( isDefined( player ) ) {
        name = CleanName(player.name);
        text = ( name + " " + text );
    }
    self thread HostHintText2(text);
}

HostHintText2(text, show_for_time = 5, font_scale = 1.4, xpos = -400, ypos = -85 ) {
    i = self.notifications["text"].size;
    if( isDefined( self.notifications["text"] ) ) {
        foreach( ui in self.notifications["text"] ) {
            ui MoveOverTime(0.5);
            ui.y = ui.y - 14;
        }
    } else {
        i = 0; 
    }
    text = self createText("default", font_scale, 1, text, "TOPLEFT", "MIDDLE", xpos, ypos, 1, quickcolor);
    self.notifications["text"][i] = text;
    thread AutoDelHud( self.notifications["text"][i], 9 );

    //iPrintLnBold(i);
}

AutoDelHud( elm, time = 5 ) {
    wait time;
    elm FadeOverTime(1);
    elm.alpha = 0;
    wait 2;
    elm destroy();
}

CustomFadeTop(message)
{
    element4 = self createText("default", 1.8, 1, message, "CENTER", "CENTER", 0, 190, 0,(1,1,1));
    element4 FadeOverTime(fadetime);
    element4.alpha = 1;
    wait 4;
    element4 FadeOverTime(fadetime);
    element4.alpha = 0;
    wait 3;
    element4 destroy();
}
//font,fontSize, sorts, text, align, relative, x, y, alpha, color
CreateTextCustomFade(message)
{
    if(isdefined(self.has_ui_test))
    {
        thread toggle_ui_message();
    }
    if(!isdefined(self.elmfade))
    {
        foreach(player in level.players)
        {
            if(!isdefined(player.elmfade))
            {
                player.elmfade = true; 
                player.element3 destroy();
                player.element3 = player createText("default", 5.0, 0, message, "CENTER", "CENTER", 0, 100, 0,(1,1,1));
                player.element3 FadeOverTime(fadetime);
                player.element3.alpha = 1;
                wait 4;
                player.element3 FadeOverTime(fadetime);
                player.element3.alpha = 0;
                wait 3;
                player.elmfade = undefined;
                player.element3 destroy();
            }
        }
    }
    else 
    {
        S("^1FADE MESSAGE ALREADY HAPPENING");
    }
}

createTextfade(font, fontSize, text, align, relative, sorts, x, y)
{
    text = hud::createFontString(font, fontSize);
    text hud::setPoint(align, relative, x, y);
    text settext(text);
    fadetime = 3;
    text.alpha = 1;
    text.color = iceblue;
    text.sort = sorts;
    text FadeOverTime(fadetime);
    wait 2;
    if( isDefined(text) )
    return;
    text FadeOverTime(fadetime);
    text.alpha = 0;
}

CreateTextCustom(message)
{
    if(isdefined(self.has_ui_test))
    {
        foreach(player in level.players)
        {
            player.element_2 destroy();
            player.element_2 = player createText("default", 5.0, 0, message, "CENTER", "CENTER", 0, 100, 1, messagecolor);
        }
    }
    else
    {
        S("^1MUST HAVE UI MESSAGES ON");
    }

}

Do_CustomMessage_UI(mode, letter) 
{
    //add letter
    if(mode == 0) {
        if(isdefined(self.has_ui_test))
        {
            if(!IsDefined(self.messagecustom))
            {
                self.messagecustom = "";
            }
            self.messagecache = self.messagecustom;
            self.messagecustom += letter;
            message               = self.messagecustom;
            
            foreach(player in level.players)
            {
                player.element_2 destroy();
                player.element_2 = player createText("default", 5.0, 0, message, "CENTER", "CENTER", 0, 100, 1, messagecolor);
            }
        }
        else
        {
            S("^1MUST HAVE UI MESSAGES ON");
        }
    }
    //reset custom message
    if(mode == 1) {
        self.messagecustom = "";
        if(IsDefined(self.has_ui_test)) {
            foreach(player in level.players)
            {
                if(IsDefined(player.element_2))
                player.element_2 destroy();
                player.element_2 = player createText("default", 5.0, 0, message, "CENTER", "CENTER", 0, 100, 1, messagecolor);
            }
        }
    }
    // backspace
    if(mode == 2) {
        self.messagecustom = self.messagecache;
        message            = self.messagecustom;
        if(IsDefined(self.has_ui_test)) {
            foreach(player in level.players)
            {
                if(IsDefined(player.element_2))
                player.element_2 destroy();
                player.element_2 = player createText("default", 5.0, 0, message, "CENTER", "CENTER", 0, 100, 1, messagecolor);
            }
        }
    }
}

createText(font,fontSize, sorts, text, align, relative, x, y, alpha, color)
{
    uiElement = hud::createFontString(font, fontSize);
    uiElement hud::setPoint(align, relative, x, y);
    uiElement settext(text);
    uiElement.sort = sorts;
    uiElement.color = messagecolor;
    uiElement.archived = true;
    uiElement.hidewheninmenu = true;
    if( isDefined(alpha) )
        uiElement.alpha = alpha;
    return uiElement;
}

createRectangle(align, relative, x, y, width, height, color, sort, alpha, shader)
{
    uiElement = newClientHudElem( self );
    uiElement.elemType = "bar";
    uiElement.width = width;
    uiElement.height = height;
    uiElement.xOffset = 0;
    uiElement.yOffset = 0;
    uiElement.hidewheninmenu = true;
    uiElement.children = [];
    uiElement.sort = sort;
    uiElement.color = color;
    uiElement.alpha = alpha;
    uiElement.archived = false;
    uiElement hud::setParent( level.uiParent );
    uiElement setShader( shader, width , height );
    uiElement.hidden = false;
    uiElement hud::setPoint(align,relative,x,y);
    return uiElement;

}

twforall(message)
{
    if(isdefined(self.hinthud))
    {
        S("^1MUST TURN OFF MENU PROMO FIRST");
    }
    else
    {
        self thread twforall2(message);
    }
}

twforall2(message)
{
    if(message && isDefined(message))
    tw(message);
}

MenuCredit()
{
    iPrintLnBold("Welcome to ^5ICEBREAKER V5");
    wait 2;
    iPrintLnBold("Base code by ^2Serious.");
    wait 2;
    iPrintLnBold("Created by ^5NightwalkerLots");
}

TWMenuCredit(message)
{
    if(isdefined(self.hinthud))
    {
        S("^1MUST TURN OFF MENU PROMO FIRST");
    }
    else
    {
        self thread TWMenuCredit2(message);
    }
}

TWMenuCredit2(message)
{
    tw("Welcome to ^5ICEBREAKER V5");
    wait 7;
    tw("Base code by ^2serious");
    wait 7;
    tw("Created by ^5NightwalkerLots");
}

