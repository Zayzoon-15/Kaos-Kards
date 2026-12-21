///@desc Do Action

//debugAlert("Card Action Fired", $"Test Card: {info.name}");
info.use(self.id, targetEnemy);
if targetEnemy {
    array_push(global.cardUses.player, info.name);
} else array_push(global.cardUses.enemy, info.name);