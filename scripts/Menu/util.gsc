/*
    serious bo3 utility
    youtube.com/anthonything
    
    Note: Please remember to thread SeriousUtil() in your init function, or some functions will not work correctly.
*/

#include scripts\shared\hud_util_shared;
#include scripts\shared\hud_shared;

#region Defines
    #define SL_BEGIN_ARCHIVE = 19;

    #region buttons
    #define SL_BUTTONS_AS_1   = 0x0;
    #define SL_BUTTONS_AS_2   = 0x1;
    #define SL_BUTTONS_AS_3   = 0x2;
    #define SL_BUTTONS_AS_4   = 0x3;
    #define SL_BUTTONS_JUMP   = 0x4;
    #define SL_BUTTONS_STANCE = 0x5;
    #define SL_BUTTONS_SPRINT = 0x6;
    #define SL_BUTTONS_WNEXT  = 0x7;
    #define SL_BUTTONS_USE    = 0x8;
    #define SL_BUTTONS_MELEE  = 0x9;
    #define SL_BUTTONS_ADS    = 0xA;
    #define SL_BUTTONS_ATTACK = 0xB;
    #define SL_BUTTONS_TAC    = 0xC;
    #define SL_BUTTONS_FRAG   = 0xD;
    #endregion
#endregion

#region Functions
    
// [CALLER] Player
// [Name] Option name text. {Name} On, Off
// [OnFunc] Function to invoke when enabled
// [OffFunc] Function to invoke when disabled
// [Entity?] Object to call the functions on.
// [a-e] Optional Target Arguments
// Synchronously toggle a variable on an entity.
SimpleToggle(Name, OnFunc, OffFunc, Entity = self, a, b, c, d, e)
{
    if(!isdefined(Entity.togglevars))
        Entity.togglevars = [];
        
    Entity.togglevars[Name] = !bool(Entity.togglevars[Name]);
    
    Entity thread ExecOption(Entity.togglevars[Name] ? OnFunc : OffFunc, array(a, b, c, d, e));
    S(Name + (Entity.togglevars[Name] ? " ^2Enabled" : " ^1Disabled"));
}

lookPos( dist = 99999, type = "position") 
{ 
    angles = anglesToForward( self getPlayerAngles() );
    return bullettrace( self getEye(), self getEye() + vectorScale(angles, dist), false, self )[ type ]; 
} 

LoadBinds( ) {
    level.ice_binds_array = [ SL_BUTTONS_AS_1, SL_BUTTONS_AS_2, SL_BUTTONS_AS_3, SL_BUTTONS_AS_4, SL_BUTTONS_JUMP, SL_BUTTONS_STANCE, SL_BUTTONS_SPRINT, SL_BUTTONS_WNEXT, SL_BUTTONS_USE, SL_BUTTONS_MELEE, SL_BUTTONS_ADS, SL_BUTTONS_ATTACK, SL_BUTTONS_TAC, SL_BUTTONS_FRAG ];
    level.ice_bind_string = [ "[{+actionslot 1}]", "[{+actionslot 2}]", "[{+actionslot 3}]", "[{+actionslot 4}]", "[{+gostand}]", "[{+stance}]", "[{+breath_sprint}]", "[{weapnext}]", "Use Button", "[{+melee}]", "[{+speed_throw}]", "[{+attack}]", "[{+smoke}]", "[{+frag}]"];
}


// [CALLER] player
// [Name] Name of the option
// Return the toggle state of an option
GetToggleState(Name)
{
    if(!isdefined(self.togglevars))
        return false;
    return bool(self.togglevars[Name]);
}

// [Caller] Entity
// [SYNCHRONOUS]
// [f] Function to invoke
// [a] Args
ExecOption(f, a)
{
    if(!isdefined(f))
        return;
     
    if(!isdefined(a))
        a = [];
        
    if(!isarray(a))
        a = [];
        
    switch(true)
    {
        case isdefined(a[9]): self [[f]](a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7], a[8], a[9]); break;
        case isdefined(a[8]): self [[f]](a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7], a[8]); break;
        case isdefined(a[7]): self [[f]](a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]); break;
        case isdefined(a[6]): self [[f]](a[0], a[1], a[2], a[3], a[4], a[5], a[6]); break;
        case isdefined(a[5]): self [[f]](a[0], a[1], a[2], a[3], a[4], a[5]); break;
        case isdefined(a[4]): self [[f]](a[0], a[1], a[2], a[3], a[4]); break;
        case isdefined(a[3]): self [[f]](a[0], a[1], a[2], a[3]); break;
        case isdefined(a[2]): self [[f]](a[0], a[1], a[2]); break;
        case isdefined(a[1]): self [[f]](a[0], a[1]); break;
        case isdefined(a[0]): self [[f]](a[0]); break;
        default: self [[f]](); break;
    }
}
    
// [CALLER] player
// [button] The button to check. See Defines->Buttons for the list of buttons available.
// determine if a player has pressed a given button.
IsButtonPressed(button)
{
    // builtins
    switch(button)
    {
        case SL_BUTTONS_AS_1:
            return self ActionSlotOneButtonPressed();
        case SL_BUTTONS_AS_2:
            return self ActionSlotTwoButtonPressed();
        case SL_BUTTONS_AS_3:
            return self ActionSlotThreeButtonPressed();
        case SL_BUTTONS_AS_4:
            return self ActionSlotFourButtonPressed();
        case SL_BUTTONS_JUMP:
            return self JumpButtonPressed();
        case SL_BUTTONS_STANCE:
            return self StanceButtonPressed();
        case SL_BUTTONS_SPRINT:
            return self SprintButtonPressed();
        case SL_BUTTONS_WNEXT:
            return self changeseatbuttonpressed();
        case SL_BUTTONS_USE:
            return self UseButtonPressed();
        case SL_BUTTONS_MELEE:
            return self MeleeButtonPressed();
        case SL_BUTTONS_ADS:
            return self AdsButtonPressed();
        case SL_BUTTONS_ATTACK:
            return self AttackButtonPressed();
        case SL_BUTTONS_TAC:
            return self SecondaryOffhandButtonPressed();
        default:
            return self FragButtonPressed();
    }
    
    // shouldnt be possible but may as well
    return false;
}

// [CALLER] none
// [variable] the variable to convert into a bool
// Safely determine if the input variable is true
bool(variable)
{
    return isdefined(variable) && int(variable);
}

Is_True(boolVar)
{
    if(!isDefined(boolVar) || !boolVar)
        return false;
    
    return true;
}

removeFromArray( array, text )
{
    new = [];
    foreach( index in array )
    {
        if( index != text )
            new[new.size] = index;
    }      
    return new; 
}

GobblegumName(name)
{
    return TableLookupIString("gamedata/stats/zm/zm_statstable.csv", 4, name, 3);
}

// [CALLER] none
// [variable] the variable to convert to an integer
// Safely convert a variable to an integer (will never return undefined)
integer(variable)
{
    if(!isdefined(int(variable)))
        return 0;
        
    return int(variable);
}

