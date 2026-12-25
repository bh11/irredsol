gap> START_TEST("recognitioniso");
gap> LoadPackage("irredsol", "", false);
true

# each component of the result is present if and only if it was requested,
# and iso is induced by a conjugating matrix
gap> CheckRecognition := function(G, id, wantmat, wantgroup, wantiso)
>        local r, H, F, repG, repH, gens, mats, images;
>        r := RecognitionIrreducibleSolubleMatrixGroupNC(
>            G, wantmat, wantgroup, wantiso);
>        if r.id <> id or IsBound(r.mat) <> wantmat
>                or IsBound(r.group) <> wantgroup or IsBound(r.iso) <> wantiso then
>            return false;
>        fi;
>        H := CallFuncList(IrreducibleSolubleMatrixGroup, id);
>        if wantgroup and r.group <> H or wantmat and G^r.mat <> H then
>            return false;
>        fi;
>        if not wantiso then
>            return true;
>        fi;
>        F := FieldOfMatrixGroup(G);
>        repG := RepresentationIsomorphism(G);
>        repH := RepresentationIsomorphism(H);
>        if Source(r.iso) <> Source(repG) or Range(r.iso) <> Source(repH)
>                or not IsGroupHomomorphism(r.iso) or not IsBijective(r.iso) then
>            return false;
>        fi;
>        gens := GeneratorsOfGroup(Source(repG));
>        mats := List(gens, g -> ImageElm(repG, g));
>        images := List(gens, g -> ImageElm(repH, ImageElm(r.iso, g)));
>        if wantmat then
>            return List(mats, m -> m^r.mat) = images;
>        fi;
>        return MTX.IsomorphismModules(
>            GModuleByMats(mats, F), GModuleByMats(images, F)) <> fail;
>    end;;
gap> flags := Tuples([false, true], 3);;
gap> CheckLibraryGroup := function(id)
>        local G, x;
>        G := CallFuncList(IrreducibleSolubleMatrixGroup, id);
>        x := RandomInvertibleMat(DegreeOfMatrixGroup(G), GF(id[2]));
>        return Filtered(flags, f -> not CallFuncList(CheckRecognition,
>            Concatenation([Group(List(GeneratorsOfGroup(G), g -> g^x)), id], f)));
>    end;;

# absolutely irreducible groups
gap> CheckLibraryGroup([2, 3, 1, 1]);
[  ]
gap> CheckLibraryGroup([4, 3, 1, 5]);
[  ]

# groups which are not absolutely irreducible
gap> CheckLibraryGroup([6, 2, 3, 5]);
[  ]

# here the constituent chosen at random may be the wrong Galois conjugate
gap> Concatenation(List([1..5], i -> CheckLibraryGroup([6, 2, 2, 8])));
[  ]

#
gap> STOP_TEST("recognitioniso");
