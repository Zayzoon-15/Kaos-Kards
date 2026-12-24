#region Initialize Info

initFonts();
initDeck();
global.diceTypes = {
    
	d6 : {
	    sprite : sDice6,
	    range : {min:1,max:6},
	    color : c_white
	},
    
	d8 : {
	    sprite : sDice8,
	    range : {min:3,max:8},
	    color : #f6e0ff
	},
    
	d12 : {
	    sprite : sDice12,
	    range : {min:5,max:12},
	    color : #d2ffff
	},
    
	d20 : {
	    sprite : sDice20,
	    range : {min:8,max:20},
	    color : #b23227
	},
    
}

//initActionCards();
//initDiceTypes();
//initDiceCards();
//initKaosCards();

CardsAction();
CardsDice();
CardsKaos();

initEnemyinfo();
initTourney();
initPlayerStats();
initSettings();
initVoices();

#endregion


#region Global Vars

//Log
global.gamelog = ds_list_create();
global.lastCardsPlayed = {
    player : array_create(4,-1),
    enemy : array_create(4,-1)
}

//Time
global.gameTime = {
    hours : 0,
    mins : 0,
    secs : 0
}
global.totalGameTime = {
    hours : 0,
    mins : 0,
    secs : 0
}
global.savedGameTime = global.gameTime;

//Values
global.valueMult = 1;
global.comboMult = 1;
global.repeatTimes = 0;
global.healEffects = {
    player: [],
    enemy : []
}

//Cards
global.holdingCard = false;
global.disabledSlots = {
    player: array_create(4,false),
    enemy : array_create(4,false)
};
global.cardUses = {
    player: [],
    enemy : []
};
global.cardsSpeed = {
    player : 1,
    enemy : 1,
}
global.cardsTempBanned = {
    player : [],
    enemy : []
}

//Enemy
global.currentEnemy = enemyInfo.dog;
global.enemySpecialUses = 0;

//Removes
global.playerRemovedCards = [];
global.enemyRemovedCards = [];
global.playerAddCards = [];
global.enemyAddCards = [];

//Health
global.playerHp = 100;
global.playerTempHp = 0;
global.enemyHp = 100;
global.enemyTempHp = 0;
global.playerHpIcons = [];
global.enemyHpIcons = [];
global.playerMaxHp = 100;
global.enemyMaxHp = 100;

//Create Lists
globalvar playerEffects,enemyEffects;
playerEffects = ds_map_create();
enemyEffects = ds_map_create();

//Meter
global.playerComboMeter = 0;
global.enemyComboMeter = 0;
global.playerPerformance = 0;
global.enemyPerformance = 0;

//Actions
globalvar playerActions, enemyActions, playerKaos, enemyKaos;
playerActions = ds_list_create();
enemyActions = ds_list_create();
playerKaos = undefined;
enemyKaos = undefined;

//Time
global.gameTimer = 0;

//Game State
globalvar gameState;
enum GAMESTATES {
	PREPARE,
    GETVALUES,
    ENEMEYTURN,
    KAOS
}
gameState = GAMESTATES.PREPARE;
global.gameRound = 0;

//Managers
global.paused = false;
global.menuOpen = false;
global.timeSources = [];
global.firstGame = true;
global.tutorial = false;

//Modes
global.mobile = os_type == os_android or os_type == os_ios or os_type == os_gxgames;
global.gamepad = false;
global.gamepadsConnected = [];
global.gamepadMain = undefined;

#endregion


//Randomise
randomise();

//Load Groups
audio_group_load(agMusic);
audio_group_load(agSfx);
audio_group_load(agVoice);

//Load Save
SaveFile(); //Setup Save File System
SaveFile.GameLoad();
SaveFile.SettingsLoad();

//Set Window
setWindowToRes();

//Set Game Version
gameVersion = "NO GAME VERSION FOUND";
if file_exists(working_directory + "GameVersion.kaos") {
    
    //Text Tags
    var _ver = "Dev";
    var _date = $"{date_get_year(GM_build_date)}.{date_get_month(GM_build_date)}.{date_get_day(GM_build_date)}";

    //If In IDE Change Game Version
    if GM_build_type == "run" {
        
        //Get File
        var _file = file_text_open_write(working_directory + "GameVersion.kaos");
        var _text = $"Version {_date}.{_ver}";
        
        //Write New Version Down
        file_text_write_string(_file,_text);
        gameVersion = _text;
        
    } else {
        
        //Get File
        var _file = file_text_open_read(working_directory + "GameVersion.kaos");
        
        //Read Gameversion
        gameVersion = file_text_read_string(_file);
        
        //Close File
        file_text_close(_file);
    }
}

//Delta
delta_init();