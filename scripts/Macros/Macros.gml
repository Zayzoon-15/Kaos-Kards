//Game
#macro VALUE_MULT .8
#macro COMBO_MULT 1 
#macro CARD_SHOW_SPD 70
#macro CARD_ATTACK_SPD 40
#macro EMPTY_COMBO  "empty"

//Ui
#macro UIBOX_RAD 10//4
#macro UIBOX_ALPHA .7//.6 

//Drawing
#macro SHADOW_ALPHA .7
#macro CARD_THICKNESS 8
#macro SHADOW_ALPHA_BREAK_ROOM .4  
enum EASE_METHOD {
    LERP,
    SPRING
}
enum CARD_COLORS {
    ACT = #A09BB7,
    DICE = #9BADB7,
    KAOS = #AEB79B
}

//Screen
#macro ROOM_CENTER new Vector2(room_width/2,room_height/2)
#macro SCREEN_WIDTH camera_get_view_width(view_camera[0])
#macro SCREEN_HEIGHT camera_get_view_height(view_camera[0])
#macro CAMERA_POS new Vector2(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]))
#macro SCREEN_EDGE {left: camera_get_view_x(view_camera[0]), right: camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])} 

//Audio
#macro SONG_FADE_TIME 80 

//Events
enum ACTION_EVENTS
{
    MATCH_START,
    EVERY_ROUND,
    STEP
}
