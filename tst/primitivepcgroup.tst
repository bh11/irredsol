gap> START_TEST("primitivepcgroup");
gap> LoadPackage("irredsol", "", false);
true

# PrimitivePcGroup builds each group inside its own guardian,
# whichever group was constructed first
gap> CheckPrimitivePcGroups := function(n, p, d, inds)
>    UnloadAbsolutelyIrreducibleSolubleGroupData(n/d, p^d);
>    return Filtered(inds, k -> Size(PrimitivePcGroup(n, p, d, k))
>        <> p^n * Size(IrreducibleSolubleMatrixGroup(n, p, d, k)));
> end;;
gap> CheckPrimitivePcGroups(2, 3, 1, [1..5]);
[  ]
gap> CheckPrimitivePcGroups(2, 3, 1, [5, 4..1]);
[  ]
gap> CheckPrimitivePcGroups(2, 5, 1, [1..14]);
[  ]
gap> CheckPrimitivePcGroups(4, 2, 2, [1..3]);
[  ]
gap> CheckPrimitivePcGroups(6, 2, 2, [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12]);
[  ]
gap> UnloadAbsolutelyIrreducibleSolubleGroupData(2, 3);
gap> PrimitivePcGroup(2, 3, 1, 1);;
gap> ForAll([1..5],
>      k -> IdPrimitiveSolubleGroupNC(PrimitivePcGroup(2, 3, 1, k)) = [2, 3, 1, k]);
true

#
gap> STOP_TEST("primitivepcgroup");
