global.menuOpen = false;

//Give Cards To Player
with oCardReward {
    if rewardSelected {
        array_push(global.playerFullDeck, info);
    }
    
}

//Destroy Items
instance_destroy(oRewardButton);
instance_destroy(oCardReward);
for (var i = 0; i < array_length(extra); i++) {
	instance_destroy(extra[i]);
}