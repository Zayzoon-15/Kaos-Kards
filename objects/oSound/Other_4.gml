///@desc Play Correct Songs

if room == rPrepare and !global.tutorial
{
    //Set Enemy If None
    if global.currentEnemy == undefined {
        print("NO ENEMY WAS CHOSEN");
        global.currentEnemy = enemyInfo.dog;
    }
    
    //Dont Play Song
    if global.currentTourney != undefined and global.gameRound <= 1 then exit;
    
    //Play Prepare
    audioPlaySong(global.currentEnemy.customSong.prepare);
    
}

if room == rKaos
{
    audioPlaySong(global.currentEnemy.customSong.kaos);
}

if room == rTournies or room == rTourneySelector or room == rMainMenu
{
    audioPlaySong("Menu");
}

//Test Room
if array_contains([rTourneyMenu,rTesting,rTestingCard,rTestingEnemy,rTestingVoice],room)
{
    audioPlaySong("Test");
}