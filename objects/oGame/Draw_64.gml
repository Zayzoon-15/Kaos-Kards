
//Draw Game Version
if global.showGameVer
{
    textSetup(fnMain,fa_left,fa_bottom);
    draw_text_transformed(9,SCREEN_HEIGHT-7,gameVersion,1,1,0);
    
    drawReset();
}

if global.showDebugStats {
    //Get Memory
    var _mem = debug_event("DumpMemory", true);
    var _used_mb = _mem.totalUsed / (1024 * 1024);
    var _peak_mb = _mem.peakUsage / (1024 * 1024);
    var _gc = gc_get_stats();
    
    //Set Text
    textSetup(fnMain,fa_left,fa_top);
    var _text = "";
    _text += $"FPS: {fps}/{game_get_speed(gamespeed_fps)}\n";
    _text += $"Real FPS: {round(fps_real)}\n";
    _text += $"Memory: {string_format(_used_mb, 1, 2)}MB | Peak: {string_format(_peak_mb, 1, 2)} MB\n";
    _text += $"Instances: {instance_count}\n";
    _text += $"GC Objects Touched: {_gc.objects_touched}";
    
    //Draw Text
    draw_text_transformed(9,7,_text,1,1,0);
    drawReset();
}