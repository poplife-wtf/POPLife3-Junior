/*
	File: fn_radar.sqf
	Author: Silly Aussie kid named Jaydon
	
	Description:
	Looks like weird but radar?
*/
if(playerSide != west) exitWith {};
private ["_speed","_vehicle"];
_vehicle = cursorTarget;
_speed = round speed _vehicle;
_coches = ["pop_cherokee_ATGC","pop_ford_mondeo_atgc1","pop_bmw_1200_rt_atgc_atgc","pop_alfa_romeo_159_atgc1","pop_jeep_grand_cherokee_atgc1","pop_mitsubishi_asx_atgc","pop_mitsubishi_montero_atgc1","pop_nissan_pathfinder_atgc","pop_nissan_qashqai_atgc1","pop_opel_insignia_atgc1","pop_peugeot_407_atgc1","pop_toyota_camry_atgc1","pop_toyota_prado_atgc","pop_mercedes_sprinter_corta_atgc1","pop_mercedes_benz_vito_atgc1","pop_yamaha_xt660r_cnp_atgc"];

if((_vehicle isKindOf "Car") && (((currentWeapon player) isEqualto "cl_speedgun") OR ((typeof vehicle player) in _coches))) then
{
	hint parseText format ["<t color='#ffffff'><t size='2'><t align='center'>Radar<br/><t color='#FF0000'><t align='center'><t size='1'>Velocidad del Vehiculo %1 km/h",round  _speed];
};