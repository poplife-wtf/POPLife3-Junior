createDialog "electricidad_dialog";

disableSerialization;
_ui = uiNamespace getVariable "electricidad_dialog";

while {!isNil {abierto}} do {
	
	(_ui displayCtrl 9260) ctrlSetText format ["Energia actual: %1%2", round electricidad, "%"];

sleep 1;
};
