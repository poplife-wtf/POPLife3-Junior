/*
By Bortfive (Heisenberg White) http://www.progamingstudio.com/

Farmeo Avionetas

PoP Junior

				[
					npcavionetas,                         
					"Devolver avioneta", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",                    
					"!(player getvariable [""trabajando"",false])",            
					"!(player getvariable [""trabajando"",false])",            
					{},     
					{},     
					{["fianza"] spawn ica_fnc_avionetas},                    
					{},     
					[],     
					1,      
					0,      
					false,   
					false   
				] call bis_fnc_holdactionadd; 
				
				
				[
					npcavionetas,                         
					"Pagar fianza para una avioneta", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",                    
					"!(player getvariable [""trabajando"",false])",            
					"!(player getvariable [""trabajando"",false])",            
					{},     
					{},     
					{["solicito"] spawn ica_fnc_avionetas},                    
					{},     
					[],     
					1,      
					0,      
					false,   
					false   
				] call bis_fnc_holdactionadd;  
				
				
				[
					npcavionetas,                         
					"Cobrar trabajo de avionetas", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa", 
					"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",                    
					"((player getvariable [""puntos"",0]) isEqualto 3)",            
					"((player getvariable [""puntos"",0]) isEqualto 3)",            
					{},     
					{},     
					{["cobrar"] spawn ica_fnc_avionetas},                    
					{},     
					[],     
					1,      
					0,      
					false,   
					false   
				] call bis_fnc_holdactionadd; 	
	

*/
_param = _this select 0;


if (_param isEqualTo "fianza") exitWith {

	if ((count (nearestObjects [player, ["man"], 4]))>1) exitwith {hint "De uno en uno por favor"};
	_veh = nearestObject [player, "C_Plane_Civil_01_F"];
	if (isnil "_veh") exitwith {hint "No veo cerca ningúna avioneta cerca"};
	if ((player distance _veh)>5) exitwith {hint "Acerca la avioneta"};
	_propietario = _veh getvariable ["propietario",nil];
	if (name player != _propietario) exitwith {hint "Esta avioneta no esta a tu nombre"};
	deletevehicle _veh;
	_uniforme = player getvariable ["uniforme",""];
	player adduniform _uniforme;
	pop_din = pop_din + 15000;
	hint "Todo listo, la avioneta está guardada en el hangar, vuelve a por más trabajo cuando quieras";
	if (!isnil "accion") then {
	
		[player,accion] call BIS_fnc_holdActionRemove;
		
	};
	if (!isnil "keydown") then {
		(findDisplay 46) displayRemoveEventHandler ["KeyDown", keydown];
		keydown = nil;
	};
};

if (_param isEqualTo "cobrar") exitWith {
	
	if ((player getvariable ["puntos",0]) < 3) exitwith {hint "No has trabajado suficiente."};
	if ((player getvariable ["puntos",0]) isEqualto 3) exitwith {
		
		player setvariable ["puntos",0];
		player setvariable ["trabajando",false];
		hint "Has trabajado muy duro,aqui tienes tu dinero...";
		pop_din = pop_din + 15000;
		["exp",2] call ica_fnc_arrayExp;
		if (!isnil "keydown") then {
			(findDisplay 46) displayRemoveEventHandler ["KeyDown", keydown];
			keydown = nil;
		};
		
		if (!isnil "accion") then {
	
			[player,accion] call BIS_fnc_holdActionRemove;
			accion = nil;
		
		};
	
	};
	
};



if (_param isEqualTo "solicito") exitWith {

	if (!license_civ_driver) exitwith {hint "No tienes carnet de conducir B, no puedes conducir la avioneta!"};
	if (pop_din < 15000) exitwith {hint "La fianza de la avioneta son 15000 €"};
	pop_din = pop_din - 15000;
	_veh = "C_Plane_Civil_01_F" createvehicle (getmarkerpos "avionetas_spawn");
	_veh setvariable ["propietario",name player,true];
	player setvariable ["trabajando",false];
	player setvariable ["puntos",0];
	player setvariable ["uniforme",uniform player];
	player setvariable ["avioneta",_veh];
	player moveInDriver _veh;
	hint "Si en 2 minutos no has empezado el trabajo, Tomaremos el control de la avioneta y la guardaremos en el hangar mas cercano";
	
	
	accion = [
		player,
		"Empezar trabajo de avionetas",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa",
		"!(_this getvariable [""trabajando"",false])",           
		"!(_this getvariable [""trabajando"",false])",           
		{},    
		{},    
		{["trabajar"] spawn ica_fnc_avionetas},                   
		{},    
		[],    
		1,     
		0,     
		false,  
		false  
	] call bis_fnc_holdactionadd;
	
	
	_t = 120;
	while {true} do {
			if (player getvariable ["trabajando",false]) exitwith {};
			if !(alive player) exitwith {
			
				deletevehicle (player getvariable ["avioneta",objnull]);
				_parachuteObject = createVehicle ["Steerable_Parachute_F", [((getpos player) select 0),((getpos player) select 1),300], [], 0, "CAN_COLLIDE"];
				
				player action ["GetinDriver",_parachuteObject];
				
				player setvariable ["trabajando",false];
				if (!isnil "keydown") then {
					(findDisplay 46) displayRemoveEventHandler ["KeyDown", keydown];
					keydown = nil;
				};
				if (!isnil "accion") then {
			
					[player,accion] call BIS_fnc_holdActionRemove;
					accion = nil;
				
				};
			};
			
			
			
			if (_t <= 0) exitwith {
			
				deletevehicle (player getvariable ["avioneta",objnull]);
				_parachuteObject = createVehicle ["Steerable_Parachute_F", [((getpos player) select 0),((getpos player) select 1),300], [], 0, "CAN_COLLIDE"];
				player action ["GetinDriver",_parachuteObject];
				
				player setvariable ["trabajando",false];
				if (!isnil "keydown") then {
					(findDisplay 46) displayRemoveEventHandler ["KeyDown", keydown];
					keydown = nil;
				};
				
				if (!isnil "accion") then {
			
					[player,accion] call BIS_fnc_holdActionRemove;
					accion = nil;
				
				};
			};
			
			_t = _t - 1;
			sleep 1;
		};
	};
	
	
	



