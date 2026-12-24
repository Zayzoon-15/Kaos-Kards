broadcastSequence("tutBreadStars", function() { 
    effectStar(640, 256, 8, false,0,0,sprite_get_width(sTutBreadYeah),sprite_get_height(sTutBreadYeah)); 
});

broadcastSequence("tutBreadLil", function() { 
    instance_create_depth(x, y, depth - 10, oTutLilBread);
});


broadcastSequence("tutOver", function() { 
    global.tutorial = false;
    global.firstGame = false;
    oCardPrepare.canUse = true;
    oCardPrepare.grabbable = true;
    
    instance_create_depth(0,0,-1,oBattleIntro);
    
    instance_destroy();
    layer_sequence_destroy(seq);
});

