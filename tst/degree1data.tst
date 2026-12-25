gap> START_TEST("degree1data");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);

# unloading degree 1 drops the degree-1 data, which is then recomputed
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> Size(IrreducibleSolubleMatrixGroup(1, 5, 1, 2));
2
gap> UnloadAbsolutelyIrreducibleSolubleGroupData(1);
gap> Size(IrreducibleSolubleMatrixGroup(1, 5, 1, 2));
2
gap> UnloadAbsolutelyIrreducibleSolubleGroupData(1);
gap> Size(IrreducibleSolubleMatrixGroup(1, 5, 1, 2));
2

# degree-1 data is listed as loaded
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> LoadAbsolutelyIrreducibleSolubleGroupData(1, 5);
gap> LoadAbsolutelyIrreducibleSolubleGroupData(2, 3);
gap> LoadedAbsolutelyIrreducibleSolubleGroupData();
[ [ 1, [ 5 ] ], [ 2, [ 3 ] ] ]
gap> UnloadAbsolutelyIrreducibleSolubleGroupData(1, 5);
gap> LoadedAbsolutelyIrreducibleSolubleGroupData();
[ [ 2, [ 3 ] ] ]

# the memory needed for degree-1 data does not grow with q
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> mem := TotalMemoryAllocated();;
gap> LoadAbsolutelyIrreducibleSolubleGroupData(1, 2^24);
gap> TotalMemoryAllocated() - mem < 2^24;
true
gap> LoadAbsolutelyIrreducibleSolubleGroupData(1, 5);
gap> LoadedAbsolutelyIrreducibleSolubleGroupData();
[ [ 1, [ 5, 16777216 ] ] ]
gap> UnloadAbsolutelyIrreducibleSolubleGroupData(1, 2^24);
gap> LoadedAbsolutelyIrreducibleSolubleGroupData();
[ [ 1, [ 5 ] ] ]

#
gap> UnloadAbsolutelyIrreducibleSolubleGroupData();
gap> STOP_TEST("degree1data");
