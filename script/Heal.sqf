params ["_unit"];

// Safety check
if (isNull _unit) exitWith {};

// Heal the unit completely using ACE
[objNull, _unit] call ace_medical_treatment_fnc_fullHeal;
hint "You have been healed!";