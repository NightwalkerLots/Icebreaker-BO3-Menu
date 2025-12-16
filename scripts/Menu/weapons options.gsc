precache_weapons() {
    if(!isdefined(self.submenu) || self.submenu == "none")
        return;
        
    menuId = self GetMenu().i;
    switch(menuId) {

        case "weapons":  //
        AddSubmenu(menuId, "manage_loadout", "[ ^5Manage LoadOut^7 ]");
        AddSubmenu(menuId, "give_weapons", "[ ^5Give Guns^7 ]");
        AddSubmenu(menuId, "drop_weap", "[ ^5Drop Guns^7 ]");
        AddSubmenu(menuId, "weap_edit", "[ ^5Edit Current Weapon^7 ]");
        AddSubmenu(menuId, "set_pack_camo", "[ ^5Set PackaPunch Camo^7 ]");
        AddSubmenu(menuId, "set_favorite_camo", "[ ^5Set Favorite Camo^7 ]");
        AddSubmenu(menuId, "nades", "[ ^5Give Grenades^7 ]");
        AddSubmenu(menuId, "weap_projectile", "[ ^5Projectile Menu^7 ]");
        AddSubmenu(menuId, "wonder_toggles", "[ ^5Wonder Toggles^7 ]");
        AddSubmenu(menuId, "additionalprimaryweapon_limit", "[ ^5MuleKick Weapon Limit^7 ]");
        AddSubmenu(menuId, "self_weapon_limit", "[ ^5Personal Weapon Limit^7 ]");
        AddSubmenu(menuId, "dvar_player_clipSizeMultiplier", "[ ^5Clip Size Multiplier^7 ]");
        AddSubmenu(menuId, "weapon_damage_custom_self", "[ ^5Set Weapon Damage^7 ]");
        AddSubmenu(menuId, "weapon_damage_mult_global", "[ ^5Set Weapon Damage Multiplier^7 ]");
        AddSubmenu(menuId, "weapon_repack_mult", "[ ^5Set Weapon Re-Pack Multiplier^7 ]");
        AddSubmenu(menuId, "dmg_overides", "[ ^5Fun Damage Overides^7 ]");
        AddSubmenu(menuId, "weapon_adv_scripts", "[ ^5Fun Weapon Scripts^7 ]");
        AddSubmenu(menuId, "weap_debug", "[ ^5Weapon Debug Options^7 ]");
        break;

        case "manage_loadout":
        AddOption("Save all current equipment and weapons", menuId, "Save Load Out", ::ManageLoadOut, "save");
        AddOption("Load all saved equipment and weapons", menuId, "Give Load Out", ::ManageLoadOut, "load");
        break;

        case "weapon_repack_mult":
        AddOption("Enables the Re-Pack Multiplier", menuId, "Enable Re-Pack Multiplier", ::WeaponPackMultiplier, "Enable");
        AddOption("Disables the Re-Pack Multiplier", menuId, "Disable Re-Pack Multiplier", ::WeaponPackMultiplier, "Disable");
        AddOption("Print Multiplier for current weapon", menuId, "Print Current Multiplier", ::WeaponPackMultiplier, "Print");
        AddOption("Print Multiplier for current weapon", menuId, "Cheat Add Multiplier", ::WeaponPackMultiplier, "Cheat Add");
        break;

        case "self_weapon_limit":
        for(h = 2; h <= 15; h += 1)
        {
            AddOption("Set Personal Max Primary Weapons Limit", menuId, "Set Weapon Limit to " + h, ::SetMaxWeapons, self, h);
        }
        break;

        case "additionalprimaryweapon_limit":
        for(h = 2; h <= 15; h += 1)
        {
            AddOption("Set Max Primary Weapons Limit\nRequires MuleKick", menuId, "Set Weapon Limit to " + h, ::ice_test_weaponlimit, h);
        }
        break;

        case "give_weapons":
        AddOption("Gives you a random weapon loaded by the map", menuId, "Give Random Weapons", ::IceGiveRandomWeapon);
        AddSubmenu(menuId, "give_custom_weapons", "[ ^5Custom Map Weapons^7 ]");
        AddSubmenu(menuId, "give_wonderweapons", "[ ^5Give Wonder Weapons^7 ]");
        AddSubmenu(menuId, "other_weap", "[ ^5DLC / Other^7 ]");
        AddSubmenu(menuId, "shotguns", "[ ^5Shotguns^7 ]");
        AddSubmenu(menuId, "submachineguns", "[ ^5Submachine Guns^7 ]");
        AddSubmenu(menuId, "assaultrifles", "[ ^5Assault Rifiles^7 ]");
        AddSubmenu(menuId, "lightmachineguns", "[ ^5Light Machine Guns^7 ]");
        AddSubmenu(menuId, "sniper_rifles", "[ ^5Sniper Rifles^7 ]");
        AddSubmenu(menuId, "pistols", "[ ^5Pistols^7 ]");
        break;

        case "set_favorite_camo":
        foreach(k, v in level._camos_)
        {
            AddOption("Will Auto-Apply this camo to weapons you buy", menuId, k, ::ice_toggle_favorite_camo, v);
        }
        break;

        case "weap_debug":
        AddOption("Prints the Weapon Name of Current Weapon", menuId, "Print Current Weapon", ::Print_Current_Weapon);
        AddOption("Prints ID of current tactical grenade", menuId, "Print Current Tactical", ::Print_Current_Tactical);
        AddOption("Print all supported attachments for \ncurrent weapon", menuId, "Print Supported Attachments", ::Print_Supported_Attachments);
        break;

        case "wonder_toggles":
        #ifdef ZM AddOption("Swords, Annihilater, Ragnoraks", menuId, "Toggle Unlimited Gadget", ::UnlimitedSword); #endif
        #ifdef ZM AddOption("Always full shield durability", menuId, "Toggle Unlimited Sheild", ::UnlimitedSheild); #endif
        #ifdef ZM AddOption("MiniGun never runs out", menuId, "Toggle Perm MiniGun", ::Unlimited_minigun); #endif
        break;

        case "give_wonderweapons":
        #ifdef ZM
        AddOption("Only spawn weapons the map uses", menuId, "Ray Gun", ::givewonder, "ray_gun");
        AddOption("Only spawn weapons the map uses", menuId, "Ray gun Upgraded", ::givewonder, "ray_gun_upgraded");
        AddOption("Only spawn weapons the map uses", menuId, "Ray Gun MK3", ::givewonder, "raygun_mark3");
        AddOption("Only spawn weapons the map uses", menuId, "Death Machine", ::givewonder, "minigun");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Kor-Maroth", ::givewonder, "idgun_0");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Mar-Astagua", ::givewonder, "idgun_1");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Nar-Ullaqua", ::givewonder, "idgun_2");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Interdimensional Gun", ::givewonder, "idgun");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Rocket Shield", ::givewonder, "zod_riotshield");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Beast Grapple & Shock", ::givewonder, "zombie_beast_grapple_dwr");
        if(level.script == "zm_zod") AddOption("Only spawn weapons the map uses", menuId, "Rocket Shield mk2", ::givewonder, "zod_riotshield_upgraded");
        if(level.script == "zm_asylum" || level.script == "zm_sumpf") AddOption("Only spawn weapons the map uses", menuId, "Wunderwaffe DG-3 JZ", ::givewonder, "tesla_gun_upgraded");
        if(level.script == "zm_asylum" || level.script == "zm_sumpf") AddOption("Only spawn weapons the map uses", menuId, "Wunderwaffe DG-2", ::givewonder, "tesla_gun");
        if(level.script == "zm_genesis") AddOption("Only spawn weapons the map uses", menuId, "Gauntlet of Siegfried", ::givewonder, "dragon_gauntlet_flamethrower");
        if(level.script == "zm_theater" || level.script == "zm_cosmodrome") AddOption("Only spawn weapons the map uses", menuId, "Thundergun", ::givewonder, "thundergun");
        if(level.script == "zm_theater" || level.script == "zm_prototype") AddOption("Only spawn weapons the map uses", menuId, "Annihilator", ::givewonder, "hero_annihilator");
        #endif
        break;

        case "other_weap":
        AddOption("Only spawn weapons the map uses", menuId, "RPK", ::givewonder, "lmg_rpk");
        AddOption("Only spawn weapons the map uses", menuId, "FFR", ::givewonder, "dualoptic_ar_famas");
        AddOption("Only spawn weapons the map uses", menuId, "M16", ::givewonder, "ar_m16");
        AddOption("Only spawn weapons the map uses", menuId, "M14", ::givewonder, "ar_m14");
        break;
        
        case "shotguns":
        AddOption("Give yourself selected weapon", menuId, "Haymaker 12", ::givewonder, "shotgun_fullauto");
        AddOption("Give yourself selected weapon", menuId, "Argus", ::givewonder, "shotgun_precision");
        AddOption("Give yourself selected weapon", menuId, "KRM-262", ::givewonder, "shotgun_pump");
        AddOption("Give yourself selected weapon", menuId, "205 Brecci", ::givewonder, "shotgun_semiauto");
        break;
        
        case "submachineguns":
        AddOption("Give yourself selected weapon", menuId, "Kuda", ::givewonder, "smg_standard");
        AddOption("Give yourself selected weapon", menuId, "Pharo", ::givewonder, "smg_burst");
        AddOption("Give yourself selected weapon", menuId, "Vesper", ::givewonder, "smg_fastfire");
        AddOption("Give yourself selected weapon", menuId, "VMP", ::givewonder, "smg_versatile");
        AddOption("Give yourself selected weapon", menuId, "Weevil", ::givewonder, "smg_capacity");
        AddOption("Give yourself selected weapon", menuId, "Bootlegger", ::givewonder, "smg_sten");
        break;

        case "assaultrifles":
        AddOption("Give yourself selected weapon", menuId, "KN-44", ::givewonder, "ar_standard");
        AddOption("Give yourself selected weapon", menuId, "ICR-1", ::givewonder, "ar_accurate");
        AddOption("Give yourself selected weapon", menuId, "HVK-30", ::givewonder, "ar_cqb");
        AddOption("Give yourself selected weapon", menuId, "Man-O-War", ::givewonder, "ar_damage");
        AddOption("Give yourself selected weapon", menuId, "M8A7", ::givewonder, "ar_longburst");
        AddOption("Give yourself selected weapon", menuId, "Shieva", ::givewonder, "ar_marksman");
        break;
        
        case "lightmachineguns":
        AddOption("Give yourself selected weapon", menuId, "Dingo", ::givewonder, "lmg_cqb");
        AddOption("Give yourself selected weapon", menuId, "48 Dredge", ::givewonder, "lmg_heavy");
        AddOption("Give yourself selected weapon", menuId, "BRM", ::givewonder, "lmg_light");
        AddOption("Give yourself selected weapon", menuId, "Gorgon", ::givewonder, "lmg_slowfire");
        break;
        
        case "sniper_rifles":
        AddOption("Give yourself selected weapon", menuId, "SVG-100", ::givewonder, "sniper_powerbolt");
        AddOption("Give yourself selected weapon", menuId, "Drakon", ::givewonder, "sniper_fastsemi");
        AddOption("Give yourself selected weapon", menuId, "Locus", ::givewonder, "sniper_fastbolt");
        break;
    
        case "pistols":
        AddOption("Give yourself selected weapon", menuId, "RK5", ::givewonder, "pistol_burst");
        AddOption("Give yourself selected weapon", menuId, "L-CAR 9", ::givewonder, "pistol_fullauto");
        AddOption("Give yourself selected weapon", menuId, "Bloodhound", ::givewonder, "pistol_revolver38");
        AddOption("Give yourself selected weapon", menuId, "MR6", ::givewonder, "pistol_standard");
        break;
        
        case "apothicon_swords":
        AddOption("Give yourself selected weapon", menuId, "Shobozzor Ullagua (Floyd)", ::givewonder, "glaive_apothicon_0");
        AddOption("Give yourself selected weapon", menuId, "Ullamargor Zortuk (Vincent)", ::givewonder, "glaive_apothicon_1");
        AddOption("Give yourself selected weapon", menuId, "Astanar Nethurgast (Jessica)", ::givewonder, "glaive_apothicon_2");
        AddOption("Give yourself selected weapon", menuId, "Maroth Zorguamat (Nero)", ::givewonder, "glaive_apothicon_3");
        break;
        
        case "keeper_sword":
        AddOption("Give yourself selected weapon", menuId, "Kreesaleet la Ahmahm (Floyd)", ::givewonder, "glaive_keeper_0");
        AddOption("Give yourself selected weapon", menuId, "Kreelasha lu Ahmkhaaleet (Vincent)", ::givewonder, "glaive_keeper_1");
        AddOption("Give yourself selected weapon", menuId, "Goahlo lu Kortahn (Jessica)", ::givewonder, "glaive_keeper_2");
        AddOption("Give yourself selected weapon", menuId, "Shaitahn lu Kreemahogra (Nero)", ::givewonder, "glaive_keeper_3");
        break;
        
        case "origin_staffs":
        AddOption("Give yourself selected weapon", menuId, "Wind Staff", ::givewonder, "staff_air");
        AddOption("Give yourself selected weapon", menuId, "Fire Staff", ::givewonder, "staff_fire");
        AddOption("Give yourself selected weapon", menuId, "Ice Staff", ::givewonder, "staff_water");
        AddOption("Give yourself selected weapon", menuId, "Lightning Staff", ::givewonder, "staff_lightning");
        break;

        case "origin_staffs_upgraded":
        AddOption("Give yourself selected weapon", menuId, "Wind Staff", ::tomb_staff_give, "staff_air_upgraded3");
        AddOption("Give yourself selected weapon", menuId, "Fire Staff", ::tomb_staff_give, "staff_fire_upgraded3");
        AddOption("Give yourself selected weapon", menuId, "Ice Staff", ::tomb_staff_give, "staff_water_upgraded3");
        AddOption("Give yourself selected weapon", menuId, "Lightning Staff", ::tomb_staff_give, "staff_lightning_upgraded3");
        break;
        
        case "origin_staffs_":
        AddOption("Give yourself selected weapon", menuId, "Wind Staff", ::givewonder, "staff_air");
        AddOption("Give yourself selected weapon", menuId, "Fire Staff", ::givewonder, "staff_fire");
        AddOption("Give yourself selected weapon", menuId, "Ice Staff", ::givewonder, "staff_water");
        AddOption("Give yourself selected weapon", menuId, "Lightning Staff", ::givewonder, "staff_lightning");
        break;
        
        case "nades":
        AddOption("Give yourself selected weapon", menuId, "Widow Wine Grenades", ::ww_grenade_give);
        AddOption("Give yourself selected weapon", menuId, "Infinite Grenades", ::PermGrenade);
        AddOption("Give yourself selected weapon", menuId, "Cluster Grenades", ::SimpleToggle, "Cluster Grenades", ::ClusterGrenades);
        AddOption("Give yourself selected weapon", menuId, "Frag Grenade", ::givewonder, "frag_grenade");
        #ifdef ZM
        if(isDefined(level.w_octobomb)) AddOption("Give yourself selected weapon", menuId, "Lil Arnie", ::givewonder, "octobomb");
        if(isDefined(level.w_octobomb_upgraded)) AddOption("Give yourself selected weapon", menuId, "Lil Arnie Upgraded", ::givewonder, "octobomb_upgraded");
        AddOption("Give yourself selected weapon", menuId, "Trip Mine", ::givewonder, "bouncingbetty");
        //AddOption("Give yourself selected weapon", menuId, "Trip Mine Holly", ::givewonder, "bouncingbetty_holly");
        //AddOption("Give yourself selected weapon", menuId, "Trip Mine Devil", ::givewonder, "bouncingbetty_devil");
        if(isDefined(level.weaponzmcymbalmonkey)) AddOption("Give yourself selected weapon", menuId, "Monkey Bomb", ::givewonder, "cymbal_monkey");
        if(isDefined(level.w_cymbal_monkey_upgraded)) AddOption("Give yourself selected weapon", menuId, "Monkey Bomb Upgraded", ::givewonder, "cymbal_monkey_upgraded");
        #endif
        break;

        case "weap_projectile":   
        AddSubmenu(menuId, "bullet_dp", "[ ^5Shotgun Amount^7 ]");
        if(level.script == "zm_irondragon" || level.script == "zm_castle" ) AddSubmenu(menuId, "bow_projectiles", "[ ^5Bow Bullets^7 ]");
        if(level.script == "zm_tomb" ) AddSubmenu(menuId, "staff_projectiles", "[ ^5Staff Bullets^7 ]");        
        AddOption(undefined, menuId, "Reset Bullet", ::SetProjectiles, 0, 1);
        AddOption("Shoot WW Grenades", menuId, "Widow Wine Grenade Bullets", ::ice_shoot_ww_grenades, self);
        AddOption("Grenades that Ricochet", menuId, "Bouncy Grenade Bullets", ::ice_shoot_grenades, self);
        AddOption("Bullets that bounce off walls", menuId, "Toggle Ricochet Bullets", ::toggleRicochetBullets);
        AddOption("Shoot like a raygun", menuId, "Ray Gun Bullet", ::SetProjectiles, "ray_gun", 0, "Ray Gun Projectile");
        AddOption("Shoot like a raygun", menuId, "Ray Gun Upgraded Bullet", ::SetProjectiles, "ray_gun_upgraded", 0, "Ray Gun Upgraded Projectile");
        AddOption("Shoot like a minigun", menuId, "Mini Gun Bullet", ::SetProjectiles, 0, 3, 0);
        AddOption("Shoot RPG Missles", menuId, "Launcher Bullet", ::SetProjectiles, "launcher_standard_upgraded", 0, "Missle Projectile");
        AddOption("Spawns Shotgun projectiles", menuId, "Shotgun Gun", ::SetProjectiles, "default", 2, 12);
        break;

        case "bow_projectiles":
        AddOption("Shoots Selected Projectile", menuId, "Elemental Bow Bullets", ::SetProjectiles, "elemental_bow", 0, "Elemental Bow");
        AddOption("Shoots Selected Projectile", menuId, "Wolf Bow Bullets", ::SetProjectiles, "elemental_bow_wolf_howl4", 0, "Wolf Bow");
        AddOption("Shoots Selected Projectile", menuId, "Lightning Bow Bullets", ::SetProjectiles, "elemental_bow_storm4", 0, "Lightning Bow");
        AddOption("Shoots Selected Projectile", menuId, "Fire Bow Bullets", ::SetProjectiles, "elemental_bow_rune_prison4", 0, "Fire Bow");
        AddOption("Shoots Selected Projectile", menuId, "Void Bow Bullets", ::SetProjectiles, "elemental_bow_demongate4", 0, "Void Bow");
        break;

        case "staff_projectiles":
        AddOption("Shoots Selected Projectile", menuId, "Wind Staff Bullets", ::SetProjectiles, "staff_air", 0, "Wind Staff");
        AddOption("Shoots Selected Projectile", menuId, "Fire Staff Bullets", ::SetProjectiles, "staff_fire", 0, "Fire Staff");
        AddOption("Shoots Selected Projectile", menuId, "Ice Staff Bullets", ::SetProjectiles, "staff_water", 0, "Ice Staff");
        AddOption("Shoots Selected Projectile", menuId, "Lightning Staff Bullets", ::SetProjectiles, "staff_lightning", 0, "Lightning Staff");
        break;
        
        case "all_player_weapon":
        #ifdef ZM
        AddOption("Pack Everyone's current equipped weapon", menuId, "Upgrade Current Weapon", ::all_pap_action);
        AddOption("Unlimted Sword and such", menuId, "Toggle Unlimited Gadget", ::AllUnlimitedSword);   
        AddOption("Give everyone selected weapon", menuId, "Give Shovel (origins)", ::give_shovel_player, 1);     
        AddOption("Give everyone selected weapon", menuId, "Ray Gun", ::allgivewonder, "ray_gun");
        AddOption("Give everyone selected weapon", menuId, "Ray gun MK2", ::allgivewonder, "ray_gun_upgraded");
        AddOption("Give everyone selected weapon", menuId, "Death Machine", ::allgivewonder, "minigun");
        AddOption("Give everyone selected weapon", menuId, "Interdimensional Gun", ::allgivewonder, "idgun");
        AddOption("Give everyone selected weapon", menuId, "Wunderwaffe DG-3 JZ", ::allgivewonder, "tesla_gun_upgraded");
        AddOption("Give everyone selected weapon", menuId, "Wunderwaffe DG-2", ::allgivewonder, "tesla_gun");
        AddOption("Give everyone selected weapon", menuId, "Thundergun", ::allgivewonder, "thundergun");
        AddOption("Give everyone selected weapon", menuId, "Rocket Shield", ::allgivewonder, "zod_riotshield");
        AddOption("Give everyone selected weapon", menuId, "Rocket Shield mk2", ::allgivewonder, "zod_riotshield_upgraded");
        AddOption("Give everyone selected weapon", menuId, "Beast Grapple & Shock", ::allgivewonder, "zombie_beast_grapple_dwr");
        #endif
        break;

        case "weapon_adv_scripts":
        AddOption("Allows an AAT to trigger randomly on zombies\nthat are shot by you", menuId, "Toggle Random AAT Trigger", ::ToggleRandomAAT, self);
        AddOption("Shield always full durability", menuId, "Toggle Unbreakable Shield", ::ice_unbreakable_shield, self);
        AddOption("No Weapon Bullet Spread", menuId, "Toggle No Spread", ::ReducedSpread, self);
        AddOption("Good for Semi-Auto guns", menuId, "Toggle Rapid Fire", ::ice_do_rapidfire, self);
        AddOption("All Zombies will chase grenads you throw", menuId, "Toggle Destract Grenades", ::super_nades, self);
        AddOption("Grenades fly to zombies", menuId, "Toggle Magnet Nades", ::magnet_nade, self);
        AddOption("Quickly cycles through all camos\nReloading and Weapon switching might be hard", menuId, "^4D^6i^2s^5c^1o^7 Camo Toggle", ::StartCamoDisco);
        break;
        
        case "give_camo":
        foreach(k, v in level._camos_)
        {
            AddOption("Give yourself selected camo", menuId, k, ::GiveCamo, v);
        }
        break;

        case "set_pack_camo":
        foreach(k, v in level._camos_)
        {
            AddOption("Set the Map's Pack Camo", menuId, k, ::ice_setlevel_packcamo, v);
        }
        break;

        case "weap_edit":
        AddSubmenu(menuId, "give_aat", "[ ^5Set AAT^7 ]");
        AddSubmenu(menuId, "give_Attachments_Self", "[ ^5Give Attachments^7 ]");
        AddSubmenu(menuId, "give_camo", "[ ^5Give Camo^7 ]");
        AddOption("(Ultimate Experiance Mod)\nUpgrades Enchantment on your weapon. Need to regular upgrade it first.", menuId, "UEM Upgrade Weapon", ::uem_pack_weapon, self);
        #ifdef ZM AddOption("Pack and Punch your Current weapon", menuId, "Upgrade Current Weapon", ::pap_action, self, self GetCurrentWeapon()); #endif
        break;

        case "dmg_overides":
        if(level.script == "zm_cosmodrome" || level.script == "zm_moon") AddOption(undefined, menuId, "Toggle BlackHole Bullets", ::ice_spawn_blackhole);
        AddOption("All explosion damage is infinite damage", menuId, "Explosion Damage is Infinite", ::InfiniteExplosionDamage, self);
        AddOption("Broken on origins tho", menuId, "Toggle InstaKill Melee", ::ice_super_melee, self);
        AddOption("Makes Melee like mini-thundergun", menuId, "Toggle Explosive Melee", ::explosive_melee);
        AddOption("Wonderwaffe bullets with no chain limit", menuId, "Toggle Chain Electric Damage", ::ice_enable_electric_damage, self);
        AddOption("All your damage is explosive", menuId, "Toggle Explosive Damage", ::ice_enable_explosive_damage, self);
        AddOption("Fireworks AAT on every bullet", menuId, "Toggle FireWork Damage", ::ice_enable_firework_damage, self);
        break;

        case "give_Attachments_Self":
        AddOption("Custom Attachment loadout the Dev Likes", menuId, "Give Dev's Loadout", ::DoDevLoadOut, self);
        AddOption("All attachments that are accepted \nby current weapon", menuId, "Give All Attachments", ::ice_give_all_attachments, self);
        AddSubmenu(menuId, "give_sights_self", "[ ^5Give Sights^7 ]");
        AddOption(undefined, menuId, "Silencer", ::Add_Weapon_Attachment, self, "suppressed");
        AddOption("Extra Damage", menuId, "High Caliber", ::Add_Weapon_Attachment, self, "damage");
        AddOption("Ranged Damage Cut-off", menuId, "Extended Barrel", ::Add_Weapon_Attachment, self, "extbarrel");
        AddOption(undefined, menuId, "Extended Clip", ::Add_Weapon_Attachment, self, "extclip");
        AddOption(undefined, menuId, "Fast Mag", ::Add_Weapon_Attachment, self, "fastreload");
        AddOption("Not for every weapon", menuId, "Rapid Fire", ::Add_Weapon_Attachment, self, "rf");
        AddOption("Target Pentration", menuId, "FMJ", ::Add_Weapon_Attachment, self, "fmj");
        AddOption(undefined, menuId, "Grip", ::Add_Weapon_Attachment, self, "grip");
        AddOption(undefined, menuId, "Laser Sight", ::Add_Weapon_Attachment, self, "steadyaim");
        AddOption(undefined, menuId, "Quick Draw", ::Add_Weapon_Attachment, self, "quickdraw");
        //AddOption(undefined, menuId, "Dual Wield", ::Add_Weapon_Attachment, self, "dw");
        AddOption(undefined, menuId, "Kill Counter", ::Add_Weapon_Attachment, self, "gmod7");
        break;

        case "give_sights_self":
        AddOption("Basic Red Dot Sight", menuId, "Elo Sight", ::Add_Weapon_Attachment, self, "reddot");
        AddOption("Basic Reflex Sight", menuId, "Reflex Sight", ::Add_Weapon_Attachment, self, "reflex");
        AddOption("Bigger 3x Sight", menuId, "Acog Sight", ::Add_Weapon_Attachment, self, "acog");
        AddOption("Not for all weapons", menuId, "Dual Optic", ::Add_Weapon_Attachment, self, "dualoptic");
        AddOption("Not for all weapons", menuId, "NightVision Optic", ::Add_Weapon_Attachment, self, "ir");
        AddOption("Bigger Red Dot Sight", menuId, "Holo Sight", ::Add_Weapon_Attachment, self, "holo");
        break;

    }
}