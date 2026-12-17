function animManager(_info = enemyInfo.dog) constructor {

    //Get Info
    parent = other.id;
    
    //Vars
    animInfo = _info.animInfo;
    frame = 0;
    currentAnim = 0;
    animationEnd = false;
    shake = 0;
    ignoreTime = 0;
    resetAnim = "";
    
    
    //Functions
    static update = function()
    {
        if is_struct(currentAnim)
        {
            //Update Frame
            frame += delta(sprite_get_speed(parent.sprite_index) / 60);
            
            if frame >= currentAnim.length 
            {
                if currentAnim.loop 
                {
                    frame -= currentAnim.length;
                    frame = max(frame,0);
                } else {
                	//frame = currentAnim.length - 1;
                    
                    if !animationEnd
                    {
                        var _array = struct_get_names(animInfo);
                        for (var i = 0; i < array_length(_array); i++) {
                        	var _struct = struct_get(animInfo,_array[i]);
                            
                            //Play Animation
                            if _struct == currentAnim and !_struct.loop 
                            {
                                play(_struct.resetAnim);
                            }
                        }
                    }
                }
                
                animationEnd = true;
                
            }
            
            //Apply Frame
            parent.image_index = currentAnim.start + frame;
        }
        
        if ignoreTime > 0
        {
            ignoreTime -= delta();
        } else if resetAnim != "" and ignoreTime <= 0 and currentAnim.loop
        {
            play(resetAnim);
            resetAnim = "";
        }
    }
    
    static play = function(_anim = "idle",_resetAnim = "",_ignoreTime = 0,_overrideAnim = false)
    {
        //Animation Does Not Exist
        if !variable_struct_exists(animInfo,_anim)
        {
            print($"'{_anim}' Does Not Exist");
            exit;
        }
        
        //Get Clip
        var _clip = variable_struct_get(animInfo, _anim);
        var _curName = is_struct(currentAnim) ? currentAnim.name : "";
        
        //Switch Animation
        if _clip != undefined and ( (_curName != _anim and ignoreTime <= 0) or _overrideAnim )
        {
            print(_anim, ignoreTime, _ignoreTime, _overrideAnim);
            currentAnim = structMerge({name : _anim}, _clip);
            frame = 0;
            animationEnd = false;
            ignoreTime = _ignoreTime;
            resetAnim = _resetAnim;
        }
    }
}