// [CALLER] player
// [shader] The shader to draw (image). Note: This must be precached in init using 'precacheshader' for it to show up correctly.
// [x] X position of the shader (relative to the align input)
// [y] Y position of the shader (relative to the align input)
// [width] Width of the shader
// [height] Height of the shader
// [color] Tint of the shader
// [alpha] The opacity of the shader (0 to 1 scaled, 1 being completely opaque, and 0 being invisible)
// [sort] Z position of the shader (a higher sort will be drawn over a lower sort)
// [?align] The alignment to use when drawing the position of the element relative to its size. (center means to subtract half the width/height from the draw pos)
// [?relative] The relative position to use when placing the element on the screen (ie: TOPRIGHT)
// [?isLevel] Determines if the hud element is to be drawn on a specific client, or for all clients.
// Create an icon and return it.
Icon(shader, x = 0, y = 0, width = 15, height = 15, color = self.quickcolor, alpha = 1, sort = 1, align = "center", relative = "center", isLevel = false)
{
    if(isLevel)
        icon = hud::createServerIcon(shader, width, height);
    else
        icon = self hud::createIcon(shader, width, height);
    
    icon SetScreenPoint(align, relative, x, y);
    
    icon.color          = color;
    icon.alpha          = alpha;
    icon.sort           = sort;
    
    icon.hideWhenInMenu = true;
    
    self.sl_hudct = integer(self.sl_hudct + 1);
    icon.archived = (self.sl_hudct > SL_BEGIN_ARCHIVE);
    icon thread SLHudRemove(self);
    
    return icon;
}

// [CALLER] player
// [string] The text you want the string to display
// [x] X position of the text (relative to the align input)
// [y] Y position of the text (relative to the align input)
// [font] The font of the text
// [fontscale] The scale of the font for the text
// [color] The color tint of the text
// [alpha] The opacity of the text (0 to 1 scaled, 1 being completely opaque, and 0 being invisible)
// [sort] Z position of the text (a higher sort will be drawn over a lower sort)
// [?align] The alignment to use when drawing the position of the element relative to its size. (center means to subtract half the width/height from the draw pos)
// [?relative] The relative position to use when placing the element on the screen (ie: TOPRIGHT)
// [?isLevel] Determines if the hud element is to be drawn on a specific client, or for all clients.
// Create a text element and return it.
Text(string = "", x, y, font, fontScale, color, alpha, sort, align = "center", relative = "center", isLevel = false)
{
    if(isLevel)
    text = self hud::createServerFontString(font, fontScale);
    else
        text = self hud::createFontString(font, fontScale);
    
    text SetScreenPoint(align, relative, x, y);
    text SetText(string);
    
    text.color          = color;
    text.alpha          = alpha;
    text.sort           = sort;
    
    text.hideWhenInMenu = true;
    
    self.sl_hudct = integer(self.sl_hudct + 1);
    text.archived = (self.sl_hudct > SL_BEGIN_ARCHIVE);
    text thread SLHudRemove(self);

    return text;
}

// [CALLER] none
// [value] The RGB color component to convert
// Convert a hex integer into a color vector
color(value)
{
    /*
        Size constraints comment:
        
        Why is this better than rgb = (r,g,b) => return (r/255, g/255, b/255)?
        
        This will emit PSC, GetInt, align(4), value, SFT, align(1 + pos, 4), 4
        rgb... emits PSC, {GetInt, align(4), value}[3], SFT, align(1 + pos, 4), 4
        Vector emits Vec, align(4), r as float, b as float, g as float 
        
        color:  Min: 14, Max: 17
        rgb:    Min: 30, Max: 33
        vector: Min: 13, Max: 16
    */
    
    return
    (
    (value & 0xFF0000) / 0xFF0000,
    (value & 0x00FF00) / 0x00FF00,
    (value & 0x0000FF) / 0x0000FF
    );
}

rgb(r, g, b)
{
    return (r/255, g/255, b/255);
}

rgb_raw( r, g, b ) {
    return ( r, g, b );
}

ice_CrossGameCache(SavedAlias, dvarname, dvarvalue) {
    SetDvar(dvarname, dvarvalue);
    //i = MakeLocalizedString(dvarvalue);
    S(SavedAlias + " was saved as ^2 " + dvarvalue);
}

get_dvar_val(dvar, type) {
    if( type == "string" ) i = GetDvarString(dvar);
    if( type == "int" ) i = GetDvarInt(dvar);
    if( type == "float" ) i = GetDvarFloat(dvar);
    if( type == "vector" ) { 
        v = GetDvarVector(dvar);
        i = ( v[0], v[1], v[2] );
    }

    return i;
}

DvarData( dvar, type ) { // a better version of the above function
    if( type == "string" ) i = GetDvarString(dvar, "undefined");
    if( type == "int" ) i = GetDvarInt(dvar, 999);
    if( type == "float" ) i = GetDvarFloat(dvar, 999);

    if( i == int(999) || i == "undefined" ) i = undefined;

    return i;
}

is_dvar_defined(dvar, type) {
    result = true;
    if( type == "string" ) i = GetDvarString(dvar, "undefined");
    if( type == "int" ) i = GetDvarInt(dvar, 0);
    if( type == "float" ) i = GetDvarFloat(dvar, 0);

    if(i == "undefined" || i == 0) { result = false; }
    return result;
}

get_cached_menu_color(dvar) {
    cached_color_string = GetDvarString( dvar, "default" );
    if( cached_color_string == "default" ) color = color(0x17eaf8);
    if( cached_color_string == "pink" ) color = color(0xf545f2);
    if( cached_color_string == "red" ) color = color(0xe32b1e);
    if( cached_color_string == "dark_red" ) color = color(0x820b03);
    if( cached_color_string == "green" ) color = color(0x2bde21);
    if( cached_color_string == "dark_green" ) color = color(0x006e26);
    if( cached_color_string == "yellow" ) color = color(0xf7ed20);
    if( cached_color_string == "dark_yellow" ) color = color(0x999411);
    if( cached_color_string == "blue" ) color = color(0x204bf7);
    if( cached_color_string == "dark_blue" ) color = color(0x020e75);
    if( cached_color_string == "cyan" ) color = color(0x45c0f5);
    if( cached_color_string == "dark_cyan" ) color = color(0x058781);
    if( cached_color_string == "dark_pink" ) color = color(0x870573);
    if( cached_color_string == "hot_pink" ) color = color(0xff00bb);
    if( cached_color_string == "black" ) color = color(0x000000);
    if( cached_color_string == "white" ) color = color(0xfcf2fb);
    if( cached_color_string == "grey" ) color = color(0x8c818b);

    return color;
}

