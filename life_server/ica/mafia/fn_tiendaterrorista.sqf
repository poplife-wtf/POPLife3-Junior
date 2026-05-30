#include <macro.h>
/*
Tienda de la terrorista
by: Icaruk

	["menu"] call ica_fnc_tiendaterrorista;
*/

_param = _this select 0;

_tiendaLVL0 = [
	["Si no siembras el terror no eres bienvenido... fuera de aquí!", 0]
];
_tiendaLVL1 = [
	["----- Ropa -----", 0],
	["U_Afghan01", 5000 * Desc],
    ["U_Afghan01NH", 5000 * Desc],
	["U_Afghan02", 5000 * Desc],
	["U_Afghan02NH", 5000 * Desc],
	["U_Afghan03", 5000 * Desc],
	["U_Afghan03NH", 5000 * Desc],
	["U_Afghan04", 5000 * Desc],
	["U_Afghan05", 5000 * Desc],
	["U_Afghan06", 5000 * Desc],
	["U_Afghan06NH", 5000 * Desc]
];
_tiendaLVL2 = [
	["----- Chalecos -----", 0],
	["k_hrebel_1", 5500 * Desc],
	["V_Chestrig_blk", 5000 * Desc],
	["V_PlateCarrier2_rgr", 5000 * Desc],
	//["V_PlateCarrierIA2_dgtl", 5000 * Desc],
	
	["TRYK_V_tacv10LC_BK", 5000 * Desc],
	["TRYK_V_Sheriff_BA_TB", 5000 * Desc],
	
	["V_BandollierB_khk", 5000 * Desc],
	["V_TacVestIR_blk", 5000 * Desc],
	["V_TacVest_camo", 5000],
	["V_PlateCarrierSpec_rgr", 20000 * Desc],
	["V_PlateCarrier_Kerry", 20000 * Desc],
    ["V_PlateCarrierH_CTRG", 20000 * Desc],
	["----- Mochilas -----", 0],
	["B_Parachute", 10000 * Desc],
	["mochila_pequena", 3000 * Desc]
];
_tiendaLVL3 = [
	["----- Pistolas -----", 0],
	["RH_m9", 30000],
	["RH_m9c", 30000],
	["RH_15Rnd_9x19_M9", 500 * Desc],
	["----------------------------------", 0],
	["RH_python", 35000 * Desc],
	["RH_6Rnd_357_Mag", 500 * Desc],
	["----------------------------------", 0],
	["RH_g17", 25000 * Desc],
	["RH_17Rnd_9x19_g17", 500 * Desc],
	["----------------------------------", 0],
	["RH_g18", 30000 * Desc],
	["RH_19Rnd_9x19_g18", 500 * Desc],
	["----------------------------------", 0],
	["RH_mak", 25000 * Desc],
	["RH_8Rnd_9x18_Mak", 500 * Desc],
	["----------------------------------", 0],
	["RH_mp412", 30000 * Desc],
	["RH_6Rnd_357_Mag", 500],
	["----------------------------------", 0],
	["RH_mk2", 25000 * Desc],
	["RH_10Rnd_22LR_mk2", 500 * Desc],
	["----------------------------------", 0],
	["RH_bull", 30000 * Desc],
	["RH_6Rnd_454_Mag", 500 * Desc],
	["----------------------------------", 0],
	["RH_tec9", 25000 * Desc],
	["RH_32Rnd_9x19_tec", 500 * Desc],
	["----------------------------------", 0],
	["hgun_007_SW_M10_gold", 30000 * Desc],
	["6Rnd_45ACP_Cylinder", 500 * Desc],
	["----------------------------------", 0],
	["RH_Deagleg", 35000 * Desc],
	["RH_Deagles", 35000 * Desc],
	["RH_Deaglem", 35000 * Desc],
	["RH_deagle", 35000 * Desc],
	["RH_7Rnd_50_AE", 500 * Desc],
	["----------------------------------", 0],
	["RH_vp70", 35000 * Desc],
	["RH_18Rnd_9x19_VP", 500 * Desc]
];
_tiendaLVL4 = [
	["----- Subfusiles Nº1 -----", 0],
	["RH_muzi", 50000 * Desc],
	["RH_30Rnd_9x19_UZI", 700 * Desc],
	["----------------------------------", 0],
	["hlc_smg_mp5k", 55000 * Desc],
	["hlc_30Rnd_9x19_B_MP5", 700 * Desc],
	["RH_LTdocterl", 3200 * Desc],
	["hlc_muzzle_Tundra", 3200 * Desc],
	["----------------------------------", 0],
	["pop_thomson",50000 * Desc],
	["pop_thomson_45",700 * Desc],
	["pop_thomson_9x19",700 * Desc],
	["----------------------------------", 0],
	["hlc_smg_mp510", 55000],
	["hlc_30Rnd_10mm_B_MP5", 700],
	["hlc_30Rnd_10mm_JHP_MP5", 700]
];
_tiendaLVL5 = [
	["----- Subfusiles Nº2 -----", 0],
	["C1987_MP7_ucp", 70000 * Desc],
	["C1987_40Rnd_46x30_mp7", 800 * Desc],
	["----------------------------------", 0],
	["C1987_MP7_folded2", 70000 * Desc],
	["C1987_40Rnd_46x30_mp7", 800 * Desc],
	["----------------------------------", 0],
	["C1987_MP7_nwu", 70000 * Desc],
	["C1987_40Rnd_46x30_mp7", 800 * Desc],
	["----------------------------------", 0],
	["AG_MP9_peq", 75000 * Desc],
	["30Rnd_45ACP_Mag_SMG_01", 800 * Desc],
	["----------------------------------", 0],
	["AG_MP9_wcam", 75000 * Desc],
	["30Rnd_45ACP_Mag_SMG_01", 800 * Desc]
];
_tiendaLVL6 = [
	["----- Vehículos -----", 0],
	["Mercedes_Pullman_negra", 830000 * Desc],
	["POP_jeep_blinde_negro", 678000 * Desc],
	["POP_jeep_blinde_negro_mate", 800000 * Desc],
	["pop_lincoln_negro", 835000 * Desc]
];
_tiendaLVL7 = [
	["----- Carabinas -----", 0],
	["hlc_rifle_ak12", 89000 * Desc],
	["hlc_rifle_aek971worn", 91000 * Desc],
	["hlc_30Rnd_545x39_B_AK", 900 * Desc]
];
_tiendaLVL8 = [
	["----- Fusiles de asalto -----", 0],
	["hlc_rifle_aks74", 127000 * Desc],
	["hlc_rifle_aks74u", 128000 * Desc],
	["hlc_rifle_aku12", 130000 * Desc],
	["hlc_30Rnd_545x39_B_AK", 900 * Desc],
	["----------------------------------", 0],
	["Cha_AK74", 1390000 * Desc],
	["Cha_AK107", 139000 * Desc],
	["Cha_AKS74U", 139000 * Desc],
	["Cha_30Rnd_545x39_AK", 900 * Desc],
	["----- Explosivos -----", 0],
	["DemoCharge_Remote_Mag", 350000],
	["A3L_SuicideVest", 350000],
	["pop_chaleco_terro1", 350000],
	["----- Accesorios -----", 0],
	["optic_AMS_snd",       15000],
	["optic_AMS_khk",       15000],
	["optic_AMS",           15000],
	["optic_Arco",          15000],
	["optic_Arco_ghex_F",   15000],
	["optic_Arco_blk_F",    15000],
	["optic_DMS",           15000],
	["optic_DMS_ghex_F",    15000],
	["optic_ERCO_snd_F",    15000],
	["optic_ERCO_khk_F",    15000],
	["optic_ERCO_blk_F",    15000],
	["optic_KHS_hex",       15000],
	["optic_KHS_blk",       15000],
	["optic_KHS_tan",       15000],
	["optic_KHS_old",       15000],
	["optic_LRPS_ghex_F",   25000],
	["optic_SOS",           15000],
	["optic_SOS_khk_F",     15000],
	["optic_LRPS",    		25000],
	["optic_MRCO",          15000]
];


