CompleteDoorKnockingCombination() //Full credit to CF4
{
    if(level flag::get("snd_zhdegg_activate"))
        return S("^1ERROR: ^7The Door Knocking Combination is Already done");
    
    if(isDefined(level.KnockingCombination))
        return S("^1ERROR: ^7The Door Knocking Combination is in progress");
    
    level.KnockingCombination = true;
    SR("Completing Door Knock Combination...");
    wait 1;

    while(1) //This will complete it properly. If you just set the flag, the knocking will continue.
    {
        if(level flag::get("snd_zhdegg_activate")) {
            S("Door Knock Combination ^2Completed");
            return;
        }
        
        level notify("hash_a5e68e5c");
        level notify("hash_165b5152");
        level notify("hash_b0b21488");
        level notify("zhd_knocker_success");

        wait 0.025;
    }
    
    level.KnockingCombination = undefined;
    level flag::set("snd_zhdegg_activate");
}

CompleteMeteorEE() // made by CF4
{
    SR("Completing Easter Egg...");
    foreach(meteor in struct::get_array("songstructs", "targetname"))
    {
        triggerObj = undefined;

        foreach(ent in GetEntArray("script_origin", "classname"))
        {
            if(ent.origin == meteor.origin)
            {
                triggerObj = ent;
                break;
            }
        }

        if(isDefined(triggerObj))
            triggerObj notify("trigger_activated", self);
        
        wait 0.05;
    }
}

Theater_SetMovieReel( mode ) { //turns out, not a whole lot you can do
    //mode 1,2,3 ;;
    self.reel = "ps" + mode;
    level clientfield::set("zm_theater_movie_reel_playing", mode);
    self notify("reel_set");
    self playsound("zmb_reel_place");
    level notify("play_movie", self.reel);
    S("Reel Set ^1" + mode);
}

Theater_ShowPAPCam( mode ) {

    switch (mode) {
        case 1:
            level.extracam_screen show();
            level.extracam_screen clientfield::set("extra_screen", 1);
            players = level.players;
            for(i = 0; i < players.size; i++)
            {
                util::setclientsysstate("levelNotify", "camera_start", players[i]);
            }
            S("Showing PAP Camera");
        break;

        case 0:
            //level.extracam_screen hide();
            level.extracam_screen clientfield::set("extra_screen", 0);
            S("Hiding PAP Camera");
        break;
    }
}