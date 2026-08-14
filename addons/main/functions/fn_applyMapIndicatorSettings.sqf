if (!hasInterface) exitWith {};

disableMapIndicators [
    !(missionNamespace getVariable ["cvm_showVanillaFriendly", true]),
    !(missionNamespace getVariable ["cvm_showVanillaEnemy", true]),
    !(missionNamespace getVariable ["cvm_showVanillaMines", true]),
    !(missionNamespace getVariable ["cvm_showVanillaPing", true])
];

call cvm_fnc_updateOwnPositionMarker;
