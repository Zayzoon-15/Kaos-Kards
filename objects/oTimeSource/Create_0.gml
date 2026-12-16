//Delta Alarms Setup
d_alarm = undefined;
for (var i = 12; i > 0; i--) {
    d_alarm[i] = 0;
}

//Start Alarm
d_alarm[0] = timeUnits == time_source_units_frames ? time : time * 60;