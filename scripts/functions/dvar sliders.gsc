IgnoreMeMore()
{
    self.ignoreme++;
    S("^2ignoreme++");
}

IgnoreMeLess()
{
    self.ignoreme--;
    S("^2ignoreme--");
}

do_dvar_slider(dvar, val1, val2, player = self)
{
    if(val1 == 0)
    {
        SetDvar(dvar, val2);
        S( dvar + " set to " + val2);
    }
    if(val1 == 1)
    {
        player SetMoveSpeedScale(val2);
        S("Dvar set to ^2 " + val2); 
    }
    if(val1 == 2) {
        S(GetDvarString(dvar));
    }
}

do_no_mud_slow() {
    if(!IsDefined(self.nomudslow)) {
        self.nomudslow = true;
        S("No Mud Slow ^2ENABLED");
    }
    else{
        self.nomudslow = undefined;
        S("No Mud Slow ^1DISABLED");
    }
    while(IsDefined(self.nomudslow)) {
        wait .1;
        self SetMoveSpeedScale(1);
    }
}

FeedBoxes(attacker) // credit to zomboss // modified for icebreaker
{
    thread SR("Triggering all soul boxes");
    a_volumes = getentarray("foot_box_volume", "script_noteworthy");
    e_volume = getent(self.target, "targetname");
    n_souls_required = 30;
    foreach(e_volume in a_volumes)
    {
        m_box = getent(e_volume.target, "targetname");
        m_box notify("soul_absorbed", attacker);

        for (b = 0; b < n_souls_required; b++)
        {
            m_box notify("soul_absorbed", attacker);// Increment souls absorbed

            wait 0.01;


        }
    }
    S("All soul boxes ^2Filled");
}

do_perklimitslider(limit, reset) {
    if(!IsDefined(reset)) {reset = 0;}
    if(reset == 0) {
        level.perk_purchase_limit = limit;
        S("Perk Limit has been set to ^2" + limit);
    }
    if(reset == 1) {
        level.perk_purchase_limit = 4;
        S("Perk Limit ^2RESET");
    }
}

do_sethealth(num)
{
    self.health = num;
    self.maxhealth = num;
    self.n_player_health_boost = (num - 100);
    ice_uem_xp_disable(self);
    S("Max Health Set to ^2" + num);
}

TrisLineSlide(value)
{
    if(!isdefined(self.trisslide))
    {

        self.trisslide = true;
        SetDvar("r_showTris",1);
        S("Tris Lines ^2ON");

    }
    else
    {
        self.trisslide = undefined;    
        SetDvar("r_showTris",0);
        S("Tris Lines ^1OFF");
    }
}
 
DoFInfo(value)
{
    if(!isdefined(self.dof))
    {

        self.dof = true;
        SetDvar("r_dof_showdebug",1);
        S("DoF Info ^2ON");

    }
    else
    {
        self.dof = undefined;    
        SetDvar("r_dof_showdebug",0);
        S("DoF Info ^1OFF");
    }
}
   
UISlide(value)
{
    if(!isdefined(self.uislide))
    {

        self.uislide = true;
        SetDvar("ui_enabled",1);
        S("UI ^2ON");

    }
    else
    {
        self.uislide = undefined;    
        SetDvar("ui_enabled",0);
        S("UI ^1OFF");
    }
}

FogSlide(value)
{
    if(!isdefined(self.fog))
    {

        self.fog = true;
        SetDvar("r_fog",1);
        S("Fog ^2ON");

    }
    else
    {
        self.fog = undefined;    
        SetDvar("r_fog",0);
        S("Fog ^1OFF");
    }
}