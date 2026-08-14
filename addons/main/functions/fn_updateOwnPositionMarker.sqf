if (!hasInterface) exitWith {};

private _markerName = "cvm_ownPositionMarker";
private _showMarker =
    (missionNamespace getVariable ["cvm_showOwnPosition", true]) &&
    {!(missionNamespace getVariable ["cvm_showVanillaFriendly", true])} &&
    {!is3DEN} &&
    {!isNull player} &&
    {(difficultyOption "mapContentFriendly") > 0};

if (!_showMarker) exitWith {
    if ((markerShape _markerName) != "") then {
        deleteMarkerLocal _markerName;
    };
};

if ((markerShape _markerName) == "") then {
    createMarkerLocal [_markerName, getPosWorldVisual player];
    _markerName setMarkerTypeLocal "mil_triangle";
    _markerName setMarkerSizeLocal [0.8, 0.8];
};

private _markerColor = switch (side player) do {
    case west: {"ColorWEST"};
    case east: {"ColorEAST"};
    case independent: {"ColorGUER"};
    case civilian: {"ColorCIV"};
    default {"ColorWhite"};
};

_markerName setMarkerColorLocal _markerColor;
_markerName setMarkerPosLocal (getPosWorldVisual player);
_markerName setMarkerDirLocal (getDirVisual player);
