gap> START_TEST("primitiveiterators");
gap> LoadPackage("irredsol", "", false);
true

# the iterators apply all given functions to the groups they return
gap> List(AllPrimitiveSolublePermGroups(Degree, 9, IsNilpotentGroup, true),
>      IdPrimitiveSolubleGroup);
[  ]
gap> List(AllPrimitiveSolublePermGroups(Degree, [8, 9], DerivedLength, 2),
>      IdPrimitiveSolubleGroup);
[ [ 3, 2, 3, 1 ], [ 2, 3, 2, 1 ], [ 2, 3, 2, 2 ] ]
gap> List(AllPrimitivePcGroups(Degree, [8, 9], DerivedLength, 2),
>      IdPrimitiveSolubleGroup);
[ [ 3, 2, 3, 1 ], [ 2, 3, 2, 1 ], [ 2, 3, 2, 2 ] ]
gap> OnePrimitivePcGroup(Degree, 9, IsNilpotentGroup, true);
fail
gap> OnePrimitiveSolublePermGroup(Degree, 9, IsNilpotentGroup, true);
fail
gap> it := IteratorPrimitivePcGroups(Degree, [8, 9], DerivedLength, 2);;
gap> it2 := ShallowCopy(it);;
gap> List([it, it2], i -> IdPrimitiveSolubleGroup(NextIterator(i)));
[ [ 3, 2, 3, 1 ], [ 3, 2, 3, 1 ] ]
gap> IdPrimitiveSolubleGroup(NextIterator(it));
[ 2, 3, 2, 1 ]

# IsDoneIterator may be called again after returning true
gap> it := IteratorPrimitivePcGroups(Degree, 9);;
gap> for G in it do od;
gap> IsDoneIterator(it);
true
gap> it := IteratorPrimitiveSolublePermGroups(Degree, 9);;
gap> for G in it do od;
gap> IsDoneIterator(it);
true

#
gap> STOP_TEST("primitiveiterators");
