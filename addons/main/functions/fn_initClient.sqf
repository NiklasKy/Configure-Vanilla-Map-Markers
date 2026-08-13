if (!hasInterface) exitWith {};

call cvm_fnc_applyMapIndicatorSettings;

private _existingHandler = missionNamespace getVariable ["cvm_mapEventHandler", -1];
if (_existingHandler >= 0) then {
    removeMissionEventHandler ["Map", _existingHandler];
};

private _mapEventHandler = addMissionEventHandler ["Map", {
    params ["_mapIsOpened"];

    if (!_mapIsOpened) exitWith {};

    call cvm_fnc_applyMapIndicatorSettings;

    [{
        call cvm_fnc_applyMapIndicatorSettings;
    }, []] call CBA_fnc_execNextFrame;
}];

missionNamespace setVariable ["cvm_mapEventHandler", _mapEventHandler];

diag_log "[CVM] Initialized map indicator lifecycle handling.";
