gap> START_TEST("iterators");
gap> LoadPackage("irredsol", "", false);
true
gap> SetInfoLevel(InfoIrredsol, 0);

# maximality filter in degree 1
gap> l := AllIrreducibleSolubleMatrixGroups(Degree, 1, Field, GF(5),
>        IsMaximalAbsolutelyIrreducibleSolubleMatrixGroup, false);;
gap> List(l, Size);
[ 1, 2 ]
gap> l := AllIrreducibleSolubleMatrixGroups(Degree, 1, Field, GF(5),
>        IsMaximalAbsolutelyIrreducibleSolubleMatrixGroup, true);;
gap> List(l, Size);
[ 4 ]
gap> SelectionIrreducibleSolubleMatrixGroups(1, 5, 1, [1, 2], fail, fail, true);
[  ]
gap> SelectionIrreducibleSolubleMatrixGroups(1, 5, 1, [1, 3], fail, fail, false);
[ 1 ]

# filter by characteristic
gap> l := AllIrreducibleSolubleMatrixGroups(Degree, 2, Field, [GF(2), GF(3)],
>        Characteristic, 3);;
gap> SortedList(List(l, Size));
[ 4, 8, 8, 8, 16, 24, 48 ]

# copy an iterator without extra test functions
gap> iter := IteratorIrreducibleSolubleMatrixGroups(Degree, 2, Field, GF(3));;
gap> NextIterator(iter);;
gap> copy := ShallowCopy(iter);;
gap> NextIterator(copy) = NextIterator(iter);
true
gap> STOP_TEST("iterators");
