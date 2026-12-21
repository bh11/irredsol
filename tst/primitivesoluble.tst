gap> START_TEST("primitivesoluble");
gap> LoadPackage("irredsol", "", false);
true

# insoluble matrix groups are rejected
gap> PrimitivePcGroupIrreducibleMatrixGroup(GL(3, 2));
Error, G must be an irreducible soluble matrix group over a prime field
gap> PrimitivePermGroupIrreducibleMatrixGroup(GL(3, 2));
Error, G must be an irreducible soluble matrix group over a prime field

#
gap> STOP_TEST("primitivesoluble");
