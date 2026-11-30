load "library/bruck-bose.m";

vectorToCoordinates:=function(phi,v);
	W:=Image(phi);
	return v[1],v[2],(W![v[3],v[4]])@@phi,(W![v[5],v[6]])@@phi,(W![v[7],v[8]])@@phi;
end function;

coordinatesToVector:=function(phi,b,c,alpha,beta,gamma);
	W:=Image(phi);
	V:=VectorSpace(Field(W),8);
	return V!([b,c] cat ElementToSequence(phi(alpha)) cat ElementToSequence(phi(beta)) cat ElementToSequence(phi(gamma)));
end function;

Q:=function(phi,v);
	b,c,alpha,beta,gamma:=vectorToCoordinates(phi,v);
	K:=Field(Image(phi));
	return Trace(alpha^2,K)+Norm(alpha,K)+Trace(beta*gamma,K)+b*c;
end function;

BQ:=function(phi,v,w);
	return Q(phi,v+w)-Q(phi,v)-Q(phi,w);
end function;
	
kantorUnitaryOvoidSectionImplementation:=function(q,P);
	/* Note: P is an 8-d vector over K whose components are b,c,alpha,beta,gamma, where the greek letters represent field elements in GF(q^2), and the components map to Kantor's representation (4.1) */
	if not(IsPrimePower(q)) then print "q is not a prime power"; return 0; end if;
	if (q mod 3) ne 2 then print "q must be = 2(mod 3)"; return 0; end if;
	
	K:=GF(q);
	L<w>:=ext<K|2>;
	W,phi:=VectorSpace(L,K);
	M:=MatrixAlgebra(L,3);

	/* Format the point from which to project the ovoid to get a section */
	U,chi:=VectorSpace(K,PrimeField(K));
	if Type(P) ne SeqEnum then print "P must be a sequence"; return 0; end if;
	if #P ne 8*Dimension(U) then print "P must have length 8e, where q=p^e for prime p"; return 0; end if;
	V:=VectorSpace(K,8);
	Ytemp:=Partition(P,Degree(U));
	Yseq:=[(U!Ytemp[i])@@chi:i in [1..#Ytemp]];
	Y:=Normalize(V!Yseq);
	if Q(phi,Y) ne 0 then print "P is not in the hyperbolic quadric H(7,q)"; return 0; end if;
	
	/* Get the ovoid itself and ensure the projection point is not in it */
	H7ovoid:={coordinatesToVector(phi,0,1,0,0,0)};
	for sigma in L do
		for rho in L do
			if Trace(rho,K)+ Norm(sigma,K) ne 0 then continue; end if;
			Include(~H7ovoid,coordinatesToVector(phi,1,Norm(rho,K),rho^q,rho^q*sigma,sigma^q));
		end for;
	end for;
	if Y in H7ovoid then print "P is in the ovoid of H(7,q)"; return 0; end if;
		
	/* Compute the polar of our projection point, pick a hyperplane of that polar and project the ovoid down */
	polar:=[Q(phi,Y+e)-Q(phi,e):e in Basis(V)];
	Yperp:=Nullspace(Transpose(Matrix(K,1,8,polar)));
	noY:=[(Yseq[1..i-1] eq [K!0:j in {1..i-1}] and Y[i] ne K!0) select K!1 else K!0:i in {1..8}];
	A:=Matrix(K,2,8,polar cat noY);
	S5:=Nullspace(Transpose(A));
	H5ovoid:={Basis(sub<V|{Y,x}> meet S5)[1]:x in H7ovoid|x in Yperp};
	
	/* Get the quadratic form for our restricted Klein quadric */
	B:=Basis(S5);
	A:=Matrix(K,6,6,[i eq j select Q(phi,B[i]) else (i lt j select Q(phi,B[i]+B[j])-Q(phi,B[i])-Q(phi,B[j]) else K!0):i,j in [1..6]]);
	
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
		plucker:=Matrix(4,4,[0,BQ(phi,x,wittBasis[6]),BQ(phi,x,wittBasis[5]),BQ(phi,x,wittBasis[4]),
							 -BQ(phi,x,wittBasis[6]),0,-BQ(phi,x,wittBasis[3]),BQ(phi,x,wittBasis[2]),
							 -BQ(phi,x,wittBasis[5]),BQ(phi,x,wittBasis[3]),0,-BQ(phi,x,wittBasis[1]),
							 -BQ(phi,x,wittBasis[4]),-BQ(phi,x,wittBasis[2]),BQ(phi,x,wittBasis[1]),0]);
		Append(~sp,Rowspace(plucker));
	end for;
	
	Pi:=buildTranslationPlane(sp);
	return Pi;
end function;
