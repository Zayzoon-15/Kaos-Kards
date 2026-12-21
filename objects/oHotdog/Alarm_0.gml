startTimer ++;

//Alert
switch (startTimer) {
	case 1:
        createAlertMessage("Ready");
    break;
	case 2:
        createAlertMessage("Set");
    break;
	case 3:
        createAlertMessage("GO!!!");
    break;
}

if startTimer < 3 {
    
    alarm[0] = 50;
    exit;
}

gameStarted = true;
oHotdogGuy.alarm[0] = random_range(5,30);

//Timer
alarm[1] = 60;