if (_param isEqualTo "trabajar") exitWith {

	if (typeof (vehicle player) != "C_Plane_Civil_01_F") exitwith {hint "Esto no es una avioneta"};


	if (((vehicle player) getvariable ["propietario",""]) != name player) exitwith {hint "Esta avioneta no es tuya"};



	player setvariable ["trabajando",true];
	player setvariable ["puntos",0];

	_puntos = ["avioneta1_0","avioneta1_1","avioneta1_2","avioneta1_3","avioneta1_4","avioneta1_5","avioneta1_6","avioneta1_8","avioneta1_9"];
	_punto1 = selectrandom _puntos;
	_puntos = _puntos - [_punto1];
	_punto2 = selectrandom _puntos;
	_puntos = _puntos - [_punto2];
	_punto3 = selectrandom _puntos;
	_puntos = _puntos - [_punto3];

	player setvariable ["marcadores_avioneta",[_punto1,_punto2,_punto3]];
	_var = 0;
	{
		_var = _var + 1;

		_markerstr = createMarkerLocal [format ["marcador_%1",_x],getmarkerpos _x];
		_markerstr setMarkerColorLocal "ColorCIV";
		_markerstr setMarkerTypeLocal "c_plane";
		_markerstr setMarkertextlocal (format ["Punto de Avioneta - %1",_var]);

	} forEach [_punto1,_punto2,_punto3];

	_t = 600;
	
	Hint "Te he marcado 3 puntos en el mapa , pulsa el Musculo 'K' a menos de 500 metros del marcador para soltar el paquete correctamente. Cuando hayas entregado los 3 paquetes, podras cobrar tu dinero.";
	sleep 2;
	hint "En 10 minutos tomaremos el control de la avioneta y la guardaremos en el hangar.";
	keydown = (findDisplay 46) displayAddEventHandler ["KeyDown", {if ((_this select 1) isEqualto 37) then {["paquete"] spawn ica_fnc_avionetas};}];
	while {true} do {

		if ((player getvariable ["puntos",0]) isEqualto 3) exitwith {hint "Buen trabajo, Puedes ir a cobrar";titletext ["","PLAIN DOWN"]};
		if (_t <= 0) exitwith {
	
			HintSilent "La avioneta la vamos a guardar en el hangar, Ten cuidado al aterrizar.";
			deletevehicle (player getvariable ["avioneta",objnull]);
			_parachuteObject = createVehicle ["Steerable_Parachute_F", [((getpos player) select 0),((getpos player) select 1),300], [], 0, "CAN_COLLIDE"];
			player action ["GetinDriver",_parachuteObject];
			
		};
		
		if !(alive player) exitwith {
		
			deletevehicle (player getvariable ["avioneta",objnull]);
			_parachuteObject = createVehicle ["Steerable_Parachute_F", [((getpos player) select 0),((getpos player) select 1),300], [], 0, "CAN_COLLIDE"];
			
			player action ["GetinDriver",_parachuteObject];
			
			player setvariable ["trabajando",false];
			
			if (!isnil "keydown") then {
				(findDisplay 46) displayRemoveEventHandler ["KeyDown", keydown];
				keydown = nil;
			};
			
			if (!isnil "accion") then {
		
				[player,accion] call BIS_fnc_holdActionRemove;
				accion = nil;
			
			};
		};
	
		titletext [format ["Tiempo para la retirada de la avioneta : %1s",_t],"PLAIN DOWN"];
		_t = _t - 1;
		sleep 1;
	};





};


if (_param isEqualTo "paquete") exitWith {
	_var = player getvariable ["avioneta",objnull];
	if ((player getvariable ["puntos",0]) isEqualto 3) exitwith { hint "Ya has entregado todos los paquetes, ya no puedes entregar mas..."};
	if (isnull _var) exitwith {};
 	_marcador = (player getvariable ["marcadores_avioneta",[]]) call ica_fnc_masCercano;

	if (isnil "_marcador") exitwith {Hint "Ya has acabado el trabajo, Puedes ir a cobrar."};
	if ((player distance (getmarkerpos _marcador)) > 500) exitwith {hint "Aun estas muy lejos para soltar el paquete"};
	if (player getvariable ["puntos",0] isEqualto 3) exitwith {hint "Ya has entregado todas las cajas , ve a cobrar"};
	if ((count (player getvariable ["marcadores_avioneta",[]])) isEqualto 0) exitwith {hint "Ya has acabado tu trabajo, ve a cobrar"};

	player setvariable ["marcadores_avioneta",((player getvariable ["marcadores_avioneta",[]]) - [_marcador])];

	player setvariable ["puntos",((player getvariable ["puntos",0]) + 1)];
	hint "Has entregado 1 paquete, muy bien.";
	
	deletemarker format ["marcador_%1",_marcador];
	_container = "Land_CargoBox_V1_F" createvehiclelocal (position (vehicle player));
	_para = "O_Parachute_02_F" createVehiclelocal (position player);
	_para setPosATL (player modelToWorld[0,0,300]);
	_para attachTo [player,[0,0,-10]];
	detach _para;
	_container attachTo [_para,[0,0,-2]];
	_container setDir 90;


	sleep 10;

	deletevehicle _container;
	deletevehicle _para;




};