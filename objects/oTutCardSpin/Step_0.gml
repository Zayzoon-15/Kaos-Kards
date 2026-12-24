var _list = ds_list_create();
collision_circle_list(x, y, 10, oCardPrepare, false, true, _list, true);
if ds_list_size(_list) > 0 {
    with ds_list_find_value(_list,0) {
        mouseTime = 1;
    }
}
ds_list_destroy(_list);