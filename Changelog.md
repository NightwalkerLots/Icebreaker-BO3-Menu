irc.Title = "ICEBREAKER V5";
irc.Developer  = "NightwalkerLots";
irc.Version    = "1.3.0";
irc.LastUpdate = "April 26th, 2023";
irc.VideoUrl   = "https://youtu.be/eJMF40qjuVY";

irc.Description = "Major Customizability. Created with Custom Maps in mind. This menu is very versatile, and can be used for Semi-Legit, Fully-Modded or even Trolling Gameplay. Includes some unique options such as a UI for quick mods and even a BlackJack Mini-Game! Thank you to the following for making it possible: Serious, Sinful, Leafized, Smokey xKoVx, Zomboss";

var log = new ChangeLog();

log.Date = " Change This Date ";
log.Logs.Add("Added Widows Wine Nades in weapon options");
log.Logs.Add("Added Sound Options in host menu");
log.Logs.Add("Added Zombie Chams");
log.Logs.Add("Added AI logic options to bots you spawn in");
log.Logs.Add("Added Gobble Gum Triggers in Misc Menu");
log.Logs.Add("Added New KillAura in Basic Mods");
log.Logs.Add("Added New Spawnable Beacons & Turrets in Misc Menu");
log.Logs.Add("Added New Damage Overide in Weapons Menu");
log.Logs.Add("Added New Quick Menu via keybind");
log.Logs.Add("Added More Zombie options");
log.Logs.Add("Added Vision options in Misc Menu");
log.Logs.Add("Added FX options in Misc Menu / Also shows in client options");
log.Logs.Add("Added Progress Bar to EE scripts and such");
log.Logs.Add("Added New EndGame Screen Overides");
log.Logs.Add("Added new options in client menu");
log.Logs.Add("Added Config Saving. Saved Menu settings now automatically load into the next game");
log.Logs.Add("Added More Mystery Box Options");
log.Logs.Add("Added Moon Map Options");
log.Logs.Add("Added Ascension Map Options");
log.Logs.Add("Added New Options in SOE Map");
log.Logs.Add("Added Dog Round Options via Map Menu");
log.Logs.Add("Added Player Info HUD in client options");
log.Logs.Add("Added more basic options for client options");
log.Logs.Add("Added New Access Permission of Host which gives client access to client options");
log.Logs.Add("Origin EE Steps can now be done individually");
log.Logs.Add("Bug Fixes to Giving Menu to client");
log.Logs.Add("Bug Fixes to Permenant Insta-Kill");
log.Logs.Add("Bug Fixes to Blackjack Minigame");
log.Logs.Add("Improvements on 'control zombie' script");
log.Logs.Add("Improvements on Modded Lobby Script");
log.Logs.Add("Improvements on SOE EE Script to work faster");
log.Logs.Add("Improvements to Unfair Aimbot");
log.Logs.Add("Enter BeastMode option on SOE now works");
log.Logs.Add("Map-Specific Options now only show when you're loaded on that map");
log.Logs.Add("Toggle Alerts now use cleaner LUI messages. But can be set back to the iprintlnbold style in menu options");
log.Logs.Add("Re-Organized Misc Menu");
log.Logs.Add("Re-Organized Map Menu");
log.Logs.Add("The quick mods UI now only shows what main mods are on. And auto-resizes based on how many options are enabled");



irc.SupportedConfigs.Add(new GameConfig { Game = Games.BO3, Mode = Modes.ZM, Platform = Platforms.PC });
irc.SupportedConfigs.Add(new GameConfig { Game = Games.BO3, Mode = Modes.ZM, Platform = Platforms.Xbox });