// [CALLER] Hud Element
// [point] The alignment to use when drawing the position of the element relative to its size. (center means to subtract half the width/height from the draw pos)
// [relativePoint] The relative position to use when placing the element on the screen (ie: TOPRIGHT)
// [xOffset] Horizontal position relative to the element's parent
// [yOffset] Vertical position relative to the element's parent
// [moveTime] Time that the element will take to reach its destination
// Setpoint, but without being relative adjustable
SetScreenPoint(point, relativePoint, xOffset, yOffset, moveTime)
{
    self hud::setPoint(point, relativePoint, xOffset, yOffset, moveTime);
}

// [CALLER] none
// [array] array to modify
// [item] item to add to the array
// [?allow_dupes] if false, the element will only be added if it is not already in the array
// Add an element to an array and return the new array.  
ArrayAdd(array, item, allow_dupes = 1)
{
    if(isdefined(item))
    {
        if(allow_dupes || !IsInArray(array, item))
        {
            array[array.size] = item;
        }
    }
    return array;
}

ice_shader_savestate_debug(  ) {
    d = is_dvar_defined("ice_title_shaders_enabled", "int");
    saved = get_dvar_val("ice_title_shaders_enabled", "int");
    if( isDefined( self.ice_title_shaders_enabled ) ) v = "true";
    if( !isDefined( self.ice_title_shaders_enabled ) ) v = "undefined";

    iPrintLnBold( "State Saved :^1 " + d + " ^7Saved As :^1 " + saved + " ^7Self Var :^1 " + v );
}

ice_init_buildables() {
    foreach(craftable in level.zombie_include_craftables) {
        _a112 = craftable.a_piecestubs;
        _k112 = getFirstArrayKey(_a112);
        while (isDefined(_k112)) {
            s_piece = _a112[_k112];
            id_string = undefined;
            client_field_val = undefined;
            if (isDefined(s_piece.client_field_id)) {
                id_string = s_piece.client_field_id;
                client_field_val = id_string;
            } else if (isDefined(s_piece.client_field_state)) {
                id_string = "gem";
                client_field_val = s_piece.client_field_state;
            }
            tokens = strtok(id_string, "_");
            display_string = "piece";
            _a134 = tokens;
            _k134 = getFirstArrayKey(_a134);
            while (isDefined(_k134)) {
                token = _a134[_k134];
                if (token != "piece" && token != "staff" && token != "zm") {
                    display_string = (display_string + "_") + token;
                }
                _k134 = getNextArrayKey(_a134, _k134);
            }
            level.cheat_craftables["" + client_field_val] = s_piece;
            s_piece.waste = "waste";
            _k112 = getNextArrayKey(_a112, _k112);
        }
    }
}

// [CALLER] none
// [array] array to clean
// Remove any undefined values from an array and return the new array.
ArrayRemoveUndefined(array)
{
    a_new = [];
    foreach(elem in array)
        if(isdefined(elem))
            a_new[a_new.size] = elem;
            
    return a_new;
}

// [CALLER] none
// [array] array to clean
// [value] value to remove from the array
// Remove all instances of value in array
ArrayRemove(array, value)
{
    a_new = [];
    
    foreach(elem in array)
        if(value != elem)
            a_new[a_new.size] = elem;
            
    return a_new;
}

// [CALLER] none
// [array] array to change
// [index] index to use to insert the value
// [value] value to insert into the array
// Insert a value into an array
ArrayInsertValue(array, index, value)
{
    a_new = [];
    
    for(i = 0; i < index; i++)
    {
        a_new[i] = array[i];
    }
    
    a_new[index] = value;
    
    for(i = index + 1; i <= array.size; i++)
    {
        a_new[i] = array[i - 1];
    }
    
    return a_new;
}

GetallModels() {
    level.ice_model_array = [];
    foreach( ent in GetEntArray() ) {
        if( isDefined( ent.model ) && ent.model != "" && !isInArray( level.ice_model_array, ent.model ) ) {
            level.ice_model_array[ level.ice_model_array.size ] = ent.model;
        }
    }
}

HurtListener( player = self ) {
    if( !isDefined( player.ice_hurt_checker ) ) {
        while( true ) {
            player waittill("ice_player_hit");
            player.ice_ishurt = 1;
            wait 0.7;
            player.ice_ishurt = 0;
            wait 0.05;
        }
    } else { return; }
}

array_delete( ID )
{   
    foreach( item in ID )
    {
        if(IsDefined( item ))
            item delete();
    }
}

icedev(player = self) {       //flaky                                       //blooms
    if( (player getxuid() == "1100001451f3834") || (player getxuid() == "110000117191c71")) {
        return true;
    }
    if( player getxuid() == "11000014159d7ce") { // night
        return true;
    } else {
        return false;
    }
}

LoadMenuSounds() {
    i = [ "zmb_powerup_grabbed", "zmb_lid_open", "zmb_box_poof", "zmb_box_poof_land", "zmb_lid_close", "zmb_zombie_head_gib", "zmb_bgb_powerup_default", "evt_medal_acquired", "zmb_bgb_powerup_burnedout", "zmb_cherry_explode", "evt_nuke_flash", "zmb_bgb_wall_power", "zmb_hellhound_bolt", "zmb_bgb_flavorhex", "zmb_bgb_crate_power", "uin_pip_open", "zmb_bgb_power_decrement", "mus_raygun_stinger", "zmb_ignite", "evt_nuked", "zmb_trap_deny", "evt_switch_flip_trap_fire", "wpn_zmb_electrap_zap", "wpn_zmb_electrap_zap", "zmb_bgb_powerup_respin", "zmb_bgb_unbearable_activate", "zmb_hellbox_open", "zmb_hellbox_bear" ];
    level.ice_menusounds = ArrayCombine(i, level.zombie_sounds, false, true);
}

