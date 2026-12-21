///@desc Manages the games save system
// Use SaveFile.GameSave() to save the game save
// Use SaveFile.GameLoad() to load the game save
function SaveFile()
{
    #region Custom Functions | DON'T TOUCH |
    
    ///@desc Saves the given data
    ///@param {string} _data The save data
    ///@param {string} _filename The target file name
    ///@param {bool} _protect If the save file should be encrypted
    static _saveFile = function(_data, _filename,_protect = false)
    {
        //Get Info
        var _string = json_stringify(_data);
    
        //Encode Save
        if _protect
        {
            //Create Encoded Buffer
            var _encodeBuffer = buffer_create(string_byte_length(_string)+1, buffer_fixed, 1);
            buffer_write(_encodeBuffer, buffer_string, _string);
            
            //Encode The Buffer
            _string = buffer_base64_encode(_encodeBuffer, 0, buffer_get_size(_encodeBuffer));
            buffer_delete(_encodeBuffer);
        }
    
        //Save Buffer
        var _buffer = buffer_create(string_byte_length(_string)+1, buffer_fixed, 1);
        buffer_write(_buffer, buffer_string, _string);
        buffer_save(_buffer, _filename);
        buffer_delete(_buffer);
        
    }
    
    ///@desc Loads the given save file
    ///@param {string} _filename The target file name
    ///@param {bool} _protected If the save file is encrypted
    ///@returns {struct} The save data
    static _loadFile = function(_filename,_protected = false)
    {
        if file_exists(_filename)
        {
            //Get Info
            var _buffer = buffer_load(_filename);
            var _string = buffer_read(_buffer, buffer_string);
            buffer_delete(_buffer);
            
            //Decode Buffer
            if _protected
            {
                var _decodeBuffer = buffer_base64_decode(_string);
                _string = buffer_read(_decodeBuffer, buffer_string);
                buffer_delete(_decodeBuffer);
            }
            
            //Return Save
            return json_parse(_string);
            
        } else return {};
    }
    
    #endregion
    
    
    
    #region Game
    
    static GameSave = function()
    {
        //Make Save Data
        var _saveData = {};
        
        //Save Deck Info
        var _saveDeck = function(_targetDeck)
        {
            var _deck = [];
            for (var i = 0; i < array_length(_targetDeck); i++) {
                
                //Get Card
            	var _card = _targetDeck[i];
                
                //Get Correct Struct And Keys
                var _keys = [];
                var _struct = {};
                switch (_card.type) {
                	case CARDTYPES.ACTION: 
                        _struct = static_get(CardsAction);
                        _keys = struct_get_names(_struct);
                    break;
                	case CARDTYPES.KAOS: 
                        _struct = static_get(CardsKaos);
                        _keys = struct_get_names(_struct);
                    break;
                	case CARDTYPES.DICE: 
                        _struct = static_get(CardsDice);
                        _keys = struct_get_names(_struct);
                    break;
                }
                
                //Set Info
                var _targetKey = noone;
                for (var k = 0; k < array_length(_keys); k++) {
                	var _id = struct_get_variable(_struct,_keys[k]);
                    
                    if _id.name == _card.name
                    {
                        _targetKey = _keys[k];
                    }
                }
                
                //Put Card In Deck
                var _info = {
                    key : _targetKey,
                    type : _card.type
                }
                array_push(_deck,_info);
            }
            
            return _deck;
        }
        
        //Save Struct Info
        var _saveStruct = function(_targetStruct,_struct)
        {
            var _result = [];
            for (var i = 0; i < array_length(_targetStruct); i++) {
                
                //Get Info
            	var _target = _targetStruct[i];
                var _keys = struct_get_names(_struct);
                
                //Set Info
                var _targetKey = noone;
                for (var k = 0; k < array_length(_keys); k++) {
                	var _id = struct_get_variable(_struct,_keys[k]);
                    
                    //Set Name Stuff
                    if struct_exists(_struct,"name")
                    {
                        if _id.name == _target.name
                        {
                            _targetKey = _keys[k];
                        }
                    } else { //No Name To Set To
                        if _id == _target
                        {
                            _targetKey = _keys[k];
                        }
                    }
                }
                
                //Push key
                array_push(_result,_targetKey);
            }
            
            return _result;
        }
        
        
        ///Save Info
        
        //Deck
        struct_set(_saveData,"PlayerDeck",_saveDeck(playerDeck));
        struct_set(_saveData,"PlayerFavs",_saveDeck(global.favCards));
        struct_set(_saveData,"PlayerFullDeck",_saveDeck(global.playerFullDeck));
        struct_set(_saveData,"PlayerSeenCards",_saveDeck(global.playerSeenCards));
        
        //Tournaments
        struct_set(_saveData,"TourneysBeaten",_saveStruct(global.tourneysBeaten,tourneyInfo));
        
        //Items
        struct_set(_saveData,"BreakItems",global.BRItems);
        
        
        //Save To File
        _saveFile(_saveData,"GameSave.kaos",true);
    }
    
    static GameLoad = function()
    {
        //Get Save Data
        var _saveData = _loadFile("GameSave.kaos",true);
        
        
        //Load Deck Info
        var _loadDeck = function(_targetDeck)
        {
            var _deck = [];
            for (var i = 0; i < array_length(_targetDeck); i++) {
                
                //Get Card
            	var _card = _targetDeck[i];
                
                //Get Correct Struct
                var _struct = {};
                switch (_card.type) {
                	case CARDTYPES.ACTION: _struct = static_get(CardsAction); break;
                	case CARDTYPES.KAOS: _struct = static_get(CardsKaos);; break;
                	case CARDTYPES.DICE: _struct = static_get(CardsDice); break;
                }
                
                //Put Card In Deck
                var _info = struct_get(_struct,_card.key);
                array_push(_deck,_info);
            }
            
            return _deck;
        }
        
        //Load Struct Info
        var _loadStruct = function(_targetStruct,_struct)
        {
            var _result = [];
            for (var i = 0; i < array_length(_targetStruct); i++) {
                
                //Get Target
            	var _target = _targetStruct[i];
                
                //Put Card In Deck
                var _info = struct_get(_struct,_target);
                array_push(_result,_info);
            }
            
            return _result;
        }
        
        
        
        ///Load Info
        
        //Deck
        if is_struct(_saveData) and struct_exists(_saveData,"PlayerDeck")
        {
            playerDeck = struct_get_variable(_saveData,"PlayerDeck",playerDeck);
            playerDeck = _loadDeck(playerDeck);
        }
        if is_struct(_saveData) and struct_exists(_saveData,"PlayerFavs")
        {
            global.favCards = struct_get_variable(_saveData,"PlayerFavs",global.favCards);
            global.favCards = _loadDeck(global.favCards);
        }
        if is_struct(_saveData) and struct_exists(_saveData,"PlayerFullDeck")
        {
            global.playerFullDeck = struct_get_variable(_saveData,"PlayerFullDeck",global.playerFullDeck);
            global.playerFullDeck = _loadDeck(global.playerFullDeck);
        }
        if is_struct(_saveData) and struct_exists(_saveData,"PlayerSeenCards")
        {
            global.playerSeenCards = struct_get_variable(_saveData,"PlayerSeenCards",global.playerSeenCards);
            global.playerSeenCards = _loadDeck(global.playerSeenCards);
        }
        if is_struct(_saveData) and struct_exists(_saveData,"TourneysBeaten")
        {
            global.tourneysBeaten = struct_get_variable(_saveData,"TourneysBeaten",[]);
            global.tourneysBeaten = _loadStruct(global.tourneysBeaten,tourneyInfo);
        }
        
        //Items
        global.BRItems = struct_get_variable(_saveData,"BreakItems",[oBRBeanbag]);
        
        //Set Deck Amount
        global.deckCardAmount = array_length(playerDeck);
        
    }
    
    #endregion
    
    
    
    #region Setings
    
    static SettingsSave = function()
    {
        //Make Save Data
        var _saveData = {};
        
        
        ///Save Info
        
        //DEBUG
        struct_set(_saveData,"GameVer",global.showGameVer);
        struct_set(_saveData,"DebugStats",global.showDebugStats);
        
        //Audio
        struct_set(_saveData,"MasterVol",global.masterVol);
        struct_set(_saveData,"SfxVol",global.sfxVol);
        struct_set(_saveData,"MusicVol",global.musicVol);
        struct_set(_saveData,"VoiceVol",global.voiceVol);
        struct_set(_saveData,"Mute",global.unfocusMute);
        struct_set(_saveData,"Voiceover",global.voiceover);
        struct_set(_saveData,"Subtitles",global.subtitles);
        
        //Video
        struct_set(_saveData,"Resolution",global.currentRes);
        struct_set(_saveData,"Window",global.window);
        struct_set(_saveData,"Vsync",global.vSync);
        struct_set(_saveData,"Particle",global.partSelection);
        struct_set(_saveData,"SubtitleStyle",global.subtitlesStyle);
        struct_set(_saveData,"AnimatedUi",global.animatedUi);
        
        //Input
        struct_set(_saveData,"KeyPlace",global.keyPlace);
        struct_set(_saveData,"KeyDiscard",global.keyDiscard);
        struct_set(_saveData,"KeyFullscreen",global.keyFullscreen);
        struct_set(_saveData,"KeyPause",global.keyPause);
        struct_set(_saveData,"KeyDebug",global.keyDebug);
        struct_set(_saveData,"KeyFavorite",global.keyFav);
        struct_set(_saveData,"KeyMoveLeft",global.keyMoveLeft);
        struct_set(_saveData,"KeyMoveRight",global.keyMoveRight);
        struct_set(_saveData,"KeyMoveUp",global.keyMoveUp);
        struct_set(_saveData,"KeyMoveDown",global.keyMoveDown);
        struct_set(_saveData,"keyJump",global.keyJump);
        struct_set(_saveData,"keyAttack",global.keyAttack);
        struct_set(_saveData,"keyBlock",global.keyBlock);
        struct_set(_saveData,"MobilePress",global.mobilePress);
        struct_set(_saveData,"Gamepad",global.gamepad);
        struct_set(_saveData,"GamepadCursorSpeed",global.gamepadCursorSpeed);
        
        //Game
        struct_set(_saveData,"ShowPercentage",global.showPercentage);
        struct_set(_saveData,"GameSpeed",global.gameSpeed);
        struct_set(_saveData,"ExplosionsAfter",global.explosionsAfter);
        struct_set(_saveData,"EnemyDialogue",global.enemyDialogue);
        struct_set(_saveData,"ItemsStick",global.stickItemsToScreen);
        struct_set(_saveData,"UiStick",global.stickUiToScreen);
        struct_set(_saveData,"TipBoxSize",global.tipBoxSize);
        struct_set(_saveData,"TipBox",global.tipBox);
        struct_set(_saveData,"CardFlip",global.cardFlip);
        
        
        //John Rod
        struct_set(_saveData,"JohnRod",global.johnRodChance);
        
        //Save To File
        _saveFile(_saveData,"SettingsSave.kaos");
    }
    
    static SettingsLoad = function()
    {
        //Get Save Data
        var _saveData = _loadFile("SettingsSave.kaos");
        
        
        ///Load Info
        
        //DEBUG
        global.showGameVer = struct_get_variable(_saveData,"GameVer",true);
        global.showDebugStats = struct_get_variable(_saveData,"DebugStats",false);
        
        //Audio
        global.masterVol = struct_get_variable(_saveData,"MasterVol",50);
        global.sfxVol = struct_get_variable(_saveData,"SfxVol",50);
        global.musicVol = struct_get_variable(_saveData,"MusicVol",50);
        global.voiceVol = struct_get_variable(_saveData,"VoiceVol",50);
        global.unfocusMute = struct_get_variable(_saveData,"Mute",true);
        global.voiceover = struct_get_variable(_saveData,"Voiceover",100);
        global.subtitles = struct_get_variable(_saveData,"Subtitles",true);
        
        //Video
        global.currentRes = struct_get_variable(_saveData,"Resolution",2);
        global.window = struct_get_variable(_saveData,"Window","Window");
        global.vSync = struct_get_variable(_saveData,"Vsync",true);
        global.partSelection = struct_get_variable(_saveData,"Particle",0);
        global.subtitlesStyle = struct_get_variable(_saveData,"SubtitleStyle",global.subtitlesStyle);
        global.animatedUi = struct_get_variable(_saveData,"AnimatedUi",global.animatedUi);
        
        //Input
        global.keyPlace = struct_get_variable(_saveData,"KeyPlace",ord("X"));
        global.keyDiscard = struct_get_variable(_saveData,"KeyDiscard",ord("Z"));
        global.keyFullscreen = struct_get_variable(_saveData,"KeyFullscreen",vk_f11);
        global.keyPause = struct_get_variable(_saveData,"KeyPause",vk_escape);
        global.keyDebug = struct_get_variable(_saveData,"KeyDebug",220);
        global.keyFav = struct_get_variable(_saveData,"KeyFavorite",mb_right);
        global.keyMoveLeft = struct_get_variable(_saveData,"KeyMoveLeft",vk_left);
        global.keyMoveRight = struct_get_variable(_saveData,"KeyMoveRight",vk_right);
        global.keyMoveUp = struct_get_variable(_saveData,"KeyMoveUp",ord("W"));
        global.keyMoveDown = struct_get_variable(_saveData,"KeyMoveDown",ord("S"));
        global.keyJump = struct_get_variable(_saveData,"keyJump",vk_up);
        global.keyAttack = struct_get_variable(_saveData,"keyAttack",ord("Z"));
        global.keyBlock = struct_get_variable(_saveData,"keyBlock",ord("X"));
        global.mobilePress = struct_get_variable(_saveData,"MobilePress",true);
        global.gamepad = struct_get_variable(_saveData,"Gamepad",true);
        global.gamepadCursorSpeed = struct_get_variable(_saveData,"GamepadCursorSpeed",1);
        
        //Game
        global.showPercentage = struct_get_variable(_saveData,"ShowPercentage",true);
        global.gameSpeed = struct_get_variable(_saveData,"GameSpeed",1);
        global.explosionsAfter = struct_get_variable(_saveData,"ExplosionsAfter",true);
        global.enemyDialogue = struct_get_variable(_saveData,"EnemyDialogue",true);
        global.stickItemsToScreen = struct_get_variable(_saveData,"ItemsStick",true);
        global.stickUiToScreen = struct_get_variable(_saveData,"UiStick",true);
        global.tipBoxSize = struct_get_variable(_saveData,"TipBoxSize",true);
        global.tipBox = struct_get_variable(_saveData,"TipBox",true);
        global.cardFlip = struct_get_variable(_saveData,"CardFlip",true);
        
        //John Rod
        global.johnRodChance = struct_get_variable(_saveData,"JohnRod",0);
        
    }
    
    #endregion
    
    
}
