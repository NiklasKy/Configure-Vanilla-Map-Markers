private _category = ["Configure Vanilla Map Markers", "Vanilla Map Indicators"];
private _applySettings = {
    call cvm_fnc_applyMapIndicatorSettings;
};

[
    "cvm_showVanillaFriendly",
    "CHECKBOX",
    [
        "Show vanilla friendly map indicators",
        "Shows friendly-unit indicators from Arma's vanilla map indicator layer on all map displays."
    ],
    _category,
    true,
    false,
    _applySettings
] call CBA_fnc_addSetting;

[
    "cvm_showOwnPosition",
    "CHECKBOX",
    [
        "Show own position",
        "Shows a local marker for your own position while vanilla friendly indicators are hidden. Server difficulty restrictions remain respected."
    ],
    _category,
    true,
    false,
    _applySettings
] call CBA_fnc_addSetting;

[
    "cvm_showVanillaEnemy",
    "CHECKBOX",
    [
        "Show vanilla enemy map indicators",
        "Shows detected-enemy indicators from Arma's vanilla map indicator layer on all map displays."
    ],
    _category,
    true,
    false,
    _applySettings
] call CBA_fnc_addSetting;

[
    "cvm_showVanillaMines",
    "CHECKBOX",
    [
        "Show vanilla mine map indicators",
        "Shows detected-mine indicators from Arma's vanilla map indicator layer on all map displays."
    ],
    _category,
    true,
    false,
    _applySettings
] call CBA_fnc_addSetting;

[
    "cvm_showVanillaPing",
    "CHECKBOX",
    [
        "Show vanilla tactical pings",
        "Shows tactical-ping indicators from Arma's vanilla map indicator layer on all map displays."
    ],
    _category,
    true,
    false,
    _applySettings
] call CBA_fnc_addSetting;

diag_log "[CVM] Registered CBA map indicator settings.";
