if (!hasInterface) exitWith {};

private _markerName = "cvm_ownPositionMarker";
private _highlightMarkerName = "cvm_ownPositionHighlight";
private _showMarker =
    (missionNamespace getVariable ["cvm_showOwnPosition", true]) &&
    {!(missionNamespace getVariable ["cvm_showVanillaFriendly", true])} &&
    {!is3DEN} &&
    {!isNull player} &&
    {(difficultyOption "mapContentFriendly") > 0};

if (!_showMarker) exitWith {
    if ((markerShape _highlightMarkerName) != "") then {
        deleteMarkerLocal _highlightMarkerName;
    };

    if ((markerShape _markerName) != "") then {
        deleteMarkerLocal _markerName;
    };
};

private _playerPosition = getPosWorldVisual player;

if ((markerShape _highlightMarkerName) == "") then {
    createMarkerLocal [_highlightMarkerName, _playerPosition];
    _highlightMarkerName setMarkerTypeLocal "Select";
    _highlightMarkerName setMarkerSizeLocal [1, 1];
};

if ((markerShape _markerName) == "") then {
    createMarkerLocal [_markerName, _playerPosition];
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
_highlightMarkerName setMarkerPosLocal _playerPosition;
_markerName setMarkerPosLocal _playerPosition;
_markerName setMarkerDirLocal (getDirVisual player);
