private["_ladron","_shop","_dinero","_ui","_progress","_pgText","_cP","_rip","_pos","_dineroextra","_v"];


_shop = Robo_basemilitar;
_ladron = player;

if(side _ladron != civilian) exitWith {hintSilent "¿Como me estas intentando robar tu?"};
if(_ladron distance _shop > 5) exitWith {hintSilent "No puedo estar a mas de 5 metros!"};

if (vehicle player != _ladron) exitWith {hintSilent "No puedo robar si estoy dentro del vehiculo!"};
_policias = (west countSide playableUnits);
if(_policias < 13) exitWith{hintSilent "No hay suficiente policia, no es divertido!";};
if(call mafia <= 0 && call terrorista <= 0) exitWith {hint "Necesitas estar en una mafia o tener un grupo terrorista para poder robar esto"}; 
if !(alive _ladron) exitWith {};
if ({alive _x} count (nearestObjects [player, ["man"], 20]) > 2) exitwith {hint "Aleja a tu amigo, esto ya no se puede hacer"};
if (currentWeapon _ladron in ["","pop_linterna","Binocular","Rangefinder","cl_fishing_rod","cl_axe","cl_pick_axeweap","cl_shovel","cl_picket_ftp","cl_picket_mlnw","cl_picket_rtp","pop_linterna"]) exitWith {hint "No me amenaces , fuera de aqui muerto de hambre!"};


if ((robosactivos + 1.5) >= 3) exitWith {hint "Hay muchos robos en progreso, espera a que terminen"};

if ((Robo_basemilitar getVariable ["Robo", false])) exitwith {hint "Ya esta robando tu colega, ayudale"};



_metros_cancelar_robo = 120;


_rip = true;
_dinero = 600000 + round(random 100000);




[1,"Alarma! - Militar: Esta siendo robado!"] remoteExec ["life_fnc_broadcast",west];

[10,"Robo",[1,0,0,1],2,("Alarma! - Militar: Esta siendo Robado!"),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",west];


Robo_basemilitar setVariable ["Robo",true,true];
robosactivos = robosactivos + 1.5;
publicVariable "robosactivos";

[45,Robo_basemilitar,1] remoteExec ["ica_fnc_robodesconexion",2];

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

_cP = _cP + 0.00154;



_progress progressSetPosition _cP;
_distancia = _ladron distance _shop;
_pgText ctrlSetText format["APERTURA : (%1%2) Estas a %3 Metros de %4 Metros",round(_cP * 100),"%",round (_distancia),_metros_cancelar_robo];


_Pos = position player; 
				                _marker = createMarker ["Robo_basemilitar", _Pos];
				                "Robo_basemilitar" setMarkerColor "ColorRed";
				                "Robo_basemilitar" setMarkerText "!!ATENCION!!, Estan Robando aqui!";
				                "Robo_basemilitar" setMarkerType "mil_warning";			
if(_cP >= 1) exitWith {};
if((_ladron distance _shop > _metros_cancelar_robo) || (!isPlayer _ladron)) exitWith {};
if!(alive _ladron) exitWith {};

};


if!(alive _ladron) exitWith {_cp = 1;_rip = false};

if((_ladron distance _shop > _metros_cancelar_robo) || (!isPlayer _ladron)) exitWith {_shop switchMove "";5 cutText ["","PLAIN"];_rip = false};


pop_din = pop_din + _dinero;

[] call life_fnc_hudUpdate;
_rip = false;
life_use_atm = false;
sleep (30 + random(180));
life_use_atm = true;
if!(alive _ladron) exitWith {};

};