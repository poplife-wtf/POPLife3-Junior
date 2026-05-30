private["_ladron","_shop","_dinero","_ui","_progress","_pgText","_cP","_rip","_pos","_dineroextra"];



_shop = nearestObject [player, "POP_npc_crupier"]; //The object that has the action attached to it is _this. ,0, is the index of object, ObjNull is the default should there be nothing in the parameter or it's broken
_ladron = player;
if(side _ladron != civilian) exitWith {hintSilent "¿Como me estas intentando robar tu?"};
if(_ladron distance _shop > 5) exitWith {hintSilent "No puedo estar a mas de 5 metros!"};

//if !(_dinero) then {_dinero = 1000;};

if (Casino getVariable ["Robo", false]) exitWith {hintSilent "El robo esta en progreso!"};


if (vehicle player != _ladron) exitWith {hintSilent "No puedo robar si estoy dentro del vehiculo!"};

if(call mafia <= 0 && call terrorista <= 0) exitWith {hint "Necesitas estar en una mafia o tener un grupo terrorista para poder robar esto"}; 
if !(alive _ladron) exitWith {};

_cerca = (nearestObjects [_shop, ["Man"], 20]) - [player];

if ((count _cerca) > 1) exitwith {hint "Aleja a tu amigo, esto ya no se puede hacer"};
if (currentWeapon _ladron in ["","Binocular","Rangefinder","cl_fishing_rod","cl_axe","cl_pick_axeweap","cl_shovel","cl_picket_ftp","cl_picket_mlnw","cl_picket_rtp","pop_linterna"]) exitWith {hint "No me amenaces , fuera de aqui muerto de hambre!"};


if ((robosactivos + 1.5) >= 3) exitWith {hint "Hay muchos robos en progreso, espera a que terminen"};

if (Casino getVariable ["Robo", false]) exitwith {hint "Ya esta robando tu colega, ayudale"};


//heisen
_metros_cancelar_robo = 40;
//heisen




_rip = true;
_dinero = 240000 + round(random 30000);

_chance = random(100);









_policias = (west countSide playableUnits);
if(_policias < 8) exitWith{hintSilent "No hay suficiente policia, no es divertido!"};


[10,"Robo",[1,0,0,1],2,("Alarma! - Casino Esta siendo robado!"),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",west];
//"AlarmCar" remoteExec ["playSound",west];

//heisen

//[_shop,"robo"] remoteExec ["say3D",-2];

Casino setVariable ["Robo", true, true];
[30,Casino,1] remoteExec ["ica_fnc_robodesconexion",2];
robosactivos = robosactivos + 1.5;
publicVariable "robosactivos";


disableSerialization;
5 cutRsc ["life_progress","PLAIN"];
_cP = 0.01;
_ui = uiNameSpace getVariable "life_progress";
_progress = _ui displayCtrl 38201;
_pgText = _ui displayCtrl 38202;
_pgText ctrlSetText format["APERTURA: (%1 %2) Estas a %3 Metros de %4 Metros",round(_cP * 100),"%",round (_distancia),_metros_cancelar_robo];
_progress progressSetPosition 0.01;

if(_rip) then
{
while{true} do

{

uiSleep 1.5;


_cP = _cP + 0.0023165;







_progress progressSetPosition _cP;
_distancia = _ladron distance _shop;
_pgText ctrlSetText format["APERTURA : (%1%2) Estas a %3 Metros de %4 Metros",round(_cP * 100),"%",round (_distancia),_metros_cancelar_robo];


_Pos = position player;
				                _marker = createMarker ["Casino", _Pos];
				                "Casino" setMarkerColor "ColorRed";
				                "Casino" setMarkerText "!!ATENCION!!, Estan Robando aqui!";
				                "Casino" setMarkerType "mil_warning";
if(_cP >= 1) exitWith {};
if(_ladron distance _shop > _metros_cancelar_robo) exitWith {};
if!(alive _ladron) exitWith {};
};
if!(alive _ladron) exitWith {_cp = 1;deleteMarker "Casino";_rip = false;5 cutText ["","PLAIN"];};
if(_ladron distance _shop > _metros_cancelar_robo) exitWith { deleteMarker "Casino"; _shop switchMove ""; hintSilent "Necesitas estar a menos de 10 metros de el dependiente! - El dependiente a bloqueado la caja registradora"; 5 cutText ["","PLAIN"]; _rip = false; };
5 cutText ["","PLAIN"];

titleText[format["Has robado %1 € vamonos antes de que llegue la policia!",[_dinero] call life_fnc_numberText],"PLAIN"];
deleteMarker "Casino";
PoP_din = PoP_din + _dinero;
Casino setVariable ["Robo", nil, true];

	["Dinero",format [
	"%1 - (%2) ha robado la Casino se ha llevado %3",
	 profileName,
	(getPlayerUID player),
	_dinero
	]
	] remoteexeccall ["heisen_fnc_customlog",2];
[] call life_fnc_hudUpdate;
_rip = false;
life_use_atm = false;
sleep (30 + random(180));
life_use_atm = true;
if!(alive _ladron) exitWith {};
[[getPlayerUID _ladron,name _ladron,"211"],"life_fnc_wantedAdd",false,false] spawn life_fnc_MP;
};
