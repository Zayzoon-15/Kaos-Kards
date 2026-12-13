if keyboard_check_pressed(vk_space) and canUseAction {
    d_alarm[0] = 1;
    debugAlert("Redo Action", $"Test Card: {info.name}");
}


//Apply Animation
if variable_instance_exists(self.id, animCurveTarget) {
    variable_instance_set(self.id, animCurveTarget, variable_instance_get(self.id, animCurveTarget) + animGetValue(animCurve, curvePos, 0)*7 );
}
