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

# reducible groups are rejected
gap> ImprimitivitySystems(Group(Z(2)*[[1,1],[0,1]]));
Error, G must be irreducible over F
gap> G := IrreducibleSolubleMatrixGroup(2, 2, 2, 1);;
gap> ImprimitivitySystems(G, GF(4));
Error, G must be irreducible over F
gap> Length(ImprimitivitySystems(G, GF(2)));
1
gap> Length(ImprimitivitySystems(Group([[Z(3)^0]])));
1

#
gap> STOP_TEST("imprimitivitysystems", 0);
