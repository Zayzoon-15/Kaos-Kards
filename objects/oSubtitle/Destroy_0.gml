///@desc Destroy Time Sources

for (var i = 0; i < array_length(timeSources); i++) {
    if instance_exists(timeSources[i])
    {
        instance_destroy(timeSources[i]);
    }
}