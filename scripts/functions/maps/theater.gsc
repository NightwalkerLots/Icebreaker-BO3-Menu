CompleteDoorKnockingCombination() //made by Cf4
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

