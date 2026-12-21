gap> START_TEST("datafiles");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);
gap> UnloadAbsolutelyIrreducibleSolubleGroupFingerprints();

# missing files give false without a warning, and leave nothing behind
gap> IsAvailableIrreducibleSolubleGroupData(30, 2);
false
gap> TryLoadAbsolutelyIrreducibleSolubleGroupData(30, 2);
false
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupFingerprintIndex(30, 2);
false
gap> TryLoadAbsolutelyIrreducibleSolubleGroupFingerprintData(2, 3, 99);
false
gap> LoadedAbsolutelyIrreducibleSolubleGroupFingerprints();
[  ]
gap> UnloadAbsolutelyIrreducibleSolubleGroupFingerprints();

# checking availability loads nothing
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> IsAvailableIrreducibleSolubleGroupData(4, 3);
true
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupData(1, 5);
true
gap> LoadedAbsolutelyIrreducibleSolubleGroupData();
[  ]
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupFingerprintIndex(2, 3);
true
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupFingerprintData(2, 3, 1);
true
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupFingerprintData(2, 3, 99);
false
gap> LoadedAbsolutelyIrreducibleSolubleGroupFingerprints();
[  ]
gap> IRREDSOL_DATA.FP_INDEX;
[  ]

#
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> STOP_TEST("datafiles");
