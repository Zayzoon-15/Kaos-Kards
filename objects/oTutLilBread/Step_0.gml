
if stopSpin {
    if point_direction(xstart, ystart, x, y) <= 110 and point_direction(xstart, ystart, x, y) >= 100 {
        spin = false;
        
        direction = image_angle + (90 * sign(spd)); 
        speed = spd*2.5;
    }
}

if spin {
    image_angle -= spd;
    if image_angle >= 360 then image_angle -= 360;
    if image_angle < 0 then image_angle += 360;
        
    x = xstart - lengthdir_x(radius, image_angle);
    y = ystart - lengthdir_y(radius, image_angle);
}

print(point_direction(xstart, ystart, x, y));