//Decrease Life Span
lifeSpan -= delta();
if lifeSpan <= 0 then instance_destroy();