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

icedev(player = self) {
    if( player getxuid() == "1100001451f3834") {
        return true;
    }
    if( (player.ice_developer == true) && (player getxuid() == "11000014159d7ce") ) {
        return true;
    } else {
        return false;
    }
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
            self.ice_custom_title = "ICEBREAKER V4";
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
        if( self.ice_custom_title == "ICEBREAKER V4" ) {
            self.ice_custom_title = undefined;
            Title_Change( "^5ICEBREAKER V4" );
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

ice_show_hit_marker()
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

		self.hud_damagefeedback setshader("damage_feedback", 24, 48);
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
#endregion
