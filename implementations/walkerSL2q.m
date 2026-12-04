load "library/bruck-bose.m";
walkerSL2qImplementation:=function(label);

	if Type(label) ne MonStgElt or label notin {"U","B","F"} then print "Label must be one of U, B or F"; return 0; end if;

	F:=GF(5);
	V:=VectorSpace(F,4);
	M:=MatrixAlgebra(F,4);
	
	G:=MatrixGroup<4,F|{M![1,0,0,0,a,1,0,0,-2*a^2,a,1,0,a^3,-2*a^2,a,1]:a in GF(5)} join {M![0,1,0,0,-1,0,0,0,0,0,0,1,0,0,-1,0]}>;
	GM:=GModule(G);
	Smod:={x:x in Submodules(GM)|Dimension(x) eq 2};
	assert #Smod eq 1;
	L:=sub<V|{(V!ElementToSequence(phi(s))) where phi:=Morphism(Rep(Smod),GM):s in Basis(Rep(Smod))}>;
	
	S:=Subgroups(G:OrderEqual:=8);	/*Projective order will be 4, corresponding to Walker's group*/
	assert #S eq 1;
	K:=Conjugates(G,S[1]`subgroup);
	
	U:=[];
	Q:=V![0,0,1,0];
	sigmaQ:=G!1;
	X:=L;
	for k in K do
		rLines:={};
		for sigma in k do
			if ProjectiveOrder(sigma) eq 2 then
				myLine:=sub<V|Basis(Eigenspace(M!sigma,2))>;
				Include(~rLines,myLine);
				if Q in myLine then sigmaQ:=sigma; end if;
			end if;
		end for;
		oR:=findOppositeRegulus(SetToSequence(rLines));
		Append(~U,oR);
		Xcand:={l:l in oR|Q in l};
		if #Xcand gt 0 then X:=Rep(Xcand); end if;
	end for;
	assert sigmaQ ne G!1;
	assert X ne L;
	
	sp:=&join U;
	if label eq "U" then
		S:=sp;
	else
		S12:=Subgroups(G:OrderEqual:=12);
		assert #S12 eq 1;
		D:=[h:h in Conjugates(G,S12[1]`subgroup)|sigmaQ in h];
		assert #D eq 2;
		C:=[Classes(D[i]):i in [1..2]];
		z:=[M!Rep({x[3]:x in C[i]|x[1] eq 3}):i in [1..2]];
		Z:=sub<V|{Q,Q*z[1]}>;
		Qbarline:=sub<V|Basis(Eigenspace(M!sigmaQ,-2))>;
		Qbar:=Qbarline meet Z;
		Xbar:=Rep({x:x in sp|Qbar subset x});
		if label eq "B" then
			S:=(sp diff (Orbit(G,X) join Orbit(G,Xbar))) join Orbit(G,Z);
		else
			Qline:=sub<V|Basis(Eigenspace(M!sigmaQ,2))>;
			Rbar:=Xbar meet Qline;
			R:=X meet Qbarline;
			QRbarline:=sub<V|{Q,Rbar.1}>;
			T:=Rep({Normalize(x):x in QRbarline|x ne V!0 and R.1 notin sub<V|{x,x*z[1]}> and x notin sub<V|Q> and x notin Rbar and x notin QRbarline meet L});
			Zstar:=sub<V|{T,T*z[1]}>;
			assert R.1 notin Zstar;
			Xstar:=Rep({x:x in sp|T in x});
			QbarRline:=sub<V|{Qbar,R}>;
			Xstarbar:=Rep({x:x in sp|Zstar meet QbarRline subset x});
			S:=(sp diff (Orbit(G,X) join Orbit(G,Xbar) join Orbit(G,Xstar) join Orbit(G,Xstarbar))) join Orbit(G,Z) join Orbit(G,Zstar);
		end if;
	end if;
	return buildTranslationPlane(S);
end function;
