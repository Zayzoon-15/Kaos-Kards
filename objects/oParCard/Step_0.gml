#region --- Mouse ---

var _uiOpen = isUi ? false : global.menuOpen;

//Follow Mouse If Grabbed
if grabbed {
	
    //Set Target Position
	targetX = mouse_x - grabOffsetX;
	targetY = mouse_y - grabOffsetY;
    
    //Set Position To Be Exact To The Mouse
    if !global.debugMenu.cards.easeWithGrab {
        x = targetX;
        y = targetY;
    }
    
	
    //Set Layer
    if layer_exists(targetLayer) and layerEffectDepth {
        layer = layer_get_id(targetLayer);
        startDepth = layer_get_depth(layer);
    }
    
	//Let Go Of Card
	if !mouse_check_button(mb_left) {
		
		//Set Grabbed
		grabbed = false;
		global.holdingCard = false;
		lastHeldFrames = 10;
        
        //Set Layer
        if layerEffectDepth {
            layer = ogLayer;
            startDepth = layer_get_depth(layer);
        }
	
		//Set State
		state = CARD_STATES.PLACED;
		
		//Reset Rotation
		TweenFire(self,EaseOutBack,TWEEN_MODE_ONCE,true,0,.5,"card3dRot",card3dRot,0);
		
		//Function
		onLetgo();
	}
}

//Set Hover
if touchingMouse() and !checkTouchingCards() and !global.holdingCard and hoverable and lastHeldFrames <= 5 and !_uiOpen {
	
	//Set Hover
	if !hover {
		
		//Event
		onHover();
        
		//Sound
		if doBaseHoverJuice {
			audioPlaySfx(snCardHover);
		}
	
		//Set Hover
		hover = true;
	}
    
    //Set Pressed
    if mouse_check_button_pressed(mb_left) then pressed = true;
    
    //Increase Grab Time
    if mouse_check_button(mb_left) and pressed {
        grabTime += delta();
        
        //Do Grab
        if grabTime >= grabTargetTime {
            event_perform(ev_mouse,ev_left_press);
        }
        
    } else grabTime = 0;
    
    //Set Pressed
    if mouse_check_button_released(mb_left) and pressed {
        pressed = false;
        cardPressed();
        
        //Attempted Grab
        if grabTime < grabTargetTime then attemptedGrab();
    }
	
	//Darw Info
	if showInfo then drawCardText(info);
	
} else {
    hover = false;
    pressed = false;
    grabTime = 0;
}

//Reduce Frames
if lastHeldFrames > 0 then lastHeldFrames -= delta();

#endregion


#region --- Position ---

//Set Target Position If Following Placed Position
if followPlaced and !grabbed {
	targetX = placedX;
	targetY = placedY;
}

//Ease To Target Position
if goToTarget {
    if positionEaseMethod == EASE_METHOD.LERP {
        x = lerp_dt(x, targetX, global.debugMenu.cards.cardEaseValue);
        y = lerp_dt(y, targetY, global.debugMenu.cards.cardEaseValue);
    } else {
        xspd = spring(x, xspd, targetX, global.debugMenu.cards.cardSpringEaseValue, global.debugMenu.cards.cardSpringValue); //.5, .3
        yspd = spring(y, yspd, targetY, global.debugMenu.cards.cardSpringEaseValue, global.debugMenu.cards.cardSpringValue);
        x += xspd;
        y += yspd;
    }
}
//xspd = spring(x, xspd, targetX, .5, .3);
//yspd = spring(y, yspd, targetY, .5, .3);


#endregion


#region --- Image ---

