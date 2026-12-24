canHover = false;
if instance_exists(oCardReward){
    with oCardReward {
        if rewardSelected then other.canHover = true;
    }
}