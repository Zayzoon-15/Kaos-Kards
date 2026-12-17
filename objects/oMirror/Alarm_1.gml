///@desc Destroy

//Effect
audioPlaySfx(snGlassBreak, .9, 1.1);
effectCreate(oEffectShards, x, y, irandom_range(6,8));

//Destroy
instance_destroy();