///@desc Combine With Dice ONLY FOR DICE CARD

//Change Dice
with oDice
{
    if diceId == other.targetDiceId
    {
        diceJuice();
        diceNum += other.currentValue;
    }
}

//Set Slot
slot.used = true;
slot.card = noone;

//Destroy
instance_destroy();