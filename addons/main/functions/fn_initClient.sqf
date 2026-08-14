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

private _existingPositionHandler = uiNamespace getVariable ["cvm_ownPositionPfh", -1];
if (_existingPositionHandler >= 0) then {
    [_existingPositionHandler] call CBA_fnc_removePerFrameHandler;
};

private _positionHandler = [{
    call cvm_fnc_updateOwnPositionMarker;
}, 0.1] call CBA_fnc_addPerFrameHandler;

uiNamespace setVariable ["cvm_ownPositionPfh", _positionHandler];

diag_log "[CVM] Initialized map indicator lifecycle handling.";
