#include "\life_server\ica\script_macros.hpp"
/*


*/

private ["_vehicle"];
_cosa = nearestObject [player, "pop_prensa"];
if !(side player in [east,west,independent]) exitWith {};
_veh = (nearestObjects [_cosa, ["air","car"],20] select 0);

if (_cosa distance _veh > 5) exitWith {hint "No hay ningun vehículo cerca"}; 
life_action_inUse = true; 
_upp =  "Destruyendo vehiculo..."; 
disableSerialization; 
"progressBar" cutRsc ["life_progress","PLAIN"]; 
_ui = uiNamespace getVariable "life_progress"; 
_progress = _ui displayCtrl 38201; 
_pgText = _ui displayCtrl 38202; 
_pgText ctrlSetText format ["%2 (1%1)...","%",_upp]; 
_progress progressSetPosition 0.01; 
_cP = 0.01; 
 
for "_i" from 0 to 1 step 0 do { 
    sleep 0.04; 
    _cP = _cP + 0.01; 
    _progress progressSetPosition _cP;
    _pgText ctrlSetText "Prensando Vehículo";
    if (_cP >= 1) exitWith {};
    if (!alive player) exitWith {}; 
}; 
 
"progressBar" cutText ["","PLAIN"]; 
 
if (!alive player) exitWith {life_action_inUse = false;}; 
_crew = crew _veh;
{
{player action ["Eject", vehicle player]} remoteexec ["Bis_fnc_spawn",_x]; 
} forEach _crew;
waitUntil {count (crew _veh) isEqualTo 0};
_veh setPos [0,0,1000]; 
_veh setDamage 1; 
life_action_inUse = false; 
