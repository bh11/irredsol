gap> START_TEST("primitivematrixgroup");

# a group which is reducible over F is not primitive over F
gap> IsPrimitiveMatrixGroup(Group(Z(2)*[[1,1],[0,1]]));
false
gap> IsPrimitive(Group(Z(2)*[[1,1],[0,1]]));
false
gap> G := IrreducibleSolubleMatrixGroup(2, 2, 2, 1);;
gap> IsPrimitiveMatrixGroup(G, GF(2));
true
gap> IsPrimitiveMatrixGroup(G, GF(4));
false
gap> IsPrimitiveMatrixGroup(Group(GeneratorsOfGroup(G)), GF(4));
false

#
gap> STOP_TEST("primitivematrixgroup", 0);
