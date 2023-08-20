flyableUfo() {
    SR("Entering Drivable UFO");
    instuctions = ("^5Navigate UFO ^7: ^1[{+speed_throw}] ^5Shoot ^7: ^1[{+attack}]\n^5Exit UFO ^7: ^1[{+melee}]");
    text = self createText("default", 1.2, 1, instuctions, "TOPLEFT", "MIDDLE", 235, -170, 1, quickcolor);

    self.ice_ufo_text = text;
    self.ice_ufo_mode = true;
    self SetMenuOpen(false);
    self enableInvulnerability();
    self setClientUIVisibilityFlag("hud_visible", 1);
    crosshair(1, 0);
    savedOrigin = self.origin;
    ufo = [];
    ufo["top"] = spawnSM((self.origin[0], self.origin[1], 800), "zombie_teleporter_pad");
    ufo["bottom"] = spawnSM((ufo["top"].origin[0], ufo["top"].origin[1], 800), "zombie_teleporter_pad", (0, 0, -180));
    ufo["fx"] = spawnSM((ufo["top"].origin[0], ufo["top"].origin[1], 800), "tag_origin", (-270, 0, 0));
    ufo["bottom"] linkTo(ufo["top"]);
    ufo["fx"] linkTo(ufo["top"]);
    ufo["top"] thread ufoAngles(self);
    SetDvar("cg_thirdPerson", 1);
    SetDvar("cg_thirdPersonRange", 500);
    SetDvar("ui_hud_hardcore", 1);
    SetDvar("cg_drawCrosshair", 0);
    self playerLinkTo(ufo["top"]);
    self thread javelinHud();
    playFxOnTag("maps/zombie/fx_zombie_factory_marker", ufo["fx"], "tag_origin");
    playFxOnTag("maps/mp_maps/fx_mp_light_lamp", ufo["fx"], "tag_origin");
    self hide();
    self disableWeapons();
    self disableOffHandWeapons();
    self.justShot = undefined;
    wait .3;
    while (1) {
        if (self adsButtonPressed()) {
            vec = anglesToForward(self getPlayerAngles());
            ufo["top"] moveTo(ufo["top"].origin + (vec[0] * 45, vec[1] * 45, 0), .1);
        }
        if (self attackButtonPressed()) {
            if (!isDefined(self.justShot)) {
                self.justShot = true;
                self thread ufoShoot(ufo["top"].origin, ufo["top"]);
            }
        }
        if (self useButtonPressed()) {
            if (!isDefined(self.justShotNuke)) {
                self.justShotNuke = true;
                self thread ufoNuke();
            }
        }
        if (self MeleeButtonPressed()) break;
        wait .05;
    }
    keys = getArrayKeys(ufo);
    if( isDefined(self.draw_crosshair) ) {
        crosshair(1, 0);
    }
    SR("Exiting UFO");
    self.ice_ufo_mode = undefined;
    for (a = 0; a < keys.size; a++) ufo[keys[a]] remove();
    self setOrigin(savedOrigin);
    self enableWeapons();
    self enableOffHandWeapons();
    if( !isDefined( self.has_godmode ) ) { self DisableInvulnerability(); }
    SetDvar("cg_thirdPerson", 0);
    SetDvar("cg_thirdPersonRange", 120);
    SetDvar("ui_hud_hardcore", 0);
    SetDvar("cg_drawCrosshair", 1);
    self.ice_ufo_text destroy();
    self show();
    self.justShot = undefined;
}

ufoAngles(who) {
    while (isDefined(self)) {
        who takeWeapon("stielhandgranate");
        self rotateTo(who getPlayerAngles(), .1);
        wait .05;
    }
}

ufoShoot(org, ufo) {
    self endon("disconnect");
    self endon("death");
    rgun = GetWeapon("ray_gun");
    for (a = 0; a < 5; a++) {
        if (!isDefined(ufo)) break;
        orb = spawnSM(org, "tag_origin");
        playFxOnTag("zombie/fx_powerup_on_green_zmb", orb, "tag_origin");
        self playSoundToPlayer(rgun.firesoundplayer, self);
        orb moveTo(self lookPos(), .4);
        orb thread impactSound("grenade_explode");
        wait .05;
    }
    self.justShot = undefined;
}

ufoNuke() {
    self endon("disconnect");
    self endon("death");
    nuke = spawnSM(self.origin - (0, 0, 40), "zombie_bomb", (90, 0, 0));
    playSoundAtPosition("weap_pnzr_fire", nuke.origin);
    collision = bulletTrace(nuke.origin, nuke.origin - (0, 0, 5000), 0, self)["position"];
    nuke moveTo(collision, .35);
    nuke waittill("movedone");
    playFx("_t6/misc/fx_zombie_mini_nuke_hotness", nuke.origin + (0, 0, 30));
    playFx("_t6/misc/fx_zombie_mini_nuke_hotness_hotness", nuke.origin + (0, 0, 30));
    playSoundAtPosition("nuke_flash", nuke.origin + (0, 0, 30));
    playSoundAtPosition("nuked", nuke.origin + (0, 0, 30));
    killZombiesWithinDistance(nuke.origin + (0, 0, 30), 200);
    earthQuake(1, 1, nuke.origin + (0, 0, 30), 100);
    nuke remove();
    self.justShotNuke = true;
    wait 1;
    self.justShotNuke = undefined;
}

impactSound(sound) {
    self waittill("movedone");
    playSoundAtPosition(sound, self.origin);
    playFx("misc/fx_zombie_powerup_grab", self.origin);
    playFx("misc/fx_zombie_powerup_wave", self.origin);
    playfx(level._effect["teleport_splash"], self.origin + vectorscale((0, 0, 1), 10));
    killZombiesWithinDistance(self.origin, 150, "cloud");
    earthQuake(.4, 1, self.origin, 100);
    self remove();
}

javelinHud() {
    modelTarget = spawnSM(self lookPos() - (0, 0, 50), "tag_origin");
    target = self spawnObjPointer(self, modelTarget.origin, "javelin_hud_target", true, self);
    target setTargetEnt(modelTarget);
    while (1) {
        modelTarget moveTo(self lookPos() - (0, 0, 50), .15);
        if (self MeleeButtonPressed()) break;
        wait .05;
    }
    target clearTargetEnt();
    target destroy();
    modelTarget remove();
}