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

# groups with trivial point stabiliser can be identified
gap> IdIrreducibleSolubleMatrixGroup(
>        IrreducibleMatrixGroupPrimitiveSolubleGroup(CyclicGroup(2)));
[ 1, 2, 1, 1 ]
gap> IdPrimitiveSolubleGroup(Group((1,2,3)));
[ 1, 3, 1, 1 ]
gap> IdPrimitiveSolubleGroupNC(PrimitivePcGroup(1, 7, 1, 1));
[ 1, 7, 1, 1 ]
gap> RecognitionPrimitiveSolubleGroup(CyclicGroup(3), false).id;
[ 1, 3, 1, 1 ]

# fingerprints and conjugating matrices of the trivial matrix group
gap> G := IrreducibleSolubleMatrixGroup(1, 3, 1, 1);;
gap> IsList(FingerprintMatrixGroup(G));
true
gap> r := RecognitionIrreducibleSolubleMatrixGroup(G, true, true, true);;
gap> [r.id, G^r.mat = r.group];
[ [ 1, 3, 1, 1 ], true ]
gap> r := RecognitionPrimitiveSolubleGroup(CyclicGroup(5), true);;
gap> [r.id, Size(r.group), IsBijective(r.iso)];
[ [ 1, 5, 1, 1 ], 5, true ]

#
gap> STOP_TEST("primitivetrivial");
