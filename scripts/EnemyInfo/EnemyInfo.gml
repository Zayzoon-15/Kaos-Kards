function initEnemyinfo()
{

//Setup Functions
EnemyEffects();
Enemy();


globalvar enemyInfo, enemyDeck;

enemyInfo = {
    
    ///--- MAIN CREW ---///
    #region
    
    dog : new Enemy.Create("Dog the Duck",
        sDog, Enemy.Anims(2,2,2,2,2), Enemy.Dialogue(),
        Enemy.Difficulty(.1,.2,100,.7,.85),
        [
            CardsAction.Heal,CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Bread, CardsAction.Bread, CardsAction.Bread,
            CardsAction.Slash, CardsAction.Slash,
            
        ],
        [CardsKaos.Swoop],
        Enemy.Strat(.8,0.2,0.2,.4,.8), [CardsAction.Bread, CardsKaos.Swoop],
        [], [], 1
    ),
    
    cock : new Enemy.Create("Cock the Bug",
        sCock, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(.1,.2,95,.75,.85),
        [
            CardsAction.Heal,CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield, CardsAction.Shield,
            CardsAction.Bread, CardsAction.Bread,
            CardsAction.Poison, CardsAction.Poison,
            CardsAction.Punch, 
        ],
        [CardsKaos.Destroy],
        Enemy.Strat(.5,.6,.7,.4,.4), [CardsAction.Poison, CardsDice.Dice8],
        [], [], 1
    ),
    
    angel : new Enemy.Create("Angel the Juvenile",
        sAngel, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(.2,.4,100,.85,.9),
        [
            CardsAction.Heal,CardsAction.Burger,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.FlaminAce, CardsAction.FlaminAce, CardsAction.FlaminAce,
            CardsAction.Punch, CardsAction.Punch,
        ],
        [CardsKaos.High],
        Enemy.Strat(.8,.4,.7,.7,.9), [CardsAction.Burger, CardsAction.FlaminAce],
        [], [], 1
    ),
    
    alien : new Enemy.Create("Alan the Alien",
        sAlien, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(.35,.4,97,.9,.9),
        [
            CardsAction.Heal,CardsAction.Steak, CardsAction.Steak,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Laser, CardsAction.Laser, CardsAction.Laser,
            CardsAction.Slash, CardsAction.Slash,
        ],
        [CardsKaos.Freeze],
        Enemy.Strat(.6,.5,.8,.4,.8), [CardsAction.Steak, CardsAction.Laser],
        [], [], 1
    ),
    
    ///--- BOSS ---///
    beer : new Enemy.Create("Beer the Pickle", 
        sBeer, Enemy.Anims(), Enemy.Dialogue(10,"Bitch"),
        Enemy.Difficulty(.5,.6,115,.95,1),
        [
            CardsAction.Heal,CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Laser, CardsAction.Laser, CardsAction.Laser,
            CardsAction.Punch, CardsAction.Punch, CardsAction.Punch,
            CardsAction.Bread, CardsAction.FlaminAce,
        ],
        [CardsKaos.Swoop, CardsKaos.High],
        Enemy.Strat(.6,.5,.7,.4,.6), [CardsAction.Punch, CardsDice.Dice12, CardsKaos.High],
        [], [], 1
    ),
    
    #endregion
    
    
    ///--- RETRO CREW ---///
    #region
    
    handsy : new Enemy.Create("Handsy the Hand",
        sHandsy, Enemy.Anims(), Enemy.Dialogue(5,"Wah wah wah, wah wah wah wah >:)","Wah wah wah! >:D","Wah wah... :("),
        Enemy.Difficulty(.6,.9,100,.95,1),
        [
            CardsAction.Heal,CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Punch, CardsAction.Punch, CardsAction.Punch,
            CardsAction.Ghost, CardsAction.Ghost,
        ],
        [CardsKaos.Rps],
        Enemy.Strat(.6,.5,.7,.4,.5), [CardsKaos.Rps, CardsAction.Ghost]),
    
    ///--- BOSS ---///
    chud : new Enemy.Create("Ichiro Uzumaki the Chud",
        sChud, Enemy.Anims(2,2,2,2,4,{
            kaosHotDogStart: Enemy.AnimClip(8,13,false,"idle"),
            kaosHotDogLose : Enemy.AnimClip(21,3,true)
        }), Enemy.Dialogue(),
        Enemy.Difficulty(.85,1,125,1.2,1.1),
        [
            CardsAction.Heal,CardsAction.Steak,
            CardsAction.Shield, CardsAction.Taunt,
            CardsAction.Laser, CardsAction.Laser, CardsAction.Laser,
            CardsAction.Punch, CardsAction.Punch,
        ],
        [CardsKaos.Brawl],
        Enemy.Strat(.7,.5,.8,.3,.7), [CardsAction.Taunt, CardsKaos.Brawl],
        [], [], 1, undefined, ["ChudIntro",["ChudKaos1","ChudKaos2"],"ChudMini"], sgBattleIntroChud),
    
    #endregion
    
    
    ///--- SPOOKY CREW ---///
    #region
    
    bones : new Enemy.Create("Jones the Living Bones",
        sBones, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(1,5,135,3,2),
        [
            CardsAction.Heal,CardsAction.Heal,
            CardsAction.Shield,
            CardsAction.FlaminAce, CardsAction.FlaminAce, CardsAction.FlaminAce,
            CardsAction.JerryCan, CardsAction.JerryCan,
            CardsAction.Mirror,
        ],
        [CardsKaos.Hotdog, CardsKaos.Hotsauce],
        Enemy.Strat(.95,.6,.8,.4,1), [CardsKaos.Hotdog, CardsKaos.Hotsauce]),
    
    
    #endregion
    
    
    ///--- CAMEOS ---///
    #region
    
    teto : new Enemy.Create("Kasane Teto the UTAU",
        sTeto, Enemy.Anims(2,2,2,2,2), Enemy.Dialogue(5,["Man, FUCK Complex bro","MAN FUCK YOU","MMMMM Bread..."]),
        Enemy.Difficulty(.75,1.1,110,1.1,1),
        [
            CardsAction.Heal, CardsAction.Heal,
            CardsAction.Steak, CardsAction.Steak,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Bread, CardsAction.Bread, CardsAction.Bread,
            CardsAction.Punch, CardsAction.Punch,
        ],
        [CardsKaos.Swoop, CardsKaos.Hotdog],
        Enemy.Strat(.7,.5,.7,.4,.5), [CardsAction.Steak],
        [EnemyEffects.SendMessage], ["MAN FUCK NODEX"], 3, undefined,
        ["TetoPrepare","TetoKaos","TetoKaos"]),
    
    jsg : new Enemy.Create("Just Some Guy",
        sJsg, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(.7,.6,100,1,1),
        [
            CardsAction.Heal, CardsAction.Heal,
            CardsAction.Burger,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Bread, CardsAction.Bread, CardsAction.Bread,
            CardsAction.Punch, CardsAction.Punch,
        ],
        [CardsKaos.Swoop, CardsKaos.Rps],
        Enemy.Strat(.7,.5,.7,.4,.7), [CardsKaos.Drunk]),
    
    pug : new Enemy.Create("Loulou the Pug",
        sPug, {idle : Enemy.AnimClip(0,41,true)}, Enemy.Dialogue(),
        Enemy.Difficulty(.2,.2,200,1,.3),
        [
            CardsAction.Heal, CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield, CardsAction.Shield,
            CardsAction.Bread, CardsAction.Bread, CardsAction.Bread,
            CardsAction.FlaminAce, CardsAction.FlaminAce,
            CardsAction.JerryCan, CardsAction.Silence,
            CardsAction.Perro,
        ],
        [CardsKaos.High],
        Enemy.Strat(), [CardsAction.Heal]),
    
    fungi : new Enemy.Create("Fungi",
        sFungi, {idle : Enemy.AnimClip(0,59,true)}, Enemy.Dialogue(),
        Enemy.Difficulty(),
        [
            CardsAction.Steak, CardsAction.Heal,
            CardsAction.Shield, CardsAction.Shield, CardsAction.Shield,
            CardsAction.Silence,
            CardsAction.Taunt, CardsAction.Taunt,
            CardsAction.Poison, CardsAction.Poison, CardsAction.Poison,
        ],
        [CardsKaos.Swoop],
        Enemy.Strat(), [CardsAction.Heal]),
    
    bf : new Enemy.Create("Boyfriend From Fnf",
        sWoah, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(.6,2,100,1.5,1.2),
        [
            CardsAction.Heal, CardsAction.Heal, CardsAction.Burger,
            CardsAction.Shield, CardsAction.Shield,
            CardsAction.Taunt, CardsAction.Taunt,
            CardsAction.FlaminAce, CardsAction.FlaminAce, CardsAction.JerryCan,
            CardsAction.Punch, CardsAction.Punch,
            CardsAction.Laser,
        ],
        [CardsKaos.Rerun, CardsKaos.Brawl],
        Enemy.Strat(1.3,.7,.5,.7,.8), [CardsAction.JerryCan, CardsKaos.Rerun]),
    
    rod : new Enemy.Create("John Rod",
        sRod, Enemy.Anims(), Enemy.Dialogue(),
        Enemy.Difficulty(100,100,1000,100,100),
        [
            CardsAction.Laser
        ],
        [CardsKaos.High],
        Enemy.Strat(10,0,0,0,0), [CardsKaos.Herobrine]),
    
    
    #endregion
};



}