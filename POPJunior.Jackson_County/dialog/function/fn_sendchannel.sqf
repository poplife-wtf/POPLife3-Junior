/*
	File: fn_sendChannel.sqf
	Author: alleskapot & Lifted
	Thanks again for all the help alleskapot!
	Description:
	Ermöglicht senden bzw. die Abfrage des Geschriebenen.

*/

private["_message"];
disableSerialization;

waitUntil {!isnull (findDisplay 9000)};

if ( pop_din < 6000 ) exitWith { hint "No tiene €6000!"; };
//if ( playerSide != civilian ) exitWith { systemChat "Tu dois etre civile!"; }; // Hint if not civilian
if !( life_channel_send ) exitWith { hint "Gracias espere 10 minutos antes de enviar un mensaje diferente!"; }; //Gives Player the Hint to Wait 10 mins
pop_din = pop_din - 6000;

_message = ctrlText 9001;
[6,format ["Anuncio de %1: %2",name player,_message]] remoteexec ["life_fnc_broadcast",-2];
life_channel_send = false;

[] spawn
{
	sleep 600;
	life_channel_send = true;
};