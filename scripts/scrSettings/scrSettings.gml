function initSettings()
{
    //DEBUG
    global.showGameVer = true;
    global.showDebugStats = false;
    
    //Window
	global.window = "Window";
	global.resolutions = [new Vector2(640,360),new Vector2(960,540),new Vector2(1280,720),new Vector2(1920,1080)]
	global.currentRes = 2;
	
	//Video
	global.partSelection = 0;
	global.partAmount = 1;
    global.vSync = true;
    global.animatedUi = true;
    
    //Subtitles
    global.subtitlesStyle = {
        boxAlpha : UIBOX_ALPHA,
        outlineThickness : 3,
        textScale : 1
    };
	
	//Audio
	global.masterVol = 50;
	global.musicVol = 50;
	global.sfxVol = 50;
	global.voiceVol = 50;
	global.unfocusMute = false;
    global.voiceover = 100;
    global.subtitles = true;
    global.voicePlaying = false;
    global.enemyDialogue = true;
	
	#region --- Input ---
    
    //Game
    global.keyPlace = ord("X");
	global.keyDiscard = ord("Z");
	global.keyFullscreen = vk_f11;
	global.keyPause = vk_escape;
	global.keyDebug = 220;
    
    //Input
    global.keyFav = mb_right;
    global.keyMoveLeft = vk_left;
    global.keyMoveRight = vk_right;
    global.keyMoveUp = vk_up;
    global.keyMoveDown = vk_down;
    
    //Brawler
    global.keyJump = vk_up;
    global.keyAttack = ord("Z");
    global.keyBlock = ord("X");
    
    //Mobile
    global.mobilePress = true;
    
    //Gamepad
    global.gamepadCursorSpeed = 1;
    
    #endregion
    
    //Game
    global.stickItemsToScreen = true;
    global.stickUiToScreen = true;
    global.showPercentage = true;
    global.gameSpeed = 1;
    global.explosionsAfter = true;
    global.tipBox = true;
	global.tipBoxSize = 1;
    global.cardFlip = true;
    
    //John
    global.johnRodChance = 1000;
    
    //Settings Menus
    global.settingsBtnId = 0;
    SettingsButtons();
    SettingsMenus();
}

function setWindowToRes()
{
	//Set Size
	var _res = global.resolutions[global.currentRes];
	window_set_size(_res.x,_res.y);
    window_set_fullscreen(false);
	window_center();
	
	//Apply Window
	switch global.window
	{
		case "Window": window_set_showborder(true); break;
		case "Fullscreen": window_set_fullscreen(true); break;
		case "Borderless": window_set_showborder(false); break;
	}
	
	//Apply V-sync
	display_reset(0,global.vSync);
}

function keyToString(_key)
{	
	//Get Key Type
	switch _key
	{
		default : return chr(_key);		
		case vk_escape: return "Escape";		
		case vk_f1: return "F1";		
		case vk_f2: return "F2";		
		case vk_f3: return "F3";		
		case vk_f4: return "F4";		
		case vk_f5: return "F5";		
		case vk_f6: return "F6";		
		case vk_f7: return "F7";		
		case vk_f8: return "F8";		
		case vk_f9: return "F9";		
		case vk_f10: return "F10";		
		case vk_f11: return "F11";		
		case vk_f12: return "F12";		
        case vk_up: return "Up Arrow";
		case vk_down: return "Down Arrow";
		case vk_left: return "Left Arrow";
		case vk_right: return "Right Arrow"; 
        case vk_space: return "Space";	
        case vk_control: return "Control";	
        case vk_alt: return "Alt";	
        case vk_backspace: return "Backspace";	
        case vk_enter: return "Enter";	
        case vk_shift: return "Shift";	
		case 220: return "Backslash";
		case 1: return "Left Mouse";
		case 2: return "Right Mouse";
		case 3: return "Middle Mouse";
		case 4: return "Bottom Side Mouse";
		case 5: return "Top Side Mouse";
	}
	
}


#region Buttons Stuff

///@desc Gets the info for the resolution button in the settings
function settingsGetWindowRes()
{
	var _array = [];
	
	for (var i = 0; i < array_length(global.resolutions); ++i) {
		
		//Set Action
		var _action = setWindowToRes;
		
		//Set Info
		var _info = {
			text : $"{global.resolutions[i].x}x{global.resolutions[i].y}",
			action : _action
		};
		
		//Add To Array
		array_push(_array,_info);
	}

	return _array;
	
}

#endregion