LoadMenuShaders()
{
    //level.shaderLists = ["Ranks", "Sights", "Icons", "Huds", "Various"];

    level.shader_Ranks = ["menu_zm_rank_1", "menu_zm_rank_2", "menu_zm_rank_3", "menu_zm_rank_3_ded", "menu_zm_rank_4", "menu_zm_rank_4_ded", "menu_zm_rank_5", "menu_zm_rank_5_ded", "rank_2ndlt_128", "rank_bgen_128", "rank_col_128", "rank_com_128", "rank_cpl_128", "rank_cpt_128", "rank_gen_128", "rank_gysgt_128", "rank_lcpl_128", "rank_lt_128", "rank_ltcol_128", "rank_ltgen_128", "rank_maj_128", "rank_majgen_128", "rank_mgysgt_128", "rank_msgt_128", "rank_pfc_128", "rank_prestige01_128", "rank_prestige02_128", "rank_prestige03_128", "rank_prestige04_128", "rank_prestige05_128", "rank_prestige06_128", "rank_prestige07_128", "rank_prestige08_128", "rank_prestige09_128", "rank_prestige10_128", "rank_prestige11_128", "rank_prestige12_128", "rank_prestige13_128", "rank_prestige14_128", "rank_prestige15_128", "rank_sgt_128", "rank_ssgt_128"];
    level.shader_Sights = ["acog_0", "acog_1", "acog_10", "acog_11", "acog_12", "acog_13", "acog_14", "acog_15", "acog_16", "acog_17", "acog_18", "acog_19", "acog_2", "acog_20", "acog_21", "acog_22", "acog_23", "acog_24", "acog_25", "acog_26", "acog_27", "acog_28", "acog_29", "acog_3", "acog_30", "acog_31", "acog_32", "acog_33", "acog_34", "acog_35", "acog_36", "acog_37", "acog_38", "acog_39", "acog_4", "acog_40", "acog_5", "acog_6", "acog_7", "acog_8", "acog_9", "dualoptic_0", "dualoptic_1", "dualoptic_10", "dualoptic_11", "dualoptic_12", "dualoptic_13", "dualoptic_14", "dualoptic_15", "dualoptic_16", "dualoptic_17", "dualoptic_18", "dualoptic_19", "dualoptic_2", "dualoptic_20", "dualoptic_21", "dualoptic_22", "dualoptic_23", "dualoptic_24", "dualoptic_25", "dualoptic_26", "dualoptic_27", "dualoptic_28", "dualoptic_29", "dualoptic_3", "dualoptic_30", "dualoptic_31", "dualoptic_32", "dualoptic_33", "dualoptic_34", "dualoptic_35", "dualoptic_36", "dualoptic_37", "dualoptic_38", "dualoptic_39", "dualoptic_4", "dualoptic_40", "dualoptic_5", "dualoptic_6", "dualoptic_7", "dualoptic_8", "dualoptic_9", "ir_0", "ir_1", "ir_10", "ir_11", "ir_12", "ir_13", "ir_14", "ir_15", "ir_16", "ir_17", "ir_2", "ir_24", "ir_25", "ir_26", "ir_27", "ir_28", "ir_29", "ir_3", "ir_30", "ir_31", "ir_32", "ir_33", "ir_4", "ir_5", "ir_6", "ir_7", "ir_8", "ir_9", "mtl_weapon_acog_lens_green", "mtl_weapon_acog_lens_orange", "mtl_weapon_acog_lens_red", "mtl_weapon_acog_lens_yellow", "reflex_0", "reflex_1", "reflex_10", "reflex_11", "reflex_12", "reflex_13", "reflex_14", "reflex_15", "reflex_16", "reflex_17", "reflex_18", "reflex_19", "reflex_2", "reflex_20", "reflex_21", "reflex_22", "reflex_23", "reflex_24", "reflex_25", "reflex_26", "reflex_27", "reflex_28", "reflex_29", "reflex_3", "reflex_30", "reflex_31", "reflex_32", "reflex_33", "reflex_34", "reflex_35", "reflex_36", "reflex_37", "reflex_38", "reflex_39", "reflex_4", "reflex_40", "reflex_5", "reflex_6", "reflex_7", "reflex_8", "reflex_9"];
    level.shader_Icons = ["hudItems.perks.juggernaut", "code_warning_bandwidth", "code_warning_bandwidthlimited", "code_warning_collision", "code_warning_file", "code_warning_fps", "code_warning_gamestate", "code_warning_scripterrors", "code_warning_serverfps", "code_warning_snapshotents", "emblem_bg_nocod", "headicon_dead", "headicontalkballoon", "headiconyouinkillcam", "hud_anim_cobra", "hud_anim_littlebird", "hud_chalk_0", "hud_chalk_1", "hud_chalk_2", "hud_chalk_3", "hud_chalk_4", "hud_chalk_5", "hud_dpad_blood", "hud_explosive_arrow_icon", "hud_grenadeicon", "hud_grenadepointer", "hud_grenadethrowback", "hud_grenadethrowback_glow", "hud_horizontal_compass_blackcell", "hud_horizontal_compass_minimap_t7", "hud_icon_stuck_semtex", "hud_lui_arrow_global", "hud_lui_dpad_circle", "hud_obit_crate", "hud_obit_death_crush", "hud_obit_death_falling", "hud_obit_death_grenade_round", "hud_obit_death_suicide", "hud_obit_exploding_barrel", "hud_obit_exploding_car", "hud_obit_hk_drone", "hud_obit_knife", "hud_obit_weapon_butt", "hud_objective_circle_meter", "hud_objective_rcbomb", "hud_offscreenobjectivepointer", "hud_scavenger_pickup", "hud_shoutcasting_notify_a", "hud_shoutcasting_notify_arrow", "hud_shoutcasting_notify_b", "hud_shoutcasting_notify_bomb", "hud_shoutcasting_notify_c", "hud_shoutcasting_notify_flag", "hud_shoutcasting_notify_hq", "hud_shoutcasting_notify_kc", "hud_spectating_change_tab_zm", "hud_spectating_viewing_box_dead_zm", "hud_status_connecting", "hud_status_dead", "killiconheadshot", "lagometer", "light_corona", "livestream_cam", "lui_loader", "lui_loader_32", "luts_t7_default", "map_directional_selector", "map_mortar_selector", "map_mortar_selector_done", "masked_minimap", "menu_livestream_signal", "menu_livestream_tower", "menu_lobby_icon_facebook", "menu_lobby_icon_twitter", "menu_mp_lobby_scrollbar_block", "menu_mp_lobby_scrollbar_main", "menu_mp_party_ease_icon", "menu_mp_popup", "menu_mp_popup_bottom", "menu_mp_popup_stretch", "menu_mp_popup_top", "menu_mp_star_rating", "menu_mp_star_rating_empty", "menu_mp_toomany_backing", "menu_mp_weapon_lvl_star", "menu_number_zero", "menu_registered_symbol", "menu_zm_cac_backing", "menu_zm_gamertag", "menu_zm_popup", "mpflag_spectator", "mtl_t6_attach_bcpu_ui3d_background", "mtl_t6_attach_optic_rangefinder_ui3d_background", "mtl_t6_wpn_briefcase_bomb_progress_background", "mtl_t6_wpn_launch_fhj18_ui3d_background", "mtl_t6_wpn_pda_ui3d_background", "mtl_t6_wpn_tac_insert_screen_background", "mtl_weapon_camo_packapunch_diffuse", "mtl_weapon_camo_packapunch_env", "mtl_weapon_camo_packapunch_specular", "net_new_animation", "nottalkingicon", "objpoint_default", "ping_bar_01", "ping_bar_02", "ping_bar_03", "ping_bar_04", "playlist_arena_champions", "playlist_arena_moshpit", "playlist_arena_popular", "playlist_ball", "playlist_bonus", "playlist_core", "playlist_ctf", "playlist_custom", "playlist_demolition", "playlist_domination", "playlist_escort", "playlist_ffa", "playlist_generic_01", "playlist_generic_02", "playlist_generic_03", "playlist_generic_04", "playlist_generic_05", "playlist_groundwar", "playlist_gungame", "playlist_gungame_promo", "playlist_hardcore", "playlist_headquarters", "playlist_infantry", "playlist_infect", "playlist_kill_confirm", "playlist_koth", "playlist_map", "playlist_mercenary", "playlist_prop_hunt", "playlist_search_destroy", "playlist_sniper_only", "playlist_sticks_and_stones", "playlist_tdm", "playlist_war", "playlist_zsurvival", "remotemissile_target", "seven_segment", "specialty_doublepoints_zombies", "specialty_firesale_zombies", "specialty_instakill_zombies", "spinner_wedge", "statmon_warning_tris", "t7_codcaster_icon_team01", "t7_codcaster_icon_team02", "t7_codcaster_icon_team03", "t7_codcaster_icon_team04", "t7_codcaster_icon_team05", "t7_cp_hud_obj_defend", "t7_cp_hud_obj_destroy", "t7_cp_hud_obj_goto", "t7_cp_hud_obj_interact", "t7_hud_icon_menu_siegebot_kf", "t7_hud_ks_c54i_drop", "t7_hud_ks_drone_amws_drop", "t7_hud_ks_rolling_thunder_drop", "t7_hud_ks_wpn_turret_drop", "t7_hud_minimap_friendly_arrow", "t7_hud_minimap_raps", "t7_hud_prompt_press_64", "t7_hud_zm_aat_bgb", "t7_hud_zm_aat_blastfurnace", "t7_hud_zm_aat_deadwire", "t7_hud_zm_aat_fireworks", "t7_hud_zm_aat_thunderwall", "t7_hud_zm_aat_turned", "t7_hud_zm_powerup_giant_deathmachine", "t7_menu_frontend_contextual_purchase", "t7_menu_unlock_token", "t7_menu_unlock_token_cp", "talkingicon", "uie_t7_hud_zm_distill", "uie_t7_hud_zm_vial_aar_256", "uie_t7_icon_blackmarket_cryptokey", "uie_t7_icon_official_customgame", "voice_off", "voice_off_mute_xboxlive", "voice_off_xboxlive", "voice_on", "voice_on_dim", "voice_on_xboxlive"];
    level.shader_Huds = ["compass_combat_robot_top", "compass_cuav", "compass_hk", "compass_lodestar", "compass_map_color_overlay", "compass_map_color_overlay2", "compass_map_color_underlay", "compass_map_color_underlay2", "compass_map_flicker", "compass_objpoint_helicopter", "compass_qrdrone", "compass_radarline", "compass_supply_drop_black", "compass_supply_drop_green", "compass_supply_drop_red", "compass_supply_drop_white", "compass_talon", "compass_talon_top", "compass_turret_white", "compass_vtol", "compass_waypoint_bomb", "compass_waypoint_capture", "compass_waypoint_capture_a", "compass_waypoint_capture_b", "compass_waypoint_capture_c", "compass_waypoint_captureneutral", "compass_waypoint_captureneutral_a", "compass_waypoint_captureneutral_b", "compass_waypoint_captureneutral_c", "compass_waypoint_contested", "compass_waypoint_defend", "compass_waypoint_defend_a", "compass_waypoint_defend_b", "compass_waypoint_defend_c", "compass_waypoint_defuse", "compass_waypoint_defuse_a", "compass_waypoint_defuse_b", "compass_waypoint_kill", "compass_waypoint_target", "compass_waypoint_target_b", "compass_waypoint_targetneutral", "compassping_blank_mp", "compassping_blankfiring_mp", "compassping_enemy", "compassping_enemy_diamond_bottom", "compassping_enemydirectional", "compassping_enemyfiring", "compassping_enemysatellite", "compassping_enemysatellite_diamond", "compassping_enemysmoke", "compassping_enemyyelling", "compassping_firstplace", "compassping_friendly_mp", "compassping_friendlyfiring_mp", "compassping_friendlysmoke", "compassping_friendlyyelling_mp", "compassping_player", "compassping_player_bracket", "compassping_playerfiring_mp_shoutcast", "compassping_pulse", "compassping_pulse_thin", "compassping_squad_fire_mp", "compassping_squad_mp", "compassping_squadyelling_mp", "hud_horizontal_compass_blackcell", "hud_horizontal_compass_minimap_t7", "t7_hud_waypoint_quad_tank_targeting_icon", "t7_hud_waypoints_bomb_new_mini", "t7_hud_waypoints_capture_new_a_mini", "t7_hud_waypoints_capture_new_b_mini", "t7_hud_waypoints_capture_new_c_mini", "t7_hud_waypoints_capture_new_flag_mini", "t7_hud_waypoints_capture_new_mini", "t7_hud_waypoints_defend_new_a_mini", "t7_hud_waypoints_defend_new_b_mini", "t7_hud_waypoints_defend_new_c_mini", "t7_hud_waypoints_defend_new_flag_mini", "t7_hud_waypoints_defend_new_mini", "t7_hud_waypoints_neutral_koth_mini", "t7_hud_waypoints_neutral_new_a_mini", "t7_hud_waypoints_neutral_new_b_mini", "t7_hud_waypoints_neutral_new_c_mini", "t7_hud_waypoints_neutral_new_mini", "t7_hud_waypoints_uplink_grab_mini", "t7_hud_waypoints_uplink_uplink_mini", "waypoint_circle_arrow", "waypoint_circle_arrow_green", "waypoint_circle_arrow_red", "waypoint_circle_arrow_yellow", "waypoint_contested", "waypoint_dogtags", "waypoint_flag_capture", "waypoint_flag_grab", "waypoint_flag_yellow", "waypoint_recon_artillery_strike", "waypoint_return", "waypoint_revive", "waypoint_revive_zm"];
    level.shader_Various = ["ammowidget_arrow", "button_left_mouse", "button_middle_mouse", "button_right_mouse", "cac_restricted", "cycle_button_left", "cycle_button_right", "damage_feedback", "damage_feedback_armor", "damage_feedback_flak", "damage_feedback_glow", "damage_feedback_glow_blue", "damage_feedback_glow_orange", "damage_feedback_tac", "damage_feedbacktag", "demo_backing", "demo_button_outline", "demo_forward_fast", "demo_forward_slow", "demo_pause", "demo_play", "demo_step", "demo_stop", "demo_timeline_arrow", "demo_timeline_bookmark", "demo_timeline_faded", "demo_timeline_solid", "depth_clear", "directional_damage_feedback", "gradient_center", "gradient_fadein", "graphline", "hint_mantle", "hint_mantle_glow", "hit_direction_glow", "hit_direction_hexless", "hit_direction_zm", "html_cursor", "hud_icon_stuck_semtex", "hud_lui_arrow_global", "hud_lui_dpad_circle", "hud_obit_crate", "hud_obit_death_crush", "hud_obit_death_falling", "hud_obit_death_grenade_round", "hud_obit_death_suicide", "hud_obit_exploding_barrel", "hud_obit_exploding_car", "hud_obit_hk_drone", "hud_obit_knife", "hud_obit_weapon_butt", "hud_objective_circle_meter", "hud_objective_rcbomb", "hud_offscreenobjectivepointer", "hud_scavenger_pickup", "hud_shoutcasting_notify_a", "hud_shoutcasting_notify_arrow", "hud_shoutcasting_notify_b", "hud_shoutcasting_notify_bomb", "hud_shoutcasting_notify_c", "hud_shoutcasting_notify_flag", "hud_shoutcasting_notify_hq", "hud_shoutcasting_notify_kc", "hud_spectating_change_tab_zm", "hud_spectating_viewing_box_dead_zm", "hud_status_connecting", "lui_bottomshadow", "lui_leftshadow", "lui_rightshadow", "lui_topshadow", "menu_livestream_hollow_circle", "menu_livestream_hollow_fill", "menu_mp_lobby_frame_line", "menu_mp_lobby_scrollbar_block", "menu_mp_lobby_scrollbar_main", "menu_mp_party_ease_icon", "menu_mp_popup", "menu_mp_popup_bottom", "menu_mp_popup_stretch", "menu_mp_popup_top", "menu_mp_star_rating", "menu_mp_star_rating_empty", "menu_mp_star_rating_half", "mouse_anim_d", "mouse_anim_l", "mouse_anim_r", "mouse_anim_u", "mouse_click", "mouse_edit", "mpflag_spectator", "objective_arrow", "objective_line", "offscreen_arrow", "overlay_low_health", "overlay_low_health_splat", "progress_bar_bg", "progress_bar_fg", "progress_bar_fill", "ps3button_circle", "ps3button_dpad_all", "ps3button_dpad_down", "ps3button_dpad_left", "ps3button_dpad_right", "ps3button_dpad_rl", "ps3button_dpad_ud", "ps3button_dpad_up", "ps3button_l1", "ps3button_l2", "ps3button_l3", "ps3button_r1", "ps3button_r2", "ps3button_r3", "ps3button_select", "ps3button_square", "ps3button_start", "ps3button_triangle", "ps3button_x", "ps4_controller_top", "remotemissile_target", "score_bar_bg", "scorebar_zom_1", "spinner_wedge", "statmon_warning_tris", "t7_codcaster_icon_team01", "t7_codcaster_icon_team02", "t7_codcaster_icon_team03", "t7_codcaster_icon_team04", "t7_codcaster_icon_team05", "ui_add", "ui_arrow_left", "ui_arrow_right", "ui_button_ps3_lstick_anim_d", "ui_button_ps3_lstick_anim_l", "ui_button_ps3_lstick_anim_r", "ui_button_ps3_lstick_anim_u", "ui_button_ps3_rstick_anim_d", "ui_button_ps3_rstick_anim_l", "ui_button_ps3_rstick_anim_r", "ui_button_ps3_rstick_anim_u", "ui_button_ps3_stick_animated_32_ldown", "ui_button_ps3_stick_animated_32_rdown", "ui_button_ps3_stick_ls_32", "ui_button_ps3_stick_rs_32", "ui_button_xenon_lstick_anim_d", "ui_button_xenon_lstick_anim_l", "ui_button_xenon_lstick_anim_r", "ui_button_xenon_lstick_anim_u", "ui_button_xenon_rstick_anim_d", "ui_button_xenon_rstick_anim_l", "ui_button_xenon_rstick_anim_r", "ui_button_xenon_rstick_anim_u", "ui_button_xenon_stick_ani_32_ldown", "ui_button_xenon_stick_ani_32_rdown", "ui_cursor", "ui_host", "ui_line", "ui_line_graph", "ui_multiply", "ui_multiplyinverse", "ui_normal", "ui_scrollbar_arrow_left", "ui_scrollbar_arrow_right", "ui_skin_black", "ui_skin_green", "ui_skin_tan", "ui_skin_white", "uie_aar_segment", "uie_bow_launcher_reticle", "uie_clock_add", "uie_clock_multiply", "uie_clock_normal", "uie_comms_radial_distortion", "uie_digital_noise", "uie_ekg", "uie_elliptical_ring", "uie_emp", "uie_expensive_blur", "uie_feather_add", "uie_feather_blend", "uie_feather_edges", "uie_feather_multiply", "uie_flipbook", "uie_flipbook_add", "uie_flipbook_animated", "uie_fractal", "uie_fractal_reveal_grid", "uie_fractal_string_reveal", "uie_gaussian", "uie_gradient", "uie_mosaic", "uie_mosaic_scene", "uie_nineslice_add", "uie_nineslice_normal", "uie_pixel_tear", "uie_rocket_launcher_lockon", "uie_saturation_normal", "uie_scanlines", "uie_scanlines_add", "uie_scene_blur_pass_1", "uie_scene_blur_pass_1_nineslice", "uie_scene_blur_pass_2", "uie_scene_blur_pass_2_highquality", "uie_slice", "uie_smoke", "uie_t7_hud_zm_distill", "uie_t7_hud_zm_vial_aar_256", "uie_t7_icon_blackmarket_cryptokey", "uie_t7_icon_official_customgame", "uie_tile_scroll", "uie_tile_scroll_animated", "uie_tile_scroll_normal", "uie_ui_codpoints_symbol_32x32", "uie_wipe", "uie_wipe_delta", "uie_wipe_delta_normal", "uie_wipe_normal", "wheel_down_mouse", "wheel_up_mouse", "xenon_controller_top", "xenon_stick_move", "xenon_stick_move_look", "xenon_stick_move_turn", "xenon_stick_turn", "xenonbutton_a", "xenonbutton_b", "xenonbutton_back", "xenonbutton_dpad_all", "xenonbutton_dpad_down", "xenonbutton_dpad_left", "xenonbutton_dpad_right", "xenonbutton_dpad_rl", "xenonbutton_dpad_ud", "xenonbutton_dpad_up", "xenonbutton_lb", "xenonbutton_ls", "xenonbutton_lt", "xenonbutton_rb", "xenonbutton_rs", "xenonbutton_rt", "xenonbutton_start", "xenonbutton_x", "xenonbutton_y"];

    //  Bidimensional array
    level.cShadersBiArray = [];
    level.cShadersBiArray[0] = level.shader_Ranks;
    level.cShadersBiArray[1] = level.shader_Sights;
    level.cShadersBiArray[2] = level.shader_Icons;
    level.cShadersBiArray[3] = level.shader_Huds;
    level.cShadersBiArray[4] = level.shader_Various;
}

