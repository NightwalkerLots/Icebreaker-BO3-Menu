PrintOptionTip( menu = self.submenu ) {
    if( !isDefined(self.Menu_Instructions) ) return;
    if( isDefined(self.has_custom_pos) ) return;
    wait 0.025;
    cursor = self GetCursor(menu);
    option = self GetOption(cursor, menu);
    f = option.f; // The function the option calls
    n = option.o; // The option name
    tip = option.t; // The option's description
    if( tip == "submenu" ) return;
    if( !isDefined( tip ) || !isDefined( option.t ) ) {
        tip = "Option Description";
    }

    if( !isDefined( self.ice_tooltip_text ) ) {
        tooltip_text = self createText("default", 1.0, 1, "^5"+ n + " : ^7"+ tip, "TOPLEFT", "MIDDLE", 185, -200, 1, quickcolor);
        self.ice_tooltip_text = tooltip_text;
        return;
    }

    self.ice_tooltip_text SetText("^5"+ n + " : ^7"+ tip);
    //iPrintLnBold("^5"+ n + " : ^7"+ tip);
}