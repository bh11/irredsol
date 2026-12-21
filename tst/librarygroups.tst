gap> START_TEST("librarygroups");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);

# primitivity of groups that are not absolutely irreducible
gap> G := IrreducibleSolubleMatrixGroup(2, 3, 2, 1);;
gap> IsPrimitiveMatrixGroup(G);
false
gap> G := IrreducibleSolubleMatrixGroup(4, 2, 4, 1);;
gap> IsPrimitiveMatrixGroup(G);
true

# maximality is set on library groups
gap> List([1, 2], k -> IsMaximalAbsolutelyIrreducibleSolubleMatrixGroup(
>          IrreducibleSolubleMatrixGroup(2, 3, 1, k)));
[ false, true ]
gap> IsMaximalAbsolutelyIrreducibleSolubleMatrixGroup(
>        IrreducibleSolubleMatrixGroup(1, 5, 1, 3));
true
gap> IsMaximalAbsolutelyIrreducibleSolubleMatrixGroup(
>        IrreducibleSolubleMatrixGroup(2, 3, 2, 1));
false

# the representation isomorphism of the trivial group starts at a pc group
gap> G := IrreducibleSolubleMatrixGroup(1, 3, 1, 1);;
gap> hom := RepresentationIsomorphism(G);;
gap> IsPcGroup(Source(hom)) and IsTrivial(Source(hom)) and Range(hom) = G;
true
gap> IsBijective(hom);
true
gap> IdIrreducibleSolubleMatrixGroup(G);
[ 1, 3, 1, 1 ]
gap> STOP_TEST("librarygroups");