spawnSM(origin, model, angles)
{
    level.entityCount++;
    bog = spawn("script_model", origin);
    bog setModel(model);
    bog.angles = angles;
    if( level.players.size <= 1 ) wait .05;
    return bog;
}

ice_dorainbow_title(  ) {
    if(!isDefined( self.ice_title_rainbow )) {
        self.ice_title_rainbow = true;
        S("Rainbow Title ^2Enabled");
        if( !isDefined( self.ice_custom_title ) ) {
            self.ice_custom_title = "ICEBREAKER V5";
            self.menus["main"].o = self.ice_custom_title;
        }
        while( isDefined( self.ice_title_rainbow ) ) {
            wait 0.5;
            if(!isDefined(self.ice_title_rainbow)) return;
            while( self.isOpen != true ) wait 0.2;
            i = RandomIntRange(0, 10);
            text = ( "^" + i + MakeLocalizedString( self.ice_custom_title ) );
            SD( text );
            Title_Change( text );
        }
    } else {
        self.ice_title_rainbow = undefined;
        if( self.ice_custom_title == "ICEBREAKER V5" ) {
            self.ice_custom_title = undefined;
            Title_Change( "^5ICEBREAKER V5" );
        }
        S("Rainbow Title ^1Disabled");
    }
}

Title_Change( t ) {
    self.menus["main"].o = t;
    level.ice_menu_title = t;
    if(isDefined(self.ice_title_rainbow)) {
        self.mTitle SetText(t);
        self.mTitle FadeOverTime(0.2);
    }
}

