//No Fxs
if fxLayer == undefined or pixelAmount <= 0.01 then exit;

//Get Params
var _params_struct = fx_get_parameters(fxLayer);

//Set Params
pixelAmount = lerp_dt(pixelAmount,0,.15);
_params_struct.g_CellSize = pixelAmount;

//Apply Params
fx_set_parameters(fxLayer, _params_struct);