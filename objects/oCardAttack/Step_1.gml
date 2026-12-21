//Apply Animation
if variable_instance_exists(self.id, animCurveTarget) {
    variable_instance_set(self.id, animCurveTarget, variable_instance_get(self.id, animCurveTarget) + animGetValue(animCurve, curvePos, 0)*7 );
}