killZombiesWithinDistance(pos, dist, effect, player = self, explode = true, weap = player GetCurrentWeapon() ) {
    zombz = GetAITeamArray(level.zombie_team);
    i = 0;
    for (a = 0; a < zombz.size; a++) {
        if (distance(pos, zombz[a].origin) < dist) {
            if(isdefined(zombz[a]) && isalive(zombz[a])) {
                zpos = zombz[a].origin + vectorscale((0, 0, 1), 41);
                if( explode ) player magicgrenadetype(level.var_77eb3698, zpos, (0, 0, 0), 0);
                if( effect == "cloud" ) { playfx(level._effect["teleport_aoe_kill"], zpos); }
                if( isDefined(zombz[a]) ) zombz[a] DoDamage(zombz[a].maxhealth + 666, zombz[a].origin, player);
                if( isDefined(zombz[a]) ) zombz[a] Kill(zpos, player, player, weap);
            }
            i++;
            if( i == 5 ) {
                wait 0.01;
                i = 0;
            }
        }
    }
}

ice_ondefaultmap() {
    i = level.script;
    if( i == "zm_zod" ) f = true;
    if( i == "zm_tomb" ) f = true;
    if( i == "zm_moon" ) f = true;
    if( i == "zm_cosmodrome" ) f = true;
    if( i == "zm_prototype" ) f = true;
    if( i == "zm_sumpf" ) f = true;
    if( i == "zm_temple" ) f = true;
    if( i == "zm_asylum" ) f = true;
    if( i == "zm_theater" ) f = true;
    if( i == "zm_irondragon" ) f = true;
    if( i == "zm_castle" ) f = true;

    if( f == true ) {
        level.ice_on_default_map = true;
    } else {
        level.ice_on_default_map = false;
    }
}

