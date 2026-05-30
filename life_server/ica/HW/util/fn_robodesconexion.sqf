/*
By Heisenberg 
Anti-Robo Roto

*/
_tiempo = param [0];

_robo = param [1];

_tipo = param [2];


sleep (_tiempo * 60);

switch (_tipo) do {
	case 1: {
		if (_robo in [Casino,Robo_basemilitar,Laboratorio,joyeria,banco]) then {robosactivos = robosactivos - 1.5 }else{ robosactivos = robosactivos - 1};
		publicVariable "robosactivos";
		_robo setVariable ["Robo",false,true];
		deletemarker format ["%1",_robo];
	};
	case 2: {
		zonas_mafia setVariable [_robo,nil,true];
		deletemarker format ["%1",_robo];
	};
	case 3: {
		_robo setVariable ["atacando",nil,true];
	};
};



