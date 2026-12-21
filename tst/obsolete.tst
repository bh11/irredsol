gap> START_TEST("obsolete");
gap> LoadPackage("irredsol", "", false);
true
gap> level := InfoLevel(InfoWarning);;
gap> SetInfoLevel(InfoWarning, 0);

# ids of absolutely irreducible groups omit the splitting field degree
gap> G := IrreducibleSolubleMatrixGroup(2, 3, 1, 2);;
gap> IdAbsolutelyIrreducibleSolubleMatrixGroup(G);
[ 2, 3, 2 ]
gap> RecognitionAbsolutelyIrreducibleSolubleMatrixGroup(G, false, false).id;
[ 2, 3, 2 ]
gap> RecognitionAbsolutelyIrreducibleSolubleMatrixGroupNC(G, false, false).id;
[ 2, 3, 2 ]

#
gap> SetInfoLevel(InfoWarning, level);
gap> STOP_TEST("obsolete");
