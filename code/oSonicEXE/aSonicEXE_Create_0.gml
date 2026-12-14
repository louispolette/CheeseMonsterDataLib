/// IMPORT

Distance = 100;
TailsPos = 0;
Active = true;
SPRITE_CamRadar = skin_sprite(#s("CamRadarIcon_SonicEXE"), ID, "camradar.png");
MINIGAME_GameName = skin_get_attribute(ID, "MINIGAME_GameName", "Sonic.EXE");
MINIGAME_GameDesc = skin_get_attribute(ID, "MINIGAME_GameDesc", "Help Tails find his 'good friend Sonic'! Use A and D to move, W to jump. The game will only run when moused over!");
SOUND_Jump = skin_sound(sfxBitJump, ID, "sq_jump");
SOUND_Die = skin_sound(sfxBitExplosion, ID, "sq_die");
SOUND_IAMGOD = skin_sound(sfxBitExplosion, ID, "sq_IAMGOD");
SPRITE_EXE = skin_sprite(#s("EXE_Exe"), ID, get_sprite_filenames(1, 2));
SPRITE_IAMGOD = skin_sprite(#s("EXE_Ending"), ID, get_sprite_filenames(15, 16));
SPRITE_Idle = skin_sprite(#s("EXE_Tails_Idle"), ID, "sprite_03.png");
SPRITE_Walk = skin_sprite(#s("EXE_Tails_Walk"), ID, get_sprite_filenames(4, 7));
SPRITE_Jump = skin_sprite(#s("EXE_Tails_Jump"), ID, get_sprite_filenames(8, 10));
SPRITE_Dead = skin_sprite(#s("EXE_Tails_Dead"), ID, "sprite_11.png");
JumpSwitchDirection = skin_get_attribute(ID, "JumpSwitchDirection", false);
SPRITE_Ground = skin_sprite(#s("EXE_Ground"), ID, "sprite_12.png");
SPRITE_Wall = skin_sprite(#s("EXE_Wall"), ID, "sprite_13.png");
SPRITE_Background = skin_sprite(#s("EXE_Background"), ID, "sprite_14.png");
SPRITE_Eastereggs = skin_sprite_unlimited(#s("EXE_Eastereggs"), ID, "sprite_eastereggs");
SPRITE_EastereggAnimated = skin_sprite_unlimited(#s("EXE_Eastereggs"), ID, "sprite_easteregganimated");
COLOR_DistanceText = skin_get_attribute(ID, "DistanceTextColor", 3354368);
COLOR_PauseBG = skin_get_attribute(ID, "PauseBGColor", 3354368);
COLOR_PauseText = skin_get_attribute(ID, "PauseTextColor", 13695200);

MinigameID = DataLib.Minigame.#prefix("mg", "sonicexe").ID;

function jumpscare_at_6AM()
{
    if (instance_exists(oJumpscare))
        return false;
    
    if (Active && global.AILevels[ID] > 0)
    {
        jumpscare(ID, 0);
        return true;
    }
    
    return false;
}

var AI = global.AILevels[ID];
var basedist = lerp(100, 2500, (AI - 1) / 19);
Distance = round(max(100, basedist / (0.8 + (global.NightSpeedup * 0.2))));
Distance = round(Distance / 100) * 100;