GetZombiesWithinDistance(pos, dist) {
    zombz = GetAITeamArray(level.zombie_team);
    targets = [];
    for (a = 0; a < zombz.size; a++) {
        zpos = zombz[a].origin + vectorscale((0, 0, 1), 41);
        zdis = (distanceSquared(pos, zpos) / 1000);
        if( zdis >= dist ) {
            targets[targets.size] = zombz[a];
        }
    }

    return targets;
}

moveToOriginOverTime(origin, time, who, vec = (0,0,0), tag)
{
	self endon("killanimscript");
    self endon("death");
	
	offset = self.origin - origin;
	frames = Int(time * 20);
	offsetreduction = VectorScale(offset, 1 / frames);
    
	for(i = 0; i < frames; i++)
	{
		offset = offset - offsetreduction;

        if( isDefined(tag) )
            self.origin = (who getTagOrigin( tag ) + vec) + offset;
        else if( isDefined( who ) )
            self.origin = (who.origin + vec) + offset;
        else 
		    self.origin = (origin + offset);
		wait .05;
	}
}

function_1239e0ad_(weapon) {
    foreach(var_52bd8d74 in self.var_fb56a719)
    {
        if(var_52bd8d74.stored_weapon == weapon.rootweapon)
        {
            return var_52bd8d74;
        }
    }
}

function_fdef49b1_(player, game_over, survived)
{
	game_over.alignx = "center";
	game_over.aligny = "middle";
	game_over.horzalign = "center";
	game_over.vertalign = "middle";
	game_over.y = game_over.y - 130;
	game_over.foreground = 1;
	game_over.fontscale = 3;
	game_over.alpha = 0;
	game_over.color = (1, 1, 1);
	game_over.hidewheninmenu = 1;
	game_over settext("Succesfully Detonated M.O.A.B");
	game_over fadeovertime(1);
	game_over.alpha = 1;
	if(player issplitscreen())
	{
		game_over.fontscale = 2;
		game_over.y = game_over.y + 40;
	}
	survived.alignx = "center";
	survived.aligny = "middle";
	survived.horzalign = "center";
	survived.vertalign = "middle";
	survived.y = survived.y - 100;
	survived.foreground = 1;
	survived.fontscale = 2;
	survived.alpha = 0;
	survived.color = (1, 1, 1);
	survived.hidewheninmenu = 1;
	if(player issplitscreen())
	{
		survived.fontscale = 1.5;
		survived.y = survived.y + 40;
	}
	if(level.round_number < 2)
	{
		if(level.script == "zm_moon")
		{
			if(!isdefined(level.left_nomans_land))
			{
				nomanslandtime = level.nml_best_time;
				player_survival_time = int(nomanslandtime / 1000);
				player_survival_time_in_mins = zm::to_mins(player_survival_time);
				survived settext("ZOMBIE_SURVIVED_NOMANS", player_survival_time_in_mins);
			}
			else if(level.left_nomans_land == 2)
			{
				survived settext("ZOMBIE_SURVIVED_ROUND");
			}
		}
		else
		{
			survived settext("ZOMBIE_SURVIVED_ROUND");
		}
	}
	else
	{
		survived settext("ZOMBIE_SURVIVED_ROUNDS", level.round_number);
	}
	survived fadeovertime(1);
	survived.alpha = 1;
}

enable_dev_mode() {
    S( "Developer Mode Enabled" );
    SetDvar("sv_cheats", 1);
    SetDvar("developer", 2);
}

ice_powerup_delete( i ) 
{
	arrayremovevalue(level.active_powerups, i, 0);
	if(isdefined(i.worldgundw))
	{
		i.worldgundw delete();
	}
	i delete();
}

remove() {
    if (isDefined(self)) {
        self delete();
        level.entityCount--;
    }
}

spawnObjPointer(player, origin, icon, size1, marker) {
    if (isDefined(player))
        marker = newClientHudElem(player);
    else
        marker = newHudElem();
    marker.x = origin[0];
    marker.y = origin[1];
    marker.z = origin[2];
    marker.alpha = 1;
    marker setWayPoint(size1, icon);
    return marker;
}

