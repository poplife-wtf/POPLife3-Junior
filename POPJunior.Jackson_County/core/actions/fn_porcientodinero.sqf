private["_unit"];
_unit = [_this,0,ObjNull,[ObjNull]] call BIS_fnc_param;
disableSerialization;
if(!(createDialog "porciento_dinero")) exitWith {hint localize "STR_Cop_TicketFail"};
if(isNull _unit OR !isPlayer _unit) exitwith {};
ctrlSetText[2651,format["Porcentaje de dinero a incautar de %1",_unit getVariable["realname",name _unit]]];
life_dinero_unit = _unit;