/*

	Adamuz Systems
	
	Antidupeo 
	
	POPLife Reborn

*/

sleep 1;

{
	if !(_x isEqualTo player) then {
		if ((backpackContainer player) isEqualTo (backpackContainer _x)) then {
			if (isNull (backpackContainer player)) exitWith {};
			["dupeo", player, "DUPEO MOCHILA", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeBackpack player;
			removeBackpack _x;
			
		};
		if ((vestContainer player) isEqualTo (vestContainer _x)) then {
			if (isNull (vestContainer player)) exitWith {};
			["dupeo", player, "DUPEO CHALECO", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeVest player;
			removeVest _x;
			
		};
		if ((uniformContainer player) isEqualTo (uniformContainer _x)) then {
			if (isNull (uniformContainer player)) exitWith {};
			["dupeo", player, "DUPEO UNIFORME", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeUniform player;
			removeUniform _x;
			
		};               
	};
} forEach playableUnits;

sleep 1;

{
	if !(_x isEqualTo player) then {
		if ((backpackContainer player) isEqualTo (backpackContainer _x)) then {
			if (isNull (backpackContainer player)) exitWith {};
			["dupeo", player, "DUPEO MOCHILA", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeBackpackGlobal player;
			removeBackpackGlobal _x;
			
		};
		if ((vestContainer player) isEqualTo (vestContainer _x)) then {
			if (isNull (vestContainer player)) exitWith {};
			["dupeo", player, "DUPEO CHALECO", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeVest player;
			removeVest _x;
			
		};
		if ((uniformContainer player) isEqualTo (uniformContainer _x)) then {
			if (isNull (uniformContainer player)) exitWith {};
			["dupeo", player, "DUPEO UNIFORME", getplayeruid _x] remoteexec ["ada_fnc_log", 2];
			removeUniform player;
			removeUniform _x;
			
		};               
	};
} forEach playableUnits;