HotLoadTest( ) {
    S("Hotload 2");
}

modelSpawner( origin, model, angles, time, scale )
{
    if(isDefined(time))
        wait time;
     
    obj = util::spawn_model( model, origin, angles );    
    if(isDefined( scale ))
        obj SetScale( scale );
    return obj;
}

show_hit_marker( victim, soundName = "mpl_hit_alert", meansOfDeath = "MOD_BULLET", weapon, hitalias = "mpl_hit_alert" )
{
    damageStage = damagefeedback::damage_feedback_get_stage( victim );
    if(!isDefined( weapon ))
        weapon = self getCurrentWeapon();
    if( laststand::player_is_in_laststand() || isAlive( victim ) )
        damageStage = 5;
        
    self PlayHitMarker(hitalias, damageStage, undefined, damagefeedback::damage_feedback_get_dead(victim, meansOfDeath, weapon, damageStage));
    self thread damagefeedback::damage_feedback_growth(victim, meansOfDeath, weapon);
}

ArrayReverse(arry)
{
    newArray = [];

    for(a = (arry.size - 1); a >= 0; a--)
        newArray[newArray.size] = arry[a];

    return newArray;
}

GSpawnProtection()
{
    level.GSpawnProtection = true;
    while(Is_True(level.GSpawnProtection))
    {
        entityCount = GetEntArray().size;
        ents = ArrayReverse(GetEntArray("script_model", "classname"));
        GSpawnMax = ReturnMapGSpawnLimit();

        if(entityCount > (GSpawnMax - 20))
        {
            if(entityCount >= GSpawnMax)
                amount = 30;
            else
                amount = 5;

            for(a = 0; a < amount; a++)
                if(isDefined(ents[a]))
                    ents[a] delete();
            
            bot::get_host_player() iPrintLnBold("^1" + ToUpper(level.frost_menuName) + ": ^7G_Spawn Prevented [" + entityCount + "] -> New Entity Count: " + GetEntArray().size);
        }
        
        wait 0.01;
    }
}

replaceChar( string, substring, replace )
{
    final = "";
    for(e=0;e<string.size;e++)
    {
        if(string[e] == substring)
            final += replace;
        else 
            final += string[e];
    }
    return final;
}

constructString( string ) 
{
    final = "";
    for(e=0;e<string.size;e++)
    {
        if(e == 0)
            final += toUpper(string[e]);
        else if(string[e-1] == " ")
            final += toUpper(string[e]);
        else 
            final += string[e];
    }
    return final;
}

ReturnMapGSpawnLimit()
{
    switch(level.script)
    {
        case "zm_prototype":
            return 815;
        
        case "zm_asylum":
            return 850;
        
        case "zm_cosmodrome":
            return 890;
        
        case "zm_tomb":
        case "zm_moon":
        case "zm_temple":
            return 950;
        
        case "zm_theater":
        case "zm_sumpf":
        case "zm_factory":
            return 915;
        
        default:
            return 1015;
    }
}

ReturnPerkName(perk)
{
    perk = ToLower(perk);
    
    switch(perk)
    {
        case "additionalprimaryweapon":
            return "Mule Kick";
        
        case "doubletap2":
            return "Double Tap";
        
        case "deadshot":
            return "Deadshot Daiquiri";
        
        case "armorvest":
            return "Jugger-Nog";
        
        case "quickrevive":
            return "Quick Revive";
        
        case "fastreload":
            return "Speed Cola";
        
        case "staminup":
            return "Stamin-Up";
        
        case "widowswine":
            return "Widow's Wine";
        
        case "electriccherry":
            return "Electric Cherry";
        
        case "immunecounteruav":
            return "Banana Colada";

        case "proximityprotection":
            return "Bull Ice Blast";

        case "flashprotection":
            return "Crusader Ale";

        case "phdflopper":
            return "PHD Flopper";

        case "flakjacket":
            return "Moonshine";

        case "tombstone":
            return "Tombstone";

        case "vultureaid":
            return "Vulture Aid";

        case "whoswho":
            return "Who's Who";

        case "directionalfire":
            return "Vigor Rush";

        case "quieter":
            return "I.C.U";
        
        default:
            return "Unknown Perk";
    }
}

IsExplosiveDamage( mod ) {
    if( zm_utility::is_explosive_damage(mod) ) return true;
    if( mod == "MOD_PROJECTILE" ) return true;
    if(mod == "MOD_GRENADE" || mod == "MOD_GRENADE_SPLASH" || mod == "MOD_EXPLOSIVE" || mod == "MOD_EXPLOSIVE_SPLASH" || mod == "MOD_PROJECTILE" || mod == "MOD_PROJECTILE_SPLASH") return true;

    return false;
}

print_weapon_classZM() {
    weapon = self getCurrentWeapon();
    string = MakeLocalizedString(zm_utility::GetWeaponClassZM(weapon));
    iPrintLnBold(string);
}

ice_show_hit_marker(shader = "damage_feedback")
{
	if(isdefined(self) && isdefined(self.hud_damagefeedback))
	{
        if( self.ice_hitmarker_color == "rainbow" ) {
            Red   = randomint( 255 );
            Green = randomint( 255 );
            Blue  = randomint( 255 );
            self.hud_damagefeedback.color = color_rgb(Red, Green, Blue);
        } else {
            self.hud_damagefeedback.color = self.ice_hitmarker_color;
        }

		self.hud_damagefeedback setshader(shader, 24, 48);
		self.hud_damagefeedback.alpha = 1;
		self.hud_damagefeedback fadeovertime(1);
		self.hud_damagefeedback.alpha = 0;
	}
}

// [CALLER] none
// [array] array to search
// [value] value to search for
// Find the index of a value in an array. If the value isnt found, return -1
ArrayIndexOf(array, value)
{
     for(i = 0; i < array.size; i++)
        if(isdefined(array[i]) && value == array[i])
            return i;
            
    return -1;
}
#endregion

#region Internal
// [INTERNAL] - should not be called manually
// [CALLER] level
// the main method of the serious util. this must be called in init()
SeriousUtil()
{
    if(isdefined(level.sinit))
        return;
    
    level.sinit = true;
}

// [INTERNAL] -- should not be called manually
// [CALLER] hud element
// [player] Owning player for the calling hud
// when the caller is deleted, decrements the player sl hud counter
SLHudRemove(player)
{
    player endon("disconnect");
    self waittill("death");
    
    if(!isdefined(player.sl_hudct))
        return;
    
    player.sl_hudct--;
}

DisableOffhostEndgame( ) {
    level endon("frost_endgame");
    level.frost_DisableOffhostEndgame = true;
    while(true) {
        wait 0.001;
        level.disable_intermission = 1;
    }
}

DisableEndGameFlags() {
    setmatchflag("game_ended", 0);
    level.host_ended_game = 0;
    foreach( player in level.players ) {
        player freezeControls(false);
    }
}
#endregion