_arrayTienda = [];
if (_param isEqualTo "menu") exitWith {
    disableSerialization;
	createDialog "tiendaMafia";
	_ui = uiNameSpace getVariable "tiendaMafia";
	 ctrlSetText [5005, "\pop_iconos\paa\tiendaterrorista.paa"];
	_lista = (_ui displayCtrl 5007);
	_nivel = "maf" call ica_fnc_expToLevel;
	_bd = call terrorista;

	if (_bd == 0)    then { _arrayTienda append _tiendaLVL0 };
	if ((_nivel >= 1) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL1 };
	if ((_nivel >= 2) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL2 };
	if ((_nivel >= 3) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL3 };
	if ((_nivel >= 4) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL4 };
	if ((_nivel >= 5) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL5 };
	if ((_nivel >= 6) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL6 };
	if ((_nivel >= 7) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL7 };
	if ((_nivel >= 8) and !(_bd == 0)) then { _arrayTienda append _tiendaLVL8 };

	private ["_nom", "_pre"];
	_idx = 0;
	while {_idx < (count _arrayTienda)} do {

		// Hallo su nombre visual
		_nom = [_arrayTienda select _idx select 0] call ica_fnc_classToName;
		_pic = [_arrayTienda select _idx select 0] call ica_fnc_classToPic;

		// Hallo su precio
		_precio = (_arrayTienda select _idx select 1); // pillo el precio
		if (_precio != 0) then { // si es 0, es un espaciador
			_pre = format ["(%1€)", ([_precio, 3] call ica_fnc_numToStr)];
		} else {_pre = ""; };

		// Creo cada elemento de la lista
		_lista lbAdd format ["%1 %2", _nom, _pre];
		_lista lbSetPicture [_idx, _pic];
		_lista lbSetData [_idx, (_arrayTienda select _idx select 0)];
		_lista lbSetValue [_idx, (_arrayTienda select _idx select 1)];
		if ((_arrayTienda select _idx select 1) == 0) then { // si es separador le cambio de color
			_lista lbSetColor [_idx, [0, 0.6, 0, 1]];
		};

		_idx = _idx + 1;
	};


	// _lista lbSetCurSel 0;
};

