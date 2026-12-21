gap> START_TEST("galois");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);

# the canonical index is the least one in its Galois orbit; orbits of
# length >= 3 occur only for GL(7, 8) and GL(5, 16)
gap> r := PermCanonicalIndexIrreducibleSolubleMatrixGroup(21, 2, 3, 35);;
gap> r.min = Minimum(r.orb) and 35^(r.perm^r.pow) = r.min;
true
gap> r := PermCanonicalIndexIrreducibleSolubleMatrixGroup(20, 2, 4, 74);;
gap> r.min = Minimum(r.orb) and 74^(r.perm^r.pow) = r.min;
true
gap> H := IrreducibleSolubleMatrixGroup(7, 8, 1, 52);;
gap> bas := CanonicalBasis(AsVectorSpace(GF(2), GF(8)));;
gap> G := Group(List(GeneratorsOfGroup(H), x -> BlownUpMat(bas, x)));;
gap> IdIrreducibleSolubleMatrixGroup(G);
[ 21, 2, 3, 49 ]
gap> x := RandomInvertibleMat(RandomSource(IsMersenneTwister, 1), 21, GF(2));;
gap> IdIrreducibleSolubleMatrixGroup(G^x);
[ 21, 2, 3, 49 ]
gap> 49 in IndicesIrreducibleSolubleMatrixGroups(21, 2, 3);
true
gap> STOP_TEST("galois");
