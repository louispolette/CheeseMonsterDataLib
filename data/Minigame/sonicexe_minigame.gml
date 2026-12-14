Key: "sonicexe",
DefaultHiScore: -1,

Icon: function()
{
	return instance_exists(#o("SonicEXE")) ? #o("SonicEXE").SPRITE_CamRadar : #s("CamRadarIcon_SonicEXE");
},

Object: #o("Minigame_SonicEXE"),

Name: function() 
{ 
	return instance_exists(#o("SonicEXE")) ? #o("SonicEXE").MINIGAME_GameName : "Sonic.EXE";
},

Desc: function()
{
	return instance_exists(#o("SonicEXE")) ? #o("SonicEXE").MINIGAME_GameDesc : "Help Tails find his 'good friend Sonic'! Use A and D to move, W to jump. The game will only run when moused over!";
}