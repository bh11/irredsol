gap> START_TEST("tracefield");

# TraceField must try every subfield, not only a chain: 7^(1+2) in GL(7, 8),
# written over GF(64); most random elements have trace in GF(2)
gap> d := DiagonalMat(List([0..6], i -> Z(8)^i));;
gap> c := PermutationMat(CycleFromList([1..7]), 7, GF(8));;
gap> Reset(GlobalMersenneTwister, 1);;
gap> x := RandomInvertibleMat(7, GF(64));;
gap> FieldOfMatrixGroup(Group(d^x, c^x));
GF(2^6)
gap> ForAll([1..10], function(s)
>        local G;
>        Reset(GlobalMersenneTwister, s);
>        Reset(GlobalRandomSource, s);
>        G := Group(d^x, c^x);
>        return TraceField(G) = GF(8)
>            and FieldOfMatrixGroup(G^ConjugatingMatTraceField(G)) = GF(8);
>    end);
true

#
gap> STOP_TEST("tracefield", 0);
