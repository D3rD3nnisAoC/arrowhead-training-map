private _markerName = _this select 3;
private _markerPos = getMarkerPos _markerName;
private _sign = _this select 0;
private _actionId = _this select 2;
_sign removeAction _actionId;
if(isNil "MedBuddy_1") then {MedBuddy_1 = objNull};
if(isNil "_groupAlpha") then {private _groupAlpha = objNull};
private _damageList = ["Light", "Medium", "Serious"];
private _bodyParts = ["head","body","leftarm", "rightarm", "leftleg", "rightleg"];
{
    
    _sign addAction[
        format ["<t color='#FFFF00'>%1</t>", _x],
        {
            params ["_target", "_caller", "_id", "_args"];
            private _markerPos = _args select 0;
            private _groupAlpha = _args select 1;
            private _damageType = _args select 2;
            private _dList = _args select 3;
            private _damagePart = _args select 4;
            private _damagevalue1 = round(random [0.8, 0.9, 1]);
            private _bodypart1 = (_damagePart select floor(random 5.1));
            private _damagetype1 = (_damageTypes select floor(random 5.1));
            private _damagevalue2 = round(random [0.8, 0.9, 1]);
            private _bodypart2 = (_damagePart select floor(random 5.1));
            private _damagetype2 = (_damageTypes select floor(random 5.1));
            private _damagevalue3 = round(random [0.8, 0.9, 1]);
            private _bodypart3 = (_damagePart select floor(random 5.1));
            private _damagetype3 = (_damageTypes select floor(random 5.1));
            private _damagevalue4 = round(random [0.8, 0.9, 1]);
            private _bodypart4 = (_damagePart select floor(random 5.1));
            private _damagetype4 = (_damageTypes select floor(random 5.1));
             if (!isNull _groupAlpha && !isNil "_groupAlpha") then
            {
	            deleteGroup _groupAlpha
            };
            private _groupAlpha = createGroup [west, true];
            if (!isNull MedBuddy_1) then
            {
	            deleteVehicle MedBuddy_1;
	            MedBuddy_1 = objNull;
            };
            "rhsusf_army_ucp_rifleman" createUnit [_markerPos, _groupAlpha, "MedBuddy_1 = this"];
            sleep 1;
            if(_damageType == (_dList select 0)) then {
            hint "Spawned light injured.";
            [MedBuddy_1, 100, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            };
            if(_damageType == (_dList select 1)) then {
            hint "Spawned medium injured.";
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue1, _bodypart1] call ace_medical_fnc_addDamageToUnit;

            [MedBuddy_1, _damagevalue2, _bodypart2] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue2, _bodypart2] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue2, _bodypart2] call ace_medical_fnc_addDamageToUnit;
            [MedBuddy_1, _damagevalue2, _bodypart2] call ace_medical_fnc_addDamageToUnit;
            };
            if(_damageType == (_dList select 2)) then {hint "Ez Serious";};
        },[_markerPos, _groupAlpha, _x, _damageList, _bodyParts]];  
} forEach _damageList;
// [MedBuddy_1, 0.8, "leg_r", "bullet"] call ace_medical_fnc_addDamageToUnit;