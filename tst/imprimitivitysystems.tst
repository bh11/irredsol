gap> START_TEST("imprimitivitysystems");

# ImprimitivitySystems must find every block system; compare with all
# orbits of subspaces
gap> BruteForceSystems := function(G, F)
>        local n, d, W, orb, res;
>        n := DegreeOfMatrixGroup(G);
>        res := [];
>        for d in DivisorsInt(n) do
>            for W in Subspaces(F^n, d) do
>                W := BasisVectors(CanonicalBasis(W));
>                orb := Orbit(G, W, OnSubspacesByCanonicalBasis);
>                if Length(orb) * d = n and RankMat(Concatenation(orb)) = n then
>                    AddSet(res, Set(orb));
>                fi;
>            od;
>        od;
>        return res;
>    end;;
gap> G := IrreducibleSolubleMatrixGroup(6, 2, 3, 4);;
gap> sys := ImprimitivitySystems(G);;
gap> Length(sys);
8
gap> Set(sys, s -> Set(s.bases)) = BruteForceSystems(G, GF(2));
true

#
gap> STOP_TEST("imprimitivitysystems", 0);
