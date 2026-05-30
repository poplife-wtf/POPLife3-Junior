
/*
Robo de gasolinera por Icaruk
	se invoca con:
		["init"] spawn ica_fnc_roboGasolinera // para robar
		["pregunto"] spawn ica_fnc_roboGasolinera // para preguntar
*/

_param = _this select 0;

if (_param isEqualTo "init") exitWith {

	private ["_t", "_cagada"];

	if (side player == WEST) exitWith {hint "Puto policía corrupto, ¡se lo voy a decir a todo el mundo!"}; // eres poli
	if ((primaryWeapon player == "") AND (handgunWeapon player == "")) exitWith {hint "¿Qué quieres tú? ¡Parguela!"}; // eres tonto
	_count = player ammo handgunWeapon player;
	if (_count < 6) exitWith {hint "Con eso me amenazas ? es de juguete estoy seguro ... tira chinches no ?"};	
	if (!isNil {paco getVariable "jodido"}) exitWith {hint "A Paco ya le han jodido hace poco"}; // existe la var, te esperas
	//if (({side _x == WEST} count playableUnits < 2) AND !(call ica_fnc_editando)) exitWith {hint "Tienen que estar al menos 2 policias conectados, sino, no es divertido."};

	if (isNil {paco getVariable "jodido"}) then { // no existe la var, la pongo
		paco setVariable ["jodido", true, true];
	};

		  if (("baj" call ica_fnc_expToLevel) < 2) exitWith {
            titleText["No sabes robar...", "PLAIN"];
		};

	titleText ["No dejes de apuntar a Paco para que no avise a la policía", "PLAIN", 0.5];
	player reveal paco;
	sleep 3;

	_t = 90;
	_tqAvisa = round (random [30,50,60]);	
	while {true} do {
		if (cursortarget != paco) exitWith {_cagada = true};
		if ((player distance paco) > 4) exitWith {_cagada = true};
		if ((primaryWeapon player == "") AND (handgunWeapon player == "")) exitWith {_cagada = true};
		if (_t <= _tqAvisa) then {[10, "Aviso", [1,0,0], 1.5, "Están atracando la gasolinera de Manolo", [1,1,1], 1] remoteexec ["ica_fnc_anuncio", WEST]};		
		if (_t <= 0) exitWith {};

    [[_aQuien, "alarmcar"], "life_fnc_say3D",true,false,false] call BIS_fnc_MP;
		sleep 2;
		_t = _t - 2;
		hintSilent format ["Paco necesita %1 segundos más para abrir la caja", _t];
	};

	if ((floor random 99) < 5) exitWith {
		player setDamage 1;
		[10, "Se le ha ido la cabeza...", [1,0,0], 1.5, format ["...Paco ha matado a %1 y se ha meado en su cara.", name player], [1,1,1], 1] remoteexec ["ica_fnc_anuncio",-2];
	
	};
	
	if (!isNil {_cagada}) then {
		hint format ["¡La has cagado! \nLa policía está en camino."];
		[10, "Aviso", [1,0,0], 1.5, "Están atracando la gasolinera de Paco", [1,1,1], 1] remoteexec ["ica_fnc_anuncio",WEST];

		[] spawn {
			sleep 60;
			paco setVariable ["jodido", nil, true];
		};
	} else {
		
		_din = 25000 + (floor (random 5000));
		pop_din = pop_din + _din;

		["envio", player, 50, 60*15] call ica_fnc_bloqueoDinero;

		//damos exp
		_exp = 5;
		 ["exp",_exp] call ica_fnc_arrayexp;

		hint format ["Has robado %1€, puto amo", _din];
		[10, "Aviso", [1,0,0], 1.5, "Están atracando la gasolinera de Paco", [1,1,1], 1] remoteexec ["ica_fnc_anuncio",WEST];
		
		paco setVariable ["jodido", name player, true];
		[getPlayerUID player,profileName,"211"] remoteexeccall ["life_fnc_wantedAdd",2];
		[] spawn {
			sleep (60 * 15);
			paco setVariable ["jodido", nil, true];
		};
	};
	
	[[paco, ["PROTEGER ZONA - SEGURIDAD PRIVADA",{["protegerZonaSeguridadPrivada",paco] spawn ica_fnc_seguridadPrivada;}]],"addAction",true,true] call BIS_fnc_MP;
};

if (_param isEqualTo "pregunto") exitWith {
	_asd = paco getVariable "jodido";
	_EMSon = {side _x == WEST} count playableUnits;

	if (side player == CIVILIAN) exitWith {hint "Sólo un miembro oficial puede analizar la zona"};
	if (side player == WEST AND _EMSon >= 3) exitWith {hint "Sólo un miembro oficial puede analizar la zona"};
	[4, "Analizando la zona......"] spawn ica_fnc_barrita;
	sleep 4;

	if (isNil {_asd}) exitWith {hint "No hay rastro de nada"};
	if (typeName _asd == "BOOL") exitWith {hint "No hay rastro de nada"};

	hint format ["Los análisis han dado positivo: \n\nSe han encontrado fibras, sangre o fluídos de un tal %1.", paco getVariable "jodido"];
};



