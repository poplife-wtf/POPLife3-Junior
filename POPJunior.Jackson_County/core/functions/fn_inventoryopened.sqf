/*
	Author: Bryan "Tonic" Boardwine

	Description:
	For the mean time it blocks the player from opening another persons backpack
*/
private["_container","_unit"];
if(count _this == 1) exitWith {false};
_unit = _this select 0;
_container = _this select 1;

/*
if ((animationState player) == "ainjPpneMstpSnonWnonDnon") exitWith { // si estoy muerto no puedo usar inventario
	[] spawn {
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
	};
	if (!isNil {llamadaSocorroHecha}) exitWith {hint "Sólo puedes hacer una llamada de socorro cada minuto"};
	0 spawn {llamadaSocorroHecha = true; sleep 60; llamadaSocorroHecha = nil};

	[[15, "Llamada de socorro", [0,1,0], 1.8, format ["%1", mapGridPosition player], [1,1,1], 1.4], "ica_fnc_anuncio", INDEPENDENT, false, false] call lifefncMP;
	titleText ["Los médicos han recibido tu llamada de socorro", "PLAIN"];
};
*/

d64 = false; // antidupe system inicio
[] spawn {
	if (isNull objectParent player) exitWith {};
	if (d64) exitWith {};
	d64 = true;
	0 spawn {
		waitUntil {isNull objectParent player};
		if (uio isEqualTo 0) exitWith {};
		if !(uio isEqualto getunitloadout player) then {
			player setunitloadout uio;
		} else {
			uio = 0;
			d64 = false;
		};
	};

	while {!isNull objectParent player} do
	{
		uio = getunitloadout player;
	};
	
	d64 = false;

};
 // antidupe system fin

if (!isNil {_container getVariable "bloqueado"}) exitWith {
_container setVariable ["abierto",false,true];
[[name player], {If (isnil "arraybugjoyeria") then {arraybugjoyeria = []} else {arraybugjoyeria pushback (_this select 0)};}] remoteexec ["Bis_fnc_spawn",2];
	[] spawn {
		_time = 20;
		while {_time > 0} do {
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
		_time - 1;
		};
	};
	hint "Lo intentas, pero no se abre";
};
if (typeof _container in ["C_Van_01_fuel_F","Volvo_Cisterna_1","pop_308_autoescuela_abril"]) then {
	hint "Este contenedor esta prohibido.";
	[] spawn {
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
		sleep 1;
		titleText ["Inventario Bloqueado, abrelo varias veces para desbloquear", "PLAIN"];
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
	};
};

if (((typeOf _container) == "POP_cajaDiamantes_obj") AND (isNil {puedoAbrir})) exitWith {
	[] spawn {
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
		[10, "Abriendo..."] spawn ica_fnc_barrita;
		sleep 10;
		titleText ["Ya puedes abrir la caja", "PLAIN", 0.1];
		["envio", player, 30, 60*20] call ica_fnc_bloqueoDinero;
		puedoAbrir = true;
		sleep 3;
		puedoAbrir = nil;
	};
};


_isPack = getNumber(configFile >> "CfgVehicles" >> (typeOf _container) >> "isBackpack");
if(_isPack == 1 && playerSide != west) then {
    hint localize "STR_MISC_Backpack";
    [] spawn {
        waitUntil {!isNull (findDisplay 602)};
        closeDialog 0;
    };
};

if((typeOf _container) in ["pop_caja_armariop_box","pop_caja_armariog_box"]) exitWith {
	_house = nearestObject [(getPosATL player),"house"];
	if(!(_house in life_vehicles) && {(_house getVariable ["locked",false])}) then {
		hint localize "STR_House_ContainerDeny";
		[] spawn {
			waitUntil {!isNull (findDisplay 602)};
			closeDialog 0;
		};
	};
};

_listaCajasCoca = [cajacoca1, cajacoca2, cajacoca3,cajaopio16,cajaopio15,cajaopio12,cajaopio13,cajaopio5,cajaopio6];
if(_container in _listaCajasCoca) exitWith {
	if (((nearestObjects [_container, ["pop_contenedor"], 3] select 0) animationPhase "door1") == 0) then {
		hint "No puedes abrir la caja";
		[] spawn {
			waitUntil {!isNull (findDisplay 602)};
			closeDialog 0;
		};
	};
};

if(_container isKindOf "LandVehicle" OR _container isKindOf "Ship" OR _container isKindOf "Air") exitWith {
	if(!(_container in life_vehicles) && {(locked _container) == 2}) exitWith {
		hint localize "STR_MISC_VehInventory";
		[] spawn {
			waitUntil {!isNull (findDisplay 602)};
			closeDialog 0;
		};
	};
};

//Allow alive players who've been knocked out to be looted, just not the dead ones
if(_container isKindOf "Man" && !alive _container) exitWith {
	hint localize "STR_NOTF_NoLootingPerson";
	[] spawn {
		waitUntil {!isNull (findDisplay 602)};
		closeDialog 0;
closeDialog 0;
	};
};

if(_container isKindOf "Car" || _container isKindOf "Ship" || _container isKindOf "Air") exitWith {
	if(!(_container in life_vehicles) && {(locked _container) == 2}) exitWith {
	hint "No se le permite abrir el vehiculo ajeno si esta cerrado.";
	[] spawn {
	waitUntil {!isNull (findDisplay 602)};
	closeDialog 0;
	};
};
};