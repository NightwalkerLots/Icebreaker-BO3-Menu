GetNormalTrace(distance = 1000000)
{
    return bullettrace(self GetEye(), self GetEye() + anglesToForward(self getplayerangles()) * distance, 0, self);
}

GetTraceOrigin(distance = 1000000)
{
    return self GetNormalTrace(distance)["position"];
}

SD( i ) { // icebreaker debug messages
    if( level.ice_debugevents_enabled == true ) {
        iPrintLnBold( "^1DEBUG^7: " + i );
    }
}

ice_debugevent_toggle(  ) {
    level.ice_debugevents_enabled = isDefined(level.ice_debugevents_enabled) ? undefined : true;
    tog = isDefined(level.ice_debugevents_enabled) ? "^2Enabled" : "^1Disabled";
    iPrintLnBold( tog );
}

CleanName(name) // made by CF4
{
    if(!isDefined(name) || name == "")
        return;

    colors = ["^0", "^1", "^2", "^3", "^4", "^5", "^6", "^7", "^8", "^9", "^H", "^B"];
    string = "";

    for(a = 0; a < name.size; a++)
        if(name[a] == "^" && isInArray(colors, name[a] + name[(a + 1)]))
            a++;
        else
            string += name[a];

    return string;
}

CleanString(string)
{
    if(string[0] == ToUpper(string[0]))
        if(IsSubStr(string, " ") && !IsSubStr(string, ""))
            return string;

    string = StrTok(ToLower(string), "_");
    str = "";

    for(a = 0; a < string.size; a++)
    {
        //List of strings/chars what will be removed from the final string output
        strings = ["specialty", "zombie", "zm", "t7", "t6", "p7", "zmb", "zod", "ai", "g", "bg", "perk", "player", "weapon", "wpn", "aat", "bgb",
        "visionset", "equip", "craft", "der", "viewmodel", "mod", "fxanim", "moo", "moon", "zmhd", "fb", "bc", "asc", "vending", "_"];

        //This will replace any '_' found in the string
        replacement = " ";

        if(!isInArray(strings, string[a]))
        {
            for(b = 0; b < string[a].size; b++)
                if(b != 0)
                    str += string[a][b];
                else
                    str += ToUpper(string[a][b]);

            if(a != (string.size - 1))
                str += replacement;
        }
    }

    return str;
}

santize_camoname(camoname)
{
    if(!isdefined(camoname))
        return;
    
    result = "";
    i = 0;

    if(camoname[i] == "c")
        i = 5;

    for(; i < camoname.size; i++)
    {
        if(camoname[i] == "_")
            continue;
        
        result += camoname[i];
    }

    return result;
}

true_one_arg(arg)
{
    return true;
}

override_game_over_hud_elem(player, game_over, survived)
{
    game_over.alignx = "CENTER";
    game_over.aligny = "MIDDLE";

    game_over.horzalign = "CENTER";
    game_over.vertalign = "MIDDLE";

    game_over.y              = (game_over.y - 180);
    game_over.foreground     = 1;
    game_over.fontscale      = 3;
    game_over.alpha          = 0;
    game_over.color          = (1, 1, 1);
    game_over.hidewheninmenu = 1;

    game_over SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n^7      Hold ^2[{+melee}]^2 ^7to restart the match" : &"ZOMBIE_GAME_OVER");
    game_over FadeOverTime(1);
    game_over.alpha = 1;

    if(player IsSplitScreen())
    {
        game_over.fontscale = 2;
        game_over.y = (game_over.y + 40);
    }

    survived.alignx = "CENTER";
    survived.aligny = "MIDDLE";

    survived.horzalign = "CENTER";
    survived.vertalign = "MIDDLE";

    survived.y              = (survived.y - 90);
    survived.foreground     = 1;
    survived.fontscale      = 2;
    survived.alpha          = 0;
    survived.color          = player IsHost() ? color(0x17eaf8) : (1, 1, 1);
    survived.hidewheninmenu = 1;
    survived SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_ROUNDS": &"ZOMBIE_SURVIVED_ROUNDS", level.round_number);

    if(player IsSplitScreen())
    {
        survived.fontscale = 1.5;
        survived.y = (survived.y + 40);
    }

    if(level.round_number < 2)
    {
        if(level.script == "zm_moon")
        {
            if(!isDefined(level.left_nomans_land))
            {
                nomanslandtime = level.nml_best_time;
                player_survival_time = Int(nomanslandtime / 1000);
                player_survival_time_in_mins = zm::to_mins(player_survival_time);

                survived SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_NOMANS": &"ZOMBIE_SURVIVED_NOMANS", player_survival_time_in_mins);
            }
            else if(level.left_nomans_land == 2)
                survived SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_ROUND": &"ZOMBIE_SURVIVED_ROUND");
        }
        else
        survived SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_ROUND": &"ZOMBIE_SURVIVED_ROUND");
    }
    else
        survived SetText(player IsHost() ? "^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_ROUNDS": &"ZOMBIE_SURVIVED_ROUNDS", level.round_number);

    survived SetText("^5ICEBREAKER V4 ^7By NightwalkerLots \n"  + &"ZOMBIE_SURVIVED_ROUNDS");
    survived FadeOverTime(1);
    survived.alpha = 1;
}

nullsub(){}