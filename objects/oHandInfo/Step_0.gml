//Get Info
text = $"Hand:{oDeck.currentCard}/{global.handsize}\nCards in play:{oDeck.cardsInPlay}/{global.handsize}";

//Depth
depth = -1;

if instance_exists(oBattleIntro) or instance_exists(oMiniBossAlert) {
    alpha = lerp_dt(alpha, 0, .3);
} else alpha = lerp_dt(alpha, 1, .3);