
if scaleImage {
    var _scaleY = scaleY;
    if flipBackwards {
        _scaleY = targetEnemy ? -scaleY : scaleY;
    } else _scaleY = targetEnemy ? scaleY : -scaleY;
    draw_sprite_ext(sprite_index, image_index, x, y, scaleX, _scaleY, image_angle, image_blend, image_alpha);
} else {
    draw_self();
}