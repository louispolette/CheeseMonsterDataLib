/// IMPORT

if (!surface_exists(global.MinigameSurface))
    global.MinigameSurface = surface_create(160, 144);

var EXE = #o("SonicEXE");
var Tails = #o("EXE_Tails");
surface_set_target(global.MinigameSurface);
draw_clear_alpha(c_black, 0);

if (instance_exists(EXE))
{
    var NotSkinEastereggs = global.SkinsFunctional[EXE.ID] < 0;
    
    if (Initialize)
    {
        instance_destroy(Tails);
        instance_create_depth(80, 72, depth - 1, Tails);
        Tails.sprite_index = EXE.SPRITE_Idle;
        Tails.image_speed = 0.7;
        DistanceTravelled = EXE.TailsPos;
        Goal = EXE.Distance;
        Started = false;
        Initialize = false;
        TailsDir = 0;
        TailsXscale = 1;
        TailsJump = 0;
        TailsHeight = 0;
        TailsJumpDivided = false;
        
        if (NotSkinEastereggs)
            EasterEgg = choose(0, 1, 2, 3, 7, 8);
        else
            EasterEgg = irandom(sprite_get_number(EXE.SPRITE_Eastereggs));
        
        BlackRingFrame = 0;
        IAMGODDrawn = false;
        IAMGODFrame = 0;
    }
    
    var MonitorDownPause = false;
    
    if (room == Office)
    {
        if (global.MonitorSystem != "Games" || !global.CamUp)
            MonitorDownPause = true;
    }
    
    if (mouse_in_minigame_window() && !MonitorDownPause)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            mouse_clear(mb_left);
            Paused = false;
        }
        
        if (input_check_pressed(UnknownEnum.Value_0))
        {
            input_clear(UnknownEnum.Value_0);
            Paused = false;
        }
    }
    else if ((!mouse_in_minigame_window() || MonitorDownPause) && !Won)
    {
        Paused = true;
    }
    
    draw_sprite(EXE.SPRITE_Background, 0, 0 - ((floor(DistanceTravelled) / 2) % 160), 0);
    draw_sprite(EXE.SPRITE_Background, 0, 160 - ((floor(DistanceTravelled) / 2) % 160), 0);
    draw_sprite(EXE.SPRITE_Background, 0, -160 - ((floor(DistanceTravelled) / 2) % 160), 0);
    
    for (var i = 0; i < 22; i++)
        draw_sprite(EXE.SPRITE_Ground, 0, (i * 16) - 32 - (floor(DistanceTravelled) % 16), 100);
    
    draw_sprite(EXE.SPRITE_Wall, 0, -127 - floor(DistanceTravelled), 0);
    var ThisWasFuckingHellToPutTogetherOhMyGODDDDDDDUDE = 0;
    var IsAnimatedSkinEgg = !NotSkinEastereggs && EasterEgg == sprite_get_number(EXE.SPRITE_Eastereggs);
    
    if (!Paused && ((NotSkinEastereggs && EasterEgg == 3) || IsAnimatedSkinEgg))
        BlackRingFrame += 0.25;
    
    var MaxFrames = NotSkinEastereggs ? 4 : sprite_get_number(EXE.SPRITE_EastereggAnimated);
    
    if (BlackRingFrame >= MaxFrames)
        BlackRingFrame = 0;
    
    if (NotSkinEastereggs)
        draw_sprite(#s("EXE_Eastereggs"), EasterEgg + BlackRingFrame, -87 - floor(DistanceTravelled), 100);
    else if (IsAnimatedSkinEgg)
        draw_sprite(EXE.SPRITE_EastereggAnimated, BlackRingFrame, -87 - floor(DistanceTravelled), 100);
    else
        draw_sprite(EXE.SPRITE_Eastereggs, EasterEgg, -87 - floor(DistanceTravelled), 100);
    
    if (!Paused)
    {
        Tails.image_speed = 0.7;
        TailsDir = input_check(UnknownEnum.Value_5) - input_check(UnknownEnum.Value_3);
        
        if (DistanceTravelled <= Goal)
            DistanceTravelled += ((DistanceTravelled <= -195 && TailsDir < 0) ? 0 : (TailsDir * 1.3));
        
        if (input_check(UnknownEnum.Value_2) && TailsHeight == 0 && !Won)
        {
            TailsJump = 5;
            audio_play_sound(EXE.SOUND_Jump, 5, false);
        }
        
        if (!input_check(UnknownEnum.Value_2) && TailsHeight != 0 && !TailsJumpDivided && TailsJump > 0 && !Won)
        {
            TailsJump /= 5;
            TailsJumpDivided = true;
        }
        
        if (TailsHeight != 0)
            TailsJump -= 0.3;
        
        if (TailsHeight < 0 && !Won)
        {
            TailsHeight = 0;
            TailsJump = 0;
            TailsJumpDivided = false;
        }
        
        TailsHeight += TailsJump;
        EXE.TailsPos = DistanceTravelled;
    }
    
    if (DistanceTravelled >= Goal && TailsHeight == 0 && !Won)
    {
        Won = true;
        TailsJump = 5;
        audio_play_sound(EXE.SOUND_Die, 5, false);
        Tails.sprite_index = EXE.SPRITE_Dead;
        array_delete(oCameraUI.AvailableMinigames, array_get_index(oCameraUI.AvailableMinigames, MinigameID), 1);
        EXE.Active = false;
    }
    
    if (instance_exists(Tails))
    {
        draw_sprite_ext(Tails.sprite_index, Tails.image_index, Tails.x, floor(Tails.y - TailsHeight), (Tails.sprite_index == #s("EXE_Tails_Jump") && !EXE.JumpSwitchDirection) ? 1 : TailsXscale, 1, 0, c_white, 1);
        
        if (Tails.sprite_index != EXE.SPRITE_Dead)
        {
            if (TailsDir != 0 && TailsHeight == 0)
                Tails.sprite_index = EXE.SPRITE_Walk;
            else if (TailsHeight == 0)
                Tails.sprite_index = EXE.SPRITE_Idle;
            else
                Tails.sprite_index = EXE.SPRITE_Jump;
            
            if (TailsDir != 0)
                TailsXscale = TailsDir;
        }
    }
    
    if (Won && TailsHeight < -100 && !IAMGODDrawn)
    {
        IAMGODDrawn = true;
        audio_play_sound(EXE.SOUND_IAMGOD, 5, false);
    }
    
    draw_sprite(EXE.SPRITE_EXE, Won, floor((87 + Goal) - floor(DistanceTravelled)), 100);
    draw_set_font(global.FontGameboy);
    draw_set_halign(fa_center);
    
    if (!Won || floor(Goal - DistanceTravelled) == -1)
    {
        var RealGoal = floor(Goal - DistanceTravelled);
        draw_text_color(80, 2, "DISTANCE LEFT\n" + ((RealGoal > -1) ? string(RealGoal) : "0"), EXE.COLOR_DistanceText, EXE.COLOR_DistanceText, EXE.COLOR_DistanceText, EXE.COLOR_DistanceText, 1);
    }
    
    if (Paused)
    {
        Tails.image_speed = 0;
        draw_set_halign(fa_center);
        draw_rectangle_color(0, 64, 160, 80, EXE.COLOR_PauseBG, EXE.COLOR_PauseBG, EXE.COLOR_PauseBG, EXE.COLOR_PauseBG, false);
        draw_text_color(80, 69, "CLICK TO UNPAUSE", EXE.COLOR_PauseText, EXE.COLOR_PauseText, EXE.COLOR_PauseText, EXE.COLOR_PauseText, 1);
    }
    
    if (DistanceTravelled < -118 && EasterEgg == 1 && NotSkinEastereggs)
    {
        if (global.CamUp)
        {
            global.CamUp = 0;
            audio_play_sound(sfxMonitor, 10, false);
        }
        
        if (!audio_is_playing(sfxJumpscare_Funny_Wega))
            audio_play_sound(sfxJumpscare_Funny_Wega, 10, false);
        
        with (instance_create_depth(0, 0, 0, oJumpscarePhantoms))
            sprite_index = sJumpscare_Bear5;
    }
    
    if (IAMGODDrawn)
    {
        IAMGODFrame += 0.2;
        draw_sprite(EXE.SPRITE_IAMGOD, IAMGODFrame, 0, 0);
    }
}

surface_reset_target();

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_3,
    Value_5 = 5
}
