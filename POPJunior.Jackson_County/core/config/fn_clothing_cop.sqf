#include <macro.h>
/*
	File: fn_clothing_cop.sqf
	Author: Bryan "Tonic" Boardwine

	Description:
	Master config file for Cop clothing store.
*/
private["_filter","_ret"];
_filter = [_this,0,0,[0]] call BIS_fnc_param;
//Classname, Custom Display name (use nil for Cfg-<DisplayName, price

//Shop Title Name
ctrlSetText[3103,"Departamento Policial - PoPLife"];

_ret = [];
switch (_filter) do
{
	//Uniforms
	case 0:
    {
		_ret set[count _ret,["","----- CNP -----",0]];
		_ret set[count _ret,["CNP_MUJER","Uniforme de Mujer",500]];
		_ret set[count _ret,["CNP_Pop","Uniforme de Agente",500]];
		_ret set[count _ret,["CNP2_Pop","Uniforme de Oficial",500]];
		_ret set[count _ret,["CNP3_Pop","Uniforme de Mando",500]];
		_ret set[count _ret,["UPR_Pop","Uniforme de UPR",500]];
		_ret set[count _ret,["","----- GC -----",0]];
		_ret set[count _ret,["GC_MUJER","Uniforme de Mujer",500]];
		_ret set[count _ret,["GC_Pop","Uniforme de Agente",500]];
		_ret set[count _ret,["GC2_Pop","Uniforme de Oficial",500]];
		_ret set[count _ret,["GC3_Pop","Uniforme de Mando",500]];
		_ret set[count _ret,["GCT_Pop","Uniforme de Tráfico",500]];
		_ret set[count _ret,["GRS_Pop","Uniforme de GRS",500]];
		_ret set[count _ret,["","----- Otros -----",0]];
		_ret set[count _ret,["U_B_HeliPilotCoveralls","Uniforme de Piloto",500]];
		_ret set[count _ret,["U_B_Wetsuit","Uniforme de Buzo",1000]];
		
        if(__GETC__(life_coplevel) > 6) then
        {
			_ret set[count _ret,["GEO_Pop","Uniforme de GEO",1000]];
			_ret set[count _ret,["UEI_Pop","Uniforme de UEI",1000]];
        };

    };

	//Hats
	case 1:
	{
			_ret set[count _ret,["","----- CNP -----",0]];
			_ret set[count _ret,["GORRA_CNP","Gorra de Agente",300]];
			_ret set[count _ret,["BOINA_CNP","Boina de Mando",300]];
			_ret set[count _ret,["BOINA_CNP3","Boina de SubCapitán",300]];
			_ret set[count _ret,["BOINA_CNP2","Boina de Capitán",300]];
			_ret set[count _ret,["H_Beret_blk_POLICE","Boina de UPR",300]];
			_ret set[count _ret,["H_RacingHelmet_1_black_F","Casco de Moto",300]];	
			_ret set[count _ret,["","----- GC -----",0]];
			_ret set[count _ret,["GORRA_GC","Gorra de Agente",300]];
			_ret set[count _ret,["POP_tricornio","Tricornio de Mando",400]];
			_ret set[count _ret,["BOINA_GC2","Boina de SubCapitán",300]];
			_ret set[count _ret,["BOINA_GC","Boina de Capitán",300]];
			_ret set[count _ret,["H_Beret_blk_POLICE","Boina de GRS",300]];
			_ret set[count _ret,["H_RacingHelmet_1_green_F","Casco de Moto",300]];
			_ret set[count _ret,["","----- Otros -----",0]];
			_ret set[count _ret,["H_PilotHelmetHeli_B","Casco de Piloto",300]];
		
		if(__GETC__(life_coplevel) > 6) then
        	{
        	_ret set[count _ret,["CASCO_GEO","Casco de GEO",300]];
			_ret set[count _ret,["CASCO_GEO2","Casco de UEI",300]];
		};


	};

	//Glasses
	case 2:
	{
		_ret =
		[
			["G_Shades_Black",nil,100],
			["G_Shades_Blue",nil,100],
			["G_Sport_Blackred",nil,100],
			["TRYK_kio_balaclava_BLK",nil,100],
			["G_Sport_Checkered",nil,100],
			["G_Sport_Blackyellow",nil,100],
			["G_Sport_BlackWhite",nil,100],
			["G_Aviator",nil,100],
			["G_Squares",nil,100],
			["G_Lowprofile",nil,100],
			["G_Balaclava_blk",nil,100],
			["G_Combat",nil,100],
			["G_Diving",nil,100],
			["G_EWK_Cigar1", "Puro",100 * Desc],
			["G_EWK_Cig1", "Cigarrillo",100 * Desc],
			["G_EWK_Cig2", "Cigarrillo Quemado 1",100 * Desc],
			["G_EWK_Cig3", "Cigarrillo Consumido",100 * Desc],
			["G_EWK_Cig6", "Cigarrillo Quemado Encendido",100 * Desc],
			["G_EWK_Cig4", "Cigarrillo Encendido",100 * Desc],
			["SFG_Tac_ChopsB", "Barba Corta Rubia",100 * Desc],
			["SFG_Tac_ChopsD", "Barba Corta Castaña",100 * Desc],
			["SFG_Tac_ChopsO", "Barba Corta Canosa",100 * Desc],
			["SFG_Tac_smallBeardD", "Barba Mediana Castaña",100 * Desc],
			["SFG_Tac_BeardD", "Barba Larga Castaña",100 * Desc],
			["SFG_Tac_chinlessbD", "Barba & Bigote Castaño",100 * Desc],
			["SFG_Tac_moustacheD", "Bigote Castaño",100 * Desc],
			["TRYK_Beard_BK", "Barba & Perilla Negra Corta",100 * Desc],
			["TRYK_Beard", "Barba & Perilla Castaña 1 Corta",100 * Desc],
			["TRYK_Beard_BK3", "Barba & Perilla Negra Larga",100 * Desc],
			["TRYK_Beard3", "Barba & Perilla Castaña 1 Larga",100 * Desc],
			["TRYK_Beard_BW3", "Barba & Perilla Castaña 2 Larga",100 * Desc],
			["TRYK_Beard_Gr3", "Barba & Perilla Larga",100 * Desc]			
		];
	};

	//Vest
	case 3:
	{
		_ret set[count _ret,["","----- CNP -----",0]];
		_ret set[count _ret,["CNP_BELT","Cinturón de Agente",100]];
		_ret set[count _ret,["CNP_CHALECO","Chaleco de Oficial",1000]];
		_ret set[count _ret,["GEO_CHALECO","Chaleco de Mando",1000]];
		_ret set[count _ret,["CNP_CHALECO2","Chaleco de UPR",1000]];
		_ret set[count _ret,["","----- GC -----",0]];
		_ret set[count _ret,["CNP_BELT","Cinturón de Agente",1000]];
		_ret set[count _ret,["GC_CHALECO","Chaleco de Oficial",1000]];
		_ret set[count _ret,["UEI_CHALECO","Chaleco de Mando",1000]];
		_ret set[count _ret,["pop_chaleco_gcreflectante","Chaleco de Tráfico",1000]];
		_ret set[count _ret,["","----- Otros -----",0]];
		_ret set[count _ret,["V_RebreatherB","Respirador",2000]];
		if(__GETC__(life_coplevel) > 5) then
        	{
			_ret set[count _ret,["pop_chaleco_pocient2","Chaleco de UDEV",1000]];
			_ret set[count _ret,["pop_chaleco_polcient","Chaleco de Científica",1000]];
		};
		if(__GETC__(life_coplevel) > 6) then
        	{
			_ret set[count _ret,["GEO_CHALECO","Chaleco de GEO",1000]];
			_ret set[count _ret,["UEI_CHALECO","Chaleco de UEI",1000]];
		};
	};

	//Backpacks
	case 4:
	{
		_ret =
		[
			["B_Parachute","Paracaidas",3000],
			["mochila_mediana","Mochila Mediana",1000]
		];
	};
};

_ret;