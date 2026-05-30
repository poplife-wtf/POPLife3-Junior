private["_ladron","_shop","_dinero","_ui","_progress","_pgText","_cP","_rip","_pos","_dineroextra"];


_shop = Repsol_1;
_ladron = player;
if(side _ladron != civilian) exitWith {hintSilent "¿Como me estas intentando robar tu?"};
if(_ladron distance _shop > 5) exitWith {hintSilent "No puedo estar a mas de 5 metros!"};

if (_rip) exitWith {hintSilent "El robo esta en progreso!"};

if (vehicle player != _ladron) exitWith {hintSilent "No puedo robar si estoy dentro del vehiculo!"};

if !(alive _ladron) exitWith {};
if ({alive _x} count (nearestObjects [player, ["man"], 20]) > 1) exitwith {hint "Aleja a tu amigo, esto ya no se puede hacer"};
if (currentWeapon _ladron in ["","pop_linterna","Binocular","Rangefinder","cl_fishing_rod","cl_axe","cl_pick_axeweap","cl_shovel","cl_picket_ftp","cl_picket_mlnw","cl_picket_rtp","pop_linterna"]) exitWith {hint "No me amenaces , fuera de aqui muerto de hambre!"};

_policias = (west countSide playableUnits);
if(_policias < 2) exitWith{hintSilent "No hay suficiente policia, no es divertido!";};

if ((robosactivos + 1) >= 3) exitWith {hint "Hay muchos robos en progreso, espera a que terminen"};

if (Repsol_1 getVariable ["Robo", false] ) exitwith {hint "Ya esta robando tu colega, ayudale"};

//heisen
_metros_cancelar_robo = 10.5;
//heisen
_rip = true;





_dinero = 25000 + round(random 10000);
_chance = random(100);



//[_shop,"robo"] remoteExec ["say3D",-2];





if(_chance >= 0) then {[1,format["Alarma! - La Gasolinera: %1 Esta siendo Robada!", _shop]] remoteExec ["life_fnc_broadcast",west]};
[10,"Robo",[1,0,0,1],2,(format["Alarma! -  La Gasolinera:  %1 Esta siendo Robado!", _shop]),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",west];
//"AlarmCar" remoteExec ["playSound",west];


Repsol_1 setVariable ["Robo", true, true];
[15,Repsol_1,1] remoteExec ["ica_fnc_robodesconexion",2];
//robosactivos = robosactivos + 1;
//publicvariable "robosactivos";


disableSerialization;
5 cutRsc ["life_progress","PLAIN"];
_ui = uiNameSpace getVariable "life_progress";
_progress = _ui displayCtrl 38201;
_pgText = _ui displayCtrl 38202;
_pgText ctrlSetText format["APERTURA : (%1%2) ",round(_cP * 100),"%"];
_progress progressSetPosition 0.01;
_cP = 0.01;
if(_rip) then
{
while{true} do
{

uiSleep 1.5;

        _cP = _cP + 0.00772;



_progress progressSetPosition _cP;
_distancia = _ladron distance _shop;
_pgText ctrlSetText format["APERTURA : (%1%2) Estas a %3 Metros de %4 Metros",round(_cP * 100),"%",round (_distancia),_metros_cancelar_robo];


_Pos = position player;
				                _marker = createMarker ["Repsol", _Pos];
				                "Repsol" setMarkerColor "ColorRed";
				                "Repsol" setMarkerText "!!ATENCION!!, Estan Robando aqui!";
				                "Repsol" setMarkerType "mil_warning";
if(_cP >= 1) exitWith {};
if((_ladron distance _shop > _metros_cancelar_robo) || (!isPlayer _ladron)) exitWith {};
if!(alive _ladron) exitWith {};
};


if!(alive _ladron) exitWith {_cp = 1;deleteMarker "Repsol";_rip = false;5 cutText ["","PLAIN"];};

if((_ladron distance _shop > _metros_cancelar_robo) || (!isPlayer _ladron)) exitWith {deleteMarker "Repsol"; _shop switchMove ""; hintSilent "Necesitas estar a menos de 10 metros de el dependiente! - El dependiente a bloqueado la caja registradora"; 5 cutText ["","PLAIN"]; _rip = false; };
5 cutText ["","PLAIN"];
titleText[format["Has robado %1 € vamonos antes de que llegue la policia!",[_dinero] call life_fnc_numberText],"PLAIN"];
deleteMarker "Repsol";
PoP_din = PoP_din + _dinero;

	["Dinero",format [
	"%1 - (%2) ha robado la Gasolinera2 se ha llevado %3",
	 profileName,
	(getPlayerUID player),
	_dinero
	]
	] remoteexeccall ["heisen_fnc_customlog",2];


[] call life_fnc_hudUpdate;
_rip = false;
life_use_atm = false;
uiSleep (30 + random(180));
life_use_atm = true;
if!(alive _ladron) exitWith {};
[[getPlayerUID _ladron,name _ladron,"211"],"life_fnc_wantedAdd",false,false] spawn life_fnc_MP;
};
