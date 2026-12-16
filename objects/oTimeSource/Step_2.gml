//Tick Alarms With Delta
for (var i = 0; i < 12; i++) {
    if (d_alarm[i] > 0) {
        d_alarm[i] -= delta();
        if (d_alarm[i] <= 0) {
            d_alarm[i] = 0;
            event_perform(ev_alarm, i);
        }
    }
}