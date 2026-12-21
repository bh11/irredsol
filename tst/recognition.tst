gap> START_TEST("recognition");

# wantgroup and wantiso are optional
gap> G := IrreducibleSolubleMatrixGroup(2, 3, 1, 2);;
gap> RecognitionIrreducibleSolubleMatrixGroup(G, false).id;
[ 2, 3, 1, 2 ]

#
gap> STOP_TEST("recognition");
