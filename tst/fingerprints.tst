gap> START_TEST("fingerprints");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);

# degree 1 needs no fingerprints
gap> UnloadAbsolutelyIrreducibleSolubleGroupFingerprints();
gap> IsAvailableAbsolutelyIrreducibleSolubleGroupFingerprintData(1, 5, 1);
true
gap> LoadAbsolutelyIrreducibleSolubleGroupFingerprints(1, 5);
gap> LoadedAbsolutelyIrreducibleSolubleGroupFingerprints();
[  ]

# fingerprint data can be loaded before the index
gap> LoadAbsolutelyIrreducibleSolubleGroupFingerprintData(2, 3, 1);
gap> LoadedAbsolutelyIrreducibleSolubleGroupFingerprints();
[ [ 2, [ 3 ] ] ]

#
gap> UnloadAbsolutelyIrreducibleSolubleGroupFingerprints();
gap> STOP_TEST("fingerprints");
