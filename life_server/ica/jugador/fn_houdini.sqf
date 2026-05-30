// ["hudini"] spawn ica_fnc_hudini;

/* POR QUICK*/

if (("tal" call ica_fnc_expToLevel) <= 3) exitWith {
            titleText["No sabes quitarte las esposas ...", "PLAIN"];
};

_param = _this select 0;



if (_param  isEqualTo  "hudini") exitWith {

_unit = player;
_esposado = _unit getVariable "restrained";



if !(_esposado)exitWith{
hint "No estás esposado";
};
	if (vehicle player != player) exitWith {hint "No puedes estar en vehiculo para usar hudini"};
    if (!isNil {hudini}) exitWith {hint "Solo puedes intentar quitarte las esposas 1 vez cada 300s." };
    [] spawn {
        hudini = true;
        sleep 100;
        hudini = nil;
    };

_tiempoParaAbrir = round random 4;
[_tiempoParaAbrir, "Intentando forzar las esposas..."] spawn ica_fnc_barrita;

_rand= random 100;

sleep _tiempoParaAbrir;

if(_rand < 60)then{

if (vehicle player != player) exitWith {hint "No puedes estar en vehiculo para usar hudini"}; //No lo quites cabron que sino lloran. k lloren lo que quieran el script es mio, nada la poli always win
_unit setVariable["restrained",FALSE,TRUE];
_unit setVariable["Escorting",FALSE,TRUE];
_unit setVariable["transporting",FALSE,TRUE];
detach _unit;

titleText["PLAIN","Has conseguido abrir las esposas."];

};

        
    };
