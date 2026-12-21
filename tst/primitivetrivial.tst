gap> START_TEST("primitivetrivial");
gap> LoadPackage("irredsol", "", false);
true

# point stabilisers of primitive groups may be trivial
gap> H := IrreducibleMatrixGroupPrimitiveSolubleGroup(CyclicGroup(3));;
gap> [DegreeOfMatrixGroup(H), FieldOfMatrixGroup(H), Size(H)];
[ 1, GF(3), 1 ]
gap> IsIrreducibleMatrixGroup(H);
true
gap> Size(PrimitivePermGroupIrreducibleMatrixGroup(H));
3
gap> Size(PrimitivePcGroupIrreducibleMatrixGroup(H));
3
gap> H := IrreducibleMatrixGroupPrimitiveSolubleGroupNC(Group((1,2,3,4,5)));;
gap> [DegreeOfMatrixGroup(H), FieldOfMatrixGroup(H), Size(H)];
[ 1, GF(5), 1 ]

#
gap> STOP_TEST("primitivetrivial");