//Hover Effect
if !grabbed {
	
    //Set Size
    if doBaseHoverJuice {
        scaleTargetX = scaleNormalX;
        scaleTargetY = scaleNormalY;
    }
    
	//Hover
	if hover and !checkTouchingCards() {
		
		if doBaseHoverJuice {
			//Set Card Offset
			cardOffsetY = lerp_dt(cardOffsetY, -10, .2);
		
			//Set Shadow Properties
			shadowOffsetY = 6;
			shadowTargetSize = 0.06;
		}
		
		//Increase Mouse Time
		mouseTime += delta();
	
	} else {
		
		if doBaseHoverJuice {
			//Set Card Offset
			cardOffsetY = lerp_dt(cardOffsetY, 0, .2);
		
			//Set Shadow Properties
			shadowOffsetY = 0;
			shadowTargetSize = 0.05;
		}
		
		//3D Flip
		if mouseTime <= 2 and mouseTime > 0 and lastHeldFrames <= 0 and doCardSpin {
			
			//Sound
			audio_stop_sound(snCardHover);
			audioPlaySfx(snCardFlip,.95,1.05, global.tutorial ? 0.4 : 1);
			
			//Tween Flip
			var _dir = sign(mouse_x - x);
            var _start = _dir == -1 ? 0 : 360;
            var _end = _dir == -1 ? 360 : 0;
			card3dTween = TweenFire(self, EaseOutBack, TWEEN_MODE_ONCE, true, 0, 1, "card3dRot", _start, _end);
		}
		mouseTime = 0; //Reset Mouse Time
		
	}
    
    //Shadow
    maxShadow = baseMaxShadow;
	
	//Depth
    if depthBasedOnId {
        depth = (startDepth - (hover ? depthHoverChange : 0)) - cardId;
    } else depth = startDepth - (hover ? depthHoverChange : 0);
    
	
} else { //Grab Effect
	
	if doBaseGrabJuice {
	
		//Shadow
		shadowOffsetY = 11;
		shadowTargetSize = 0.12;
        maxShadow = baseMaxShadow + 5;
	
		//Set Scale
		scaleTargetX = scaleNormalX + scaleGrabbedX;
		scaleTargetY = scaleNormalY + scaleGrabbedY;
	
		//3D Rotation
		var _3dRotDir = clamp((xprevious-x), -40, 40);
		card3dRot = lerp_dt(card3dRot, _3dRotDir, .2);//angelVel
	
	}
	
	//Depth
	depth = startDepth - depthChange;
}

//Ease Angel Based On Velocity
var _ang = clamp(targetAngle + (xprevious - x), -90, 90);
if easeAngle {
    if angleEaseMethod == EASE_METHOD.LERP {
        image_angle = lerp_dt(image_angle, _ang, global.debugMenu.cards.cardAngleEaseValue); //.3
    } else {
        angelVel = spring(image_angle, angelVel, _ang, global.debugMenu.cards.cardAngleSpringEaseValue, global.debugMenu.cards.cardAngleSpringValue); //.6, .5
        image_angle += angelVel;
    }
}
    
//Ease Scale
if scaleEaseMethod == EASE_METHOD.LERP {
    image_xscale = lerp_dt(image_xscale, scaleTargetX, .3);
    image_yscale = lerp_dt(image_yscale, scaleTargetY, .3);
} else {
    scaleVelX = spring(image_xscale, scaleVelX, scaleTargetX, .3, .5);
    scaleVelY = spring(image_yscale, scaleVelY, scaleTargetY, .3, .5);
    image_xscale += scaleVelX;
    image_yscale += scaleVelY;
}

//Set Shadow
var _shadowMult = grabbed ? .05 : .02;
if shadowFollowRoomCenter then shadowTargetX = clamp((x - (room_width/2))*_shadowMult, -maxShadow, maxShadow);
shadowX = lerp_dt(shadowX, shadowTargetX + shadowOffsetX, .2);
shadowY = lerp_dt(shadowY, shadowTargetY + shadowOffsetY, .2);
shadowSize = lerp_dt(shadowSize, shadowTargetSize, .2);
shadowAlpha = lerp_dt(shadowAlpha, shadowTargetAlpha, .3);

//Reduce Flash
flashAlpha = approach(flashAlpha, flashTarget, flashSpd);
//if flashAlpha > 0 {
    //flashAlpha -= delta(flashSpd);
//}

#endregion