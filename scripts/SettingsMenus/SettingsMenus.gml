/// @desc The settings menus
function SettingsMenus()
{
    
    static Audio = function()
    {
        //Create Buttons
        SettingsButtons.Separator("Volume");
            SettingsButtons.Slider("Master","masterVol");
            SettingsButtons.Slider("Music","musicVol");
            SettingsButtons.Slider("SFX","sfxVol");
            SettingsButtons.Slider("Announcer","voiceVol",undefined,2,0,100,true,undefined,"%",function()
            {
                return global.voiceover <= 0;
            },"Announcer Voice Disabled");
            
        
        SettingsButtons.Separator("Control");
            SettingsButtons.Check("Unfocus Mute","unfocusMute",global.unfocusMute);
            SettingsButtons.Slider("Announcer Frequency","voiceover",undefined,1.5);
            SettingsButtons.Check("Enemy Dialogue Sounds");
    }
    
    
    static Video = function()
    {
        //Create Buttons
        if !global.mobile
        {
            SettingsButtons.Separator("Window");
                SettingsButtons.Options("Resolution",settingsGetWindowRes(),"currentRes",false,function(){
                    return window_get_fullscreen();
                }, "Window Is Fullscreened");
                SettingsButtons.Check("Fullscreen",function()
                {
                    window_set_fullscreen(argument0);
                    
                    //Set Correct Window
                    if window_get_showborder()
					{
						global.window = "Window";
					} else global.window = "Borderless";
                    global.window = argument0 ? "Fullscreen" : global.window;
                },function(){return window_get_fullscreen();});
                SettingsButtons.Check("Borderless",function()
                {
                    window_set_showborder(!argument0);
					if window_get_showborder()
					{
						global.window = "Window";
					} else global.window = "Borderless";
                    
                    window_center();
					
                },function(){return !window_get_showborder();});
        }
        
        SettingsButtons.Separator("Graphics");
            SettingsButtons.Options("Particle Amount",[
                {text : "Full",action:function(){global.partAmount = 1;}}, 
                {text : "Meduim",action:function(){global.partAmount = .5;}}, 
                {text : "Low",action:function(){global.partAmount = .2;}}, 
                {text : "None",action:function(){global.partAmount = 0;}}, 
            ],"partSelection",true);
			SettingsButtons.Check("V-Sync",function(){
				global.vSync = argument0;
				display_reset(0,global.vSync);
			},global.vSync);
			SettingsButtons.Check("Animated UI Elements","animatedUi",global.animatedUi);
        
        SettingsButtons.Separator("Subtitles");
            SettingsButtons.Check("Subtitles","subtitles",global.subtitles,function(){return global.voiceover <= 0},"Voiceover Disabled");
            SettingsButtons.Slider("Text Scale",global.subtitlesStyle.textScale,function(){global.subtitlesStyle.textScale = argument0;},2,.5,2,false,undefined,"X",function(){
                return !global.subtitles or global.voiceover <= 0;
            },"Subtitles Disabled");
            SettingsButtons.Slider("Box Alpha",global.subtitlesStyle.boxAlpha*100,function(){global.subtitlesStyle.boxAlpha = argument0/100;},2,0,100,true,undefined,"%",function(){
                return !global.subtitles or global.voiceover <= 0;
            },"Subtitles Disabled");
            SettingsButtons.Slider("Outline Thickness",global.subtitlesStyle.outlineThickness,function(){global.subtitlesStyle.outlineThickness = argument0;},1.6,0,5,true,ceil,"X",function(){
                return !global.subtitles or global.voiceover <= 0;
            },"Subtitles Disabled");
            SettingsButtons.Button("Reset Subtitles",function(){
                global.subtitlesStyle = {
                    boxAlpha : UIBOX_ALPHA,
                    outlineThickness : 3,
                    textScale : 1
                };
                
                //Reset Menu
                instance_destroy(oParSettingsBtn);
                oSettingsSubMenu.scroll = 0;
                global.settingsBtnId = 0;
                SettingsMenus.Video();
            },function(){return !global.subtitles or global.voiceover <= 0;},"Subtitles Disabled");
        
    }
    
    
    static Game = function()
    {
        SettingsButtons.Separator("User Interface");
            SettingsButtons.Check("Tip Boxes","tipBox",global.tipBox);
            SettingsButtons.Slider("Tip Box Size","tipBoxSize",undefined,2,1,3,false,roundHalf,"X",function(){return !global.tipBox},"Tip Boxes Disabled");
            SettingsButtons.Check("Show Percentage","showPercentage",global.showPercentage);    
            SettingsButtons.Check("Ui Stick To Sides Of Screen","stickUiToScreen",global.stickUiToScreen);
            SettingsButtons.Check("Show Game Version","showGameVer",global.showGameVer);
            SettingsButtons.Check("Show Performance Stats","showDebugStats",global.showDebugStats);

        SettingsButtons.Separator("Gameplay");
            SettingsButtons.Check("Items Stick To Sides Of Screen","stickItemsToScreen",global.stickItemsToScreen);
            SettingsButtons.Check("Explosions After Match","explosionsAfter",global.explosionsAfter);
            SettingsButtons.Check("Enemy Dialogue","enemyDialogue",global.enemyDialogue);
            //SettingsButtons.Slider("Game Speed","gameSpeed",undefined,2,1,4,false,undefined,"X");
		
        SettingsButtons.Separator("Preferences");
            SettingsButtons.Check("3D Card Flip","cardFlip",global.cardFlip);
            SettingsButtons.Slider("John Rod Chance","johnRodChance",undefined,2,0,100,false,floor,"%");
            SettingsButtons.Button("What Do I Put Here...",function()
            {
                instance_create_depth(ROOM_CENTER.x,ROOM_CENTER.y,-300,oJumpScare);
            });
        
        SettingsButtons.Separator("Game Save");
            SettingsButtons.Button("Delete Save File",function(){
                instance_destroy(oGame);
                file_delete("GameSave.kaos");
                game_restart();
            });
            SettingsButtons.Button("Unlock All Cards",function()
            {
                global.playerFullDeck = [];
                var _allCards = array_concat(variable_struct_get_names(static_get(CardsAction)),variable_struct_get_names(static_get(CardsDice)),variable_struct_get_names(static_get(CardsKaos)));
                for (var i = 0; i < array_length(_allCards); i++) {
                    
                    //Get Card
                    var _info = undefined;
                    if struct_exists(static_get(CardsAction),_allCards[i]) then _info = struct_get_variable(static_get(CardsAction),_allCards[i]);
                    if struct_exists(static_get(CardsDice),_allCards[i]) then _info = struct_get_variable(static_get(CardsDice),_allCards[i]);
                    if struct_exists(static_get(CardsKaos),_allCards[i]) then _info = struct_get_variable(static_get(CardsKaos),_allCards[i]);
                    
                    array_push(global.playerFullDeck,_info);
                }
                
            });
    }
    
    
    static Input = function()
    {
        //Create Buttons
        if !global.mobile
        {
            //SettingsButtons.Separator("Type");
                //SettingsButtons.Options("Input Type",[
                    //{text : "Keyboard",action:function(){
                        //
                        ////Reset Menu
                        //instance_destroy(oParSettingsBtn);
                        //oSettingsSubMenu.scroll = 0;
                        //global.settingsBtnId = 0;
                        //SettingsMenus.Input();
                        //
                    //}}, 
                    //{text : "Gamepad",action:function(){
                        ////Reset Menu
                        //instance_destroy(oParSettingsBtn);
                        //oSettingsSubMenu.scroll = 0;
                        //global.settingsBtnId = 0;
                        //SettingsMenus.Input();
                    //}}, 
            //]);
            
            SettingsButtons.Separator("Game");
                SettingsButtons.Input("Place","keyPlace");
                SettingsButtons.Input("Discard","keyDiscard");
                SettingsButtons.Input("Debug Mode","keyDebug");
            
            SettingsButtons.Separator("Input");
                SettingsButtons.Input("Fullscreen","keyFullscreen");
                SettingsButtons.Input("Pause","keyPause");
                SettingsButtons.Input("Deck Builder Favorite","keyFav");
                SettingsButtons.Input("Move Left","keyMoveLeft");
                SettingsButtons.Input("Move Right","keyMoveRight");
                SettingsButtons.Input("Move Up","keyMoveUp");
                SettingsButtons.Input("Move Down","keyMoveDown");

            
            SettingsButtons.Separator("Kaos Games");
                SettingsButtons.Input("Brawler Jump","keyJump");
                SettingsButtons.Input("Brawler Attack","keyAttack");
                SettingsButtons.Input("Brawler Block","keyBlock");
            
            //Removed For Now
            SettingsButtons.Separator("Gamepad");
                SettingsButtons.Check("Gamepad","gamepad");
                SettingsButtons.Slider("Cursor Speed", "gamepadCursorSpeed", undefined, 2, .1, 5, false);
                //SettingsButtons.Button("Accept");
                //SettingsButtons.Button("Discard");
        } else { //Mobile Input
            SettingsButtons.Check("Double Tap For Buttons","mobilePress",global.mobilePress);
            SettingsButtons.Slider("Haptic Feedback",undefined,undefined,1.8,0,10,true,ceil,"X");
        }
        
    }
    
}