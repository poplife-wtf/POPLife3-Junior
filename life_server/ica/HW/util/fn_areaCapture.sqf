#include "..\..\script_macros.hpp"
private["_gangNum","_gName","_group","_area","_nil","_pos","_xname","_text","_action","_cpRate","_cP","_nearUnits","_areaContested","_progressBar","_title","_titleText","_ui"];

_area = getpos player nearestObject "Flag_Red_F";
_group = _area getVariable ["gangOwner",grpNull];
_xname = ""; 
_nearUnits = _area nearEntities ["Man",200];
_areaContested = false; 
_coor = mapgridposition _area;
if ((player distance _area) > 10) exitWith { hint "Debes de estar mas cerca para capturar la zona!"; }; //too far away

/*
#########################################
#       The Police Capture System       #
#########################################
*/

if (playerside isEqualTo west) exitWith {

//inform the server the police are trying to capture it.

[10,"Liberacion de Zona",[1,0,0,1],2,(format ["La Policia esta intentando liberar una zona - %1",_coor]),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",-2];

//set the cp rate
if (!isNull _group) then {
    _cpRate = 0.0045;
} else {
    _cpRate = 0.0075;
};

//Police officer checks
{
        
    //check for other members of same side
    if ((isPlayer _x) && (_x != player) && (side _x == west)) then {
        _areaContested = false;
    };

    //checks for Rebeldes
    if ((isPlayer _x) && (_x != player) && (side _x == civilian)) then {
        _areaContested = true;
        _xname = "Rebeldes";
    };

    //closes the capture
    if (_areaContested && _xname isEqualTo "Rebeldes") then {
        hint "Los Rebeldes estan cerca!\n Quitatelos de encima primero!";
    };

} forEach _nearUnits;

//exit if contested
if (_areaContested) exitWith {};

//Setup our progress bar.
disableSerialization;
_title = "Liberando zona...";
5 cutRsc ["life_progress","PLAIN"];
_ui = uiNamespace getVariable "life_progress";
_progressBar = _ui displayCtrl 38201;
_titleText = _ui displayCtrl 38202;
_titleText ctrlSetText format["%2 (1%1)...","%",_title];
_progressBar progressSetPosition 0.01;
_cP = 0.01;

if (!(_areaContested)) then {
    for "_i" from 0 to 1 step 0 do {
        sleep 3; //police capture time * 100
        _cP = _cP + _cpRate;
        _progressBar progressSetPosition _cP;
        _titleText ctrlSetText format["%3 (%1%2)...",round(_cP * 100),"%",_title];

        //sets the area to incapture
        _area setVariable ["inCapture",true,true];

        //interuption checks
        if (_cP >= 1 || !alive player) exitWith {_area setVariable ["inCapture",false,true];};
        if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];}; //how far they can go from the hideout while capturing
        if (_areaContested) exitWith {hint "Area contestada";}; //Future testing
        if (life_istazed) exitWith {_area setVariable ["inCapture",false,true];}; //Tazed
        //if (life_isknocked) exitWith {_area setVariable ["inCapture",false,true];}; //Knocked
        if (life_interrupted) exitWith {_area setVariable ["inCapture",false,true];}; //interupted
    };
          if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];}; //how far they can go from the hideout while capturing
};

//Kill the UI display and check for various states
5 cutText ["","PLAIN"];
        if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];}; //how far they can go from the hideout while capturing
if (!alive player || life_istazed) exitWith {life_action_inUse = false;_area setVariable ["inCapture",false,true];}; //knocked out or tazed revert state
if (player getVariable["restrained",false]) exitWith {life_action_inUse = false;_area setVariable ["inCapture",false,true];}; //restrained revert state
if (life_interrupted) exitWith {life_interrupted = false; titleText[localize "STR_GNOTF_CaptureCancel","PLAIN"]; life_action_inUse = false;_area setVariable ["inCapture",false,true];}; //interupted revert state
life_action_inUse = false;
titleText[localize "STR_GNOTF_CapturedArea","PLAIN"];

//marker system
_gangNum = _area getVariable ["gangNum", ""];

_gName = group player getVariable "gang_name";
_pText = format["Zona neutralizada"];

if (_gangNum == "Gang_Area_1") then {
    "gang_cap_1" setMarkerText _pText;
};

if (_gangNum == "Gang_Area_2") then {
    "gang_cap_2" setMarkerText _pText;
};

if (_gangNum == "Gang_Area_3") then {
    "gang_cap_3" setMarkerText _pText;
};

_area setVariable ["inCapture",false,true];
_area setVariable ["gangOwner",group player,true];

};

/*
#############################################
#       End Of Police Capture System        #
#############################################
*/

/*
#########################################
#       The Rebel Capture System        #
#########################################
*/

_area = getpos player nearestObject "Flag_Red_F"; //finds the flag
_group = _area getVariable ["gangOwner",grpNull]; //gets the ownerr of the flag
_xname = ""; //setup for popo name
_nearUnits = _area nearEntities ["Man",200]; //searches area for players
if (isNil {group player getVariable "gang_name"}) exitWith { hint "Necesitas estar en una mafia para capturar la zona!"; }; //not in a gang
if (call mafia <= 0 && call terrorista <= 0) exitWith {hint "Necesitas estar en una mafia o tener un grupo terrorista para poder capturar esta zona"}; 
if (_group isEqualTo group player) exitWith { hint "Tu Mafia ya controla esta zona"; }; //already own it
if ((_area getVariable ["inCapture",FALSE])) exitWith {hint "Solo una persona puede capturar la zona a la vez!"; }; //stops 2 people capturing at the same time


