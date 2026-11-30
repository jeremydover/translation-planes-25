load "library/bruck-bose.m";

ckwTernaryOvoidSectionImplementation:=function(kind,p,P);
	if not(IsPrime(p)) then print "p must be prime"; return 0; end if;
	if Type(P) ne SeqEnum then print "P must be a sequence"; return 0; end if;
	if #P ne 8 then print "P must have length 8"; return 0; end if;
	
	K:=GF(p);
	V:=VectorSpace(K,8);
	L:=Lattice("E",8);
	case kind:
		when 1:
			x:=L![2,0,0,0,0,0,0,0];
			if p mod 3 ne 1 then print "p must be 1 mod 3 for first kind ovoids"; return 0; end if;
		when 2:
			x:=L![1/2,1/2,1/2,1/2,1/2,1/2,1/2,1/2];
			if p mod 3 ne 2 or p eq 2 then print "p > 2 must be 2 mod 3 for second kind ovoids"; return 0; end if;
		when 3:
			x:=L![1,1,1,1,1,1,1,-1];
			if p mod 3 ne 2 or p eq 2 then print "p > 2 must be 2 mod 3 for third kind ovoids"; return 0; end if;
		else:
			print "kind must be 1, 2 or 3"; return 0;
	end case;
	E1:=CloseVectors(L,-1/3*x,4/9*p,4/9*p);
	S:={x+3*v[1]:v in E1};
	H7ovoid:={Normalize(V![K!z:z in ElementToSequence(y)]):y in S};
	
	Y:=Normalize(V!P);
	if Norm(Y) ne 0 then print "P is not in H(7,q)"; return 0; end if;
	if Y in H7ovoid then print "P is in the ovoid of H(7,q)"; return 0; end if;
	
	/* Compute the polar of our projection point, pick a hyperplane of that polar and project the ovoid down */
	polar:=[Norm(Y+e)-Norm(e):e in Basis(V)];
	Yperp:=Nullspace(Transpose(Matrix(K,1,8,polar)));
	noY:=[(P[1..i-1] eq [K!0:j in {1..i-1}] and Y[i] ne K!0) select K!1 else K!0:i in {1..8}];
	A:=Matrix(K,2,8,polar cat noY);
	S5:=Nullspace(Transpose(A));
	H5ovoid:={Basis(sub<V|{Y,x}> meet S5)[1]:x in H7ovoid|x in Yperp};
	
	/* Get the quadratic form for our restricted Klein quadric */
	B:=Basis(S5);
	A:=Matrix(K,6,6,[i eq j select Norm(B[i]) else (i lt j select Norm(B[i]+B[j])-Norm(B[i])-Norm(B[j]) else K!0):i,j in [1..6]]);
	
	/* Construct the Witt basis. */
	H:=QuadraticSpace(A);
	HS:=HyperbolicSplitting(H);
	wittBasis:=[];
	for x in HS[1] do
		Append(~wittBasis,&+[x[1][i]*B[i]:i in {1..6}]);
	end for;
	wittRev:=[];
	for x in HS[1] do
		Append(~wittRev,&+[x[2][i]*B[i]:i in {1..6}]);
	end for;
	wittBasis cat:= Reverse(wittRev);
	
	/* Now calculuate the spread using Plucker coordinates */
	sp:=[];
	for x in H5ovoid do
		plucker:=Matrix(K,4,4,[0,(x,wittBasis[6]),(x,wittBasis[5]),(x,wittBasis[4]),
						 	   -(x,wittBasis[6]),0,-(x,wittBasis[3]),(x,wittBasis[2]),
							   -(x,wittBasis[5]),(x,wittBasis[3]),0,-(x,wittBasis[1]),
							   -(x,wittBasis[4]),-(x,wittBasis[2]),(x,wittBasis[1]),0]);
		Append(~sp,Rowspace(plucker));
	end for;
	
	Pi:=buildTranslationPlane(sp);
	return Pi;
end function;