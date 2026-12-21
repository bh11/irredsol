gap> START_TEST("primitivedegree2");
gap> LoadPackage("irredsol", "", false);
true

# the guardian of degree 2 is trivial
gap> G := PrimitivePcGroup(1, 2, 1, 1);;
gap> [Size(G), Size(Socle(G))];
[ 2, 2 ]
gap> List([1..3], k -> Size(PrimitivePcGroup(1, 5, 1, k)));
[ 5, 10, 20 ]

#
gap> STOP_TEST("primitivedegree2");