if (!isNull _group) then {

_gangName = _group getVariable ["gang_name",""]; //gets the gang name

    //check if they want to capture someones elses area
    _action = [
        format[localize "STR_GNOTF_AlreadygangControlled",_gangName],
        localize "STR_Gang_captuerr",
        localize "STR_Global_Yes",
        localize "STR_Global_No"
    ] call BIS_fnc_guiMessage;

    _cpRate = 0.0045;
} else {
    _cpRate = 0.0075;
};

//check if area is contested
{

    //check for other members of same gang
    if ((isPlayer _x) && (_x != player) && (side _x == civilian) && (group _x == group player)) then {
        _areaContested = false;
    };

    //check for other Rebeldes
    if ((isPlayer _x) && (_x != player) && (side _x == civilian) && (!(group _x == group player))) then {
        _areaContested = true;
    };

    //checks for cops
    if ((isPlayer _x) && (_x != player) && (side _x == west)) then {
        _areaContested = true;
        _xname = "Policia";
    };

    //closes the capture
    if (_areaContested) exitWith {
        if (_xname isEqualTo "Policia") then {
            hint "La policia esta cerca! \n Quitatelos de encima primero!";
        } else {
            hint "Otra mafia esta cerca! \n Quitatelos de encima primero!";
        };
    };

} forEach _nearUnits;
   
//exit if contested 
if (_areaContested) exitWith {};

[10,"Conquista de Zona",[1,0,0,1],2,(format ["%1 --- Estan empezando a conquistar una zona - %2",(group player) getVariable "gang_name",_coor]),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",-2];

_gName = group player getVariable "gang_name";
_Text = format["Zona en Conflito Por :  %1",_gName];

if (_gangNum == "Gang_Area_1") then {
    "gang_cap_1" setMarkerText _text;
};

if (_gangNum == "Gang_Area_2") then {
    "gang_cap_2" setMarkerText _text;
};

if (_gangNum == "Gang_Area_3") then {
    "gang_cap_3" setMarkerText _text;
};

//Setup our progress bar.
disableSerialization;
_title = "Capturando zona...";
5 cutRsc ["life_progress","PLAIN"];
_ui = uiNamespace getVariable "life_progress";
_progressBar = _ui displayCtrl 38201;
_titleText = _ui displayCtrl 38202;
_titleText ctrlSetText format["%2 (1%1)...","%",_title];
_progressBar progressSetPosition 0.01;
_cP = 0.01;
player setVariable ["capturandozona",true, true];
if (!(_areaContested)) then {
    for "_i" from 0 to 1 step 0 do {
        sleep  3; //rebel capture time * 100
        _cP = _cP + _cpRate;
        _progressBar progressSetPosition _cP;
        _titleText ctrlSetText format["%3 (%1%2)...",round(_cP * 100),"%",_title];

        //sets the area to incapture
        _area setVariable ["inCapture",true,true];

        //interuption checks
		if (isNull player) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];};
        if (_cP >= 1 || !alive player) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];};
        if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //how far they can go from the hideout while capturing
        if (_areaContested) exitWith {hint "Area impugnada";player setVariable ["capturandozona",false, true];};
        if (life_istazed) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //Tazed
        //if (life_isknocked) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //Knocked
        if (life_interrupted) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //interupted
		if !(vehicle player == player) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];hint "Progreso cancelado . Eres un poco tramposo ¿Que sentido tiene hacer esto asi?"};
    };
    if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //how far they can go from the hideout while capturing
};

//Kill the UI display and check for various states
5 cutText ["","PLAIN"];
if (player distance _area > 100) exitWith {_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //how far they can go from the hideout while capturing
if (!alive player || life_istazed || !(vehicle player == player) || isNull player) exitWith {life_action_inUse = false;_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //knocked out or tazed revert state
if (player getVariable["restrained",false]) exitWith {life_action_inUse = false;_area setVariable ["inCapture",false,true];player setVariable ["capturandozona",false, true];}; //restrained revert state
if (life_interrupted) exitWith {life_interrupted = false;player setVariable ["capturandozona",false, true]; titleText[localize "STR_GNOTF_CaptureCancel","PLAIN"]; life_action_inUse = false;_area setVariable ["inCapture",false,true];}; //interupted revert state
life_action_inUse = false;

titleText[localize "STR_GNOTF_CapturedArea","PLAIN"];

//marker system
_gangNum = _area getVariable ["gangNum", ""];

_gName = group player getVariable "gang_name";
_Text = format["Zona controlada por  %1",_gName];

if (_gangNum == "Gang_Area_1") then {
    "gang_cap_1" setMarkerText _text;
};

if (_gangNum == "Gang_Area_2") then {
    "gang_cap_2" setMarkerText _text;
};

if (_gangNum == "Gang_Area_3") then {
    "gang_cap_3" setMarkerText _text;
};

[10,"Conquista de Zona",[1,0,0,1],2,(format ["%1 --- Han conquistado una zona - %2",(group player) getVariable "gang_name",_coor]),[1,1,1,1],1.5] remoteexec ["ica_fnc_anuncio",-2];

_area setVariable ["inCapture",false,true];
_area setVariable ["gangOwner",group player,true];


/*
#############################################
#       End Of The Rebel Capture System     #
#############################################