if (_param isEqualTo "actualiza") exitWith {
	_ui = uiNameSpace getVariable "tiendaMafia";
	_lista = (_ui displayCtrl 5007);
	_boton = (_ui displayCtrl 5006);
	_idxLista = lbCurSel 5007;
	cosa = _lista lbData _idxLista;
	precio = _lista lbValue _idxLista;

	_boton buttonSetAction '
		["compro", cosa, precio] call ica_fnc_tiendaMafia;
	';
};

if (_param isEqualTo "compro") exitWith {
	_cosa = _this select 1;
	_precio = _this select 2;

	private "_fuera";
	if (_precio > pop_din) exitWith {hint "No tienes suficiente dinero."; };

	/* // va raro
	if !(isClass (configFile >> "CfgVehicles" >> _cosa)) then { // si no es veh, pregunta si te cabe en el inventario
		if !(player canAdd _cosa ) exitWith {hint "No tienes suficiente espacio"; _fuera = true; };
	};
	if (!isNil {_fuera}) exitWith {};
	*/

	pop_din = pop_din - _precio;

	if (getNumber (configFile >> "CfgVehicles" >> _cosa >> "maxspeed") > 0) then {
		private "_mrk";
		_mrk = ["mrkmafia1", "mrkmafia2", "mrkmafia3", "mrkmafia4", "mrkmafia5", "mrkmafia6"] call ica_fnc_masCercano;

		_veh = createVehicle [_cosa, (getMarkerPos _mrk), [], 0, "NONE"];
		waitUntil {!isNil {_veh}};
		_veh allowDamage false;
		_veh lock 2;
		_veh setVectorUp (surfaceNormal (getMarkerPos _mrk));
		_veh setDir (markerDir _mrk);
		_veh setPos (getMarkerPos _mrk);
		[_veh,1] remoteexeccall ["life_fnc_colorVehicle",-2];
		[_veh] call life_fnc_clearVehicleAmmo;
		[_veh,"trunk_in_use",false,true] remoteexeccall ["TON_fnc_setObjVar",2];
		[_veh,"vehicle_info_owners",[[getPlayerUID player,profileName]],true] remoteexeccall ["TON_fnc_setObjVar",2];
		_veh disableTIEquipment true;
		_veh allowDamage true;
		_veh setVariable ["matricula", call ica_fnc_creaMatricula, true];

		life_vehicles pushBack _veh;
		[getPlayerUID player,playerSide, _veh, 1] remoteexeccall ["TON_fnc_keyManagement",2];
		[(getPlayerUID player),playerSide, _veh, 0] remoteexeccall ["TON_fnc_vehicleCreate",2];
		[0] call SOCK_fnc_updatePartial;
		closeDialog 0;
	} else {
		[_cosa] call ica_fnc_item;
	};
	if (_cosa isEqualTo "A3L_SuicideVest" OR _cosa isEqualTo "pop_chaleco_terro1") then {hint "Cuando te inmoles, al pasar 10 minutos, recibiras una recompensa de 15.000€ en tu banco por cada infiel que mates con la explosión!"};
	hint format ["Has comprado %1 por %2€", _cosa, _precio];
	[format ["- %1€", _precio]] call ica_fnc_infolog;
	
	["Dinero",format [
	"%1 - (%2) ha comprado %6 por %3€  - Dinero en banco : %4€ - Dinero en mano %5€ (Tienda terro)",
	 profileName,
	(getPlayerUID player),
	_precio,
	pop_atmdin,
	pop_din,
	_cosa
	]
	] remoteexeccall ["ica_fnc_customlog",2];
	
};

