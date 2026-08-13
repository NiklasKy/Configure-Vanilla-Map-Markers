class CfgPatches {
    class cvm_main {
        name = "Configure Vanilla Map Markers";
        author = "[GRP9] Niklas Ky";
        requiredVersion = 2.18;
        requiredAddons[] = {"cba_settings"};
        units[] = {};
        weapons[] = {};
        version = 1.0;
        versionStr = "1.0.1";
        versionAr[] = {1, 0, 1};
    };
};

class CfgFunctions {
    class cvm {
        tag = "cvm";

        class main {
            file = "\z\cvm\addons\main\functions";

            class applyMapIndicatorSettings {};
            class initClient {};
        };
    };
};

class Extended_PreInit_EventHandlers {
    class cvm_main {
        init = "call compile preprocessFileLineNumbers '\z\cvm\addons\main\XEH_preInit.sqf'";
    };
};

class Extended_PostInit_EventHandlers {
    class cvm_main {
        clientInit = "call cvm_fnc_initClient";
    };
};
