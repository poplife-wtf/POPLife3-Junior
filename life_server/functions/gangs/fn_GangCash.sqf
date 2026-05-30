#include "\life_server\ica\script_macros.hpp"
/*
    File: fn_gangCash.sqf
    Author: Fuel RebornRoleplay.com

    Description:
    checks the gang areas, then rewards the gang if they own them
*/


//gets the flag locations
_area = [537.505,5082.06,0.00146484] nearestObject "Flag_Red_F";

//gets the gang names of the flag owners
_owner = _area getVariable ["gangOwner",grpNull];


_dinero = (round((count playableUnits)*300)); 
_dinerounit = (_dinero/count (units _owner)); 
{
if (!isnull _x && side _x isEqualTo civilian) then {

    [
     [_dinero, _dinerounit],  
     {
		hint format ["La captura ha dado un beneficio total de %1€.\nTu parte son %2€",(_this select 0),(_this select 1)];
		pop_atmdin = pop_atmdin + (_this select 1);
		systemchat format ["La captura ha dado un beneficio total de %1€.\nTu parte son %2€",(_this select 0),(_this select 1)];
     }  
    ] remoteexeccall ["BIS_FNC_CALL",_x]
  }; 
 
} forEach units _owner; 
 
Sleep 1800;

[] spawn TON_fnc_gangCash;