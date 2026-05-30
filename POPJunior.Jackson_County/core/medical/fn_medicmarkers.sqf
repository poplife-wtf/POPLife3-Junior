/*
	File: fn_medicMarkers.sqf
	Author: Bryan "Tonic" Boardwine

	Description:
	Marks downed players on the map when it's open.
	_name = name player;
	((!isNil "_name") && ((animationstate player)== "ainjPpneMstpSnonWnonDnon") && alive player);
*/
private["_markers","_units","_incons"];
_markers = [];
_units = [];
_incons = [];
_markers1 = [];

sleep 0.25;
if(visibleMap) then {
	{
		_name = _x getVariable "name";
		_down = _x getVariable ["Revive",false];
		if(!isNil "_name" && !_down) then {
			_units pushBack _x;
		};
	} foreach allDeadMen;
	{
		_name = name _x;
		if ((!isNil "_name") && (((animationstate _x) == "ainjPpneMstpSnonWnonDnon") or ((animationstate _x) == "amovppnemstpsnonwnondnon_injured")) && alive _x) then {
			_incons pushBack _x;
		};
	} foreach allplayers;

	//Loop through and create markers.
	{
		_marker = createMarkerLocal [format["%1_dead_marker",_x],visiblePosition _x];
		_marker setMarkerColorLocal "ColorRed";
		_marker setMarkerTypeLocal "loc_Hospital";
		_marker setMarkerTextLocal format["%1",(_x getVariable["name","Unknown Player"])];
		_marker setMarkerSizeLocal [2, 2];
		_markers pushBack _marker;
	} foreach _units;
	{
		_marker = createMarkerLocal [format["%1_dead_marker",_x],visiblePosition _x];
		_marker setMarkerColorLocal "ColorYellow";
		_marker setMarkerTypeLocal "loc_Hospital";
		_marker setMarkerTextLocal format["%1",name _x];
		_marker setMarkerSizeLocal [2, 2];
		_markers pushBack _marker;
	} foreach _incons;


	_medicos = [];
	{if(side _x == independent) then {_medicos pushBack _x;}} foreach playableUnits; //Fetch list of cops / blufor

	//Create markers
	{
		_marker = createMarkerLocal [format["%1_marker",_x],visiblePosition _x];
		_marker setMarkerColorLocal "ColorYellow";
		_marker setMarkerTypeLocal "Mil_dot";
		_marker setMarkerTextLocal format["%1", _x getVariable["realname",name _x]];
		
		_markers1 pushBack [_marker,_x];
	} foreach _medicos;
	
		while {visibleMap} do
	{
		{
			private["_marker","_unit"];
			_marker = _x select 0;
			_unit = _x select 1;

			if(!isNil "_unit") then
			{
				if ("ItemGPS" in assignedItems _unit) then
				{
					_marker setMarkerPosLocal (visiblePosition _unit);
				};
			};

		} foreach _markers1;
		if(!visibleMap) exitWith {};
		sleep 0.02;
	};
	//waitUntil {!visibleMap};
	{deleteMarkerLocal (_x select 0);} foreach _markers;
	{deleteMarkerLocal (_x select 0);} foreach _markers1;
	_markers = [];
	_units = [];
	_incons = [];
	_markers1 = [];
};
