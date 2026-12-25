gap> START_TEST("recognitionscope");
gap> LoadPackage("irredsol", "", false);
true

# an absolutely irreducible group in GL(2, 65537)
gap> p := 65537;; o := Z(p)^0;;
gap> G := Group([[0, 1], [1, 0]] * o, [[-1, 0], [0, 1]] * o);;
gap> IsAvailableIdIrreducibleSolubleMatrixGroup(G);
false
gap> RecognitionIrreducibleSolubleMatrixGroupNC(G, false, false, false);
fail
gap> RecognitionIrreducibleSolubleMatrixGroupNC(G, true, true, true);
fail
gap> RecognitionIrreducibleSolubleMatrixGroup(G, false, false, false);
Error, This group is not within the scope of the IRREDSOL library
gap> IdIrreducibleSolubleMatrixGroup(G);
Error, group is beyond the scope of the IRREDSOL library

# a group in GL(4, 67) whose constituents lie in GL(2, 67^2)
gap> q := 67;; z := Z(q^2)^((q^2 - 1)/4);; o := z^0;;
gap> bas := CanonicalBasis(AsVectorSpace(GF(q), GF(q^2)));;
gap> G := Group(List([[[0, 1], [1, 0]] * o, [[z, 0*z], [0*z, o]]],
>        mat -> BlownUpMat(bas, mat)));;
gap> IsIrreducibleMatrixGroup(G) and not IsAbsolutelyIrreducibleMatrixGroup(G);
true
gap> IsAvailableIdIrreducibleSolubleMatrixGroup(G);
false
gap> RecognitionIrreducibleSolubleMatrixGroupNC(G, false, false, false);
fail
gap> RecognitionIrreducibleSolubleMatrixGroup(G, false, false, false);
Error, This group is not within the scope of the IRREDSOL library

#
gap> STOP_TEST("recognitionscope");
