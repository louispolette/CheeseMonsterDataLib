Name: "Sonic.EXE",
Mechanic: "He'll add a special minigame to your minigame tab, finish it before the end of the night.",
Tips: ["It's best to do Sonic.EXE's minigame during any amount of downtime."],

Groups: ["EndOfNightKillers"],
Tags: ["SupportsSkins"],

JumpscareSprite: #s("Jumpscare_SonicEXE"),
SalvageSprite: #s("EXE_SalvageLoc"),
Tile: #s("Tile_SonicEXE"),

Lethality: "Manageable",
ScheduleType: 2,
DefenseProcedure: ["Minigames"],
SalvageValue: 1600,

Object: #o("SonicEXE"),

ExtrasRender: #FB("SonicEXE"),
ExtrasDesc: ["Freddy's was always known to be strange when it came to gaming consoles in their restaurants. Mainly because they would always get haunted somehow, which naturally made a bunch of parents quite upset. So much it got to the point where consoles were banned from the restaurants entirely. However, that didn't stop one maniac that went only by the name of 'X' from attempting to hook up his Sega Genesis to the security mainframe to play Sonic 2. Unfortunately for the poor sap, he plugged it into a faulty power source and now haunts the cartridge. Always attempting to make people 'play his game' so he can steal their souls. What does he do with them, you ask? Good question. Does he even know how to make a proper game that isn't a walking simulator? Even better question.", "Originally this part of the dev notes talked about why I didn't use Foxy.exe... then he officially got added! (Congrats Foxy.EXE!)\n\nSonic.EXE is a huge hyperfixation of mine, and I thought putting one of those generic EXE games that were all the rage in the 2010s as an entire gimmick in a FNaF fangame was REALLY funny. It was also partially inspired after I saw that one fangame called 'The Cabin,' and immediately thought of the same gimmick for Sonic.EXE. This was mostly a practice run for making an animatronic, and I gotta say, it was really fun, though a lot of the coding decisions made in this game are REALLY strange.\n\nThe EXE was originally supposed to be MYSTCrimson, but it kinda got turned into its own take, which, to be completely honest is perfect for Frickbear's standards"],

Voicelines: {
	Selection: #voc("SonicEXE_Selection"),
	DeathQuips: [#voc("SonicEXE_heart"), #voc("SonicEXE_ordinary"), #voc("SonicEXE_outcome"),
	             #voc("SonicEXE_slowpoke"), #voc("SonicEXE_crimson"), #voc("SonicEXE_allyouhad"),
				 #voc("SonicEXE_whisperofsoul"), #voc("SonicEXE_spiritsofhell"), #voc("SonicEXE_hat")],
	Deathcoin: #voc("SonicEXE_Deathcoin")
},

Scream: sfxJumpscareDemonic,

Colors: ["Red", "Blue"],
Debut: { Name: "Sonic.EXE", Year: 2011 },
VA: "Blue Nitro",
AnimatronicSet: "Creepypasta",
SalvageHeight: 32