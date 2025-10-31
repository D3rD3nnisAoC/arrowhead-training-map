// ===========================================================
// Safe Vehicle Spawn Script (Mark1 - Mark4)
// Checks Mark1 -> Mark2 -> Mark3 -> Mark4
// Spawns at the first free one
// For cars only
// ===========================================================

/*
Usage:
Place four markers named Mark1, Mark2, Mark3, Mark4 in the editor.
Put this on your sign:
this addAction ["<t color='#FFFF00'>Spawn Vehicles</t>", "Spawn_Multiple_Vehicles.sqf"];
*/

private _vehicleList = [
    ["J79 Transport", "Arlit_TOYOTA_LC_HZJ79"],
    ["J79 Supply", "Arlit_TOYOTA_LC_HZJ79_Logi"],
    ["J79 M2", "Arlit_TOYOTA_LC_HZJ79_M2"],
    ["J79 M240", "Arlit_TOYOTA_LC_HZJ79_M240"],
    ["J79 Command", "Arlit_TOYOTA_LC_HZJ79"],
    ["G63 AMG Noir Full Black", "Aka_G63_b_civ_noir"],
    ["MTVR Fuel", "UK3CB_MDF_B_MTVR_Refuel"],
    ["MTR Ammo", "UK3CB_MDF_B_MTVR_Reammo"],
    ["MTR Repair", "UK3CB_MDF_B_MTVR_Repair"]
];

// Global safety flag to avoid overlapping spawns
if (isNil "spawnInProgress") then { spawnInProgress = false; };

private _sign = _this select 0;
private _actionId = _this select 2;
_sign removeAction _actionId;

// Check markers
private _markerList = ["Mark_1", "Mark_2", "Mark_3", "Mark_4", "Mark_5", "Mark_6"];
private _safeRadius = 8; // meters

{
    private _vehName = _x select 0;
    private _vehClass = _x select 1;

    _sign addAction [
        format ["<t color='#FFFF00'>Spawn %1</t>", _vehName],
        {
            params ["_target", "_caller", "_id", "_args"];
            private _vehClass = _args select 0;
            private _vehName  = _args select 1;
            private _markers  = _args select 2;
            private _radius   = _args select 3;

            // Prevent double spawn clicks
            if (spawnInProgress) exitWith { hint "Please wait, spawning in progress..."; };
            spawnInProgress = true;

            private _chosenMarker = "";
            private _chosenPos = [0,0,0];

            // Find first free marker (Mark1 -> Mark4)
            {
                private _pos = getMarkerPos _x;
                private _near = nearestObjects [_pos, ["Car"], _radius];
                _near = _near select { alive _x };
                if ((count _near) == 0) exitWith {
                    _chosenMarker = _x;
                    _chosenPos = _pos;
                };
            } forEach _markers;

            // No free marker found
            if (_chosenMarker == "") exitWith {
                spawnInProgress = false;
                hint "⚠️ All spawn points are occupied!";
            };

            // Safe spawn placement
            private _dir = markerDir _chosenMarker;
            private _veh = _vehClass createVehicle [0,0,0];
            _veh setDir _dir;
            _veh setVehiclePosition [_chosenPos, [], 0, "CAN_COLLIDE"];
            _veh setVectorUp surfaceNormal _chosenPos;

            hint format ["✅ %1 spawned at %2", _vehName, _chosenMarker];
            spawnInProgress = false;
        },
        [_vehClass, _vehName, _markerList, _safeRadius]
    ];
} forEach _vehicleList;
