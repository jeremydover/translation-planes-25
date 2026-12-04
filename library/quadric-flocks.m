/*
Klein coordinates:
    (p12, p13, p14, p34, p42, p23)

where pij = xi yj - xj yi.

Klein quadric:
    X1 X4 + X2 X5 + X3 X6 = 0.
*/

klein3To5:=function(ell);
	F:=Field(Parent(ell.1));
	W:=VectorSpace(F,6);
	return sub<W|W![x[1]*y[2]-x[2]*y[1],
			        x[1]*y[3]-x[3]*y[1],
			        x[1]*y[4]-x[4]*y[1],
			        x[3]*y[4]-x[4]*y[3],
			        x[4]*y[2]-x[2]*y[4],
			        x[2]*y[3]-x[3]*y[2]]> where x is ell.1 where y is ell.2;
end function;

klein5To3:=function(w);
	F:=Field(Parent(w.1));
	V:=VectorSpace(F,4);
	return sub<V|{V![0,x[1],x[2],x[3]],V![-x[1],0,x[6],-x[5]],V![-x[2],-x[6],0,x[4]],V![-x[3],x[5],-x[4],0]}> where x is w.1;
end function;

kleinPolarity:=function(w);
	F:=Field(Generic(w));
	W:=Generic(w);
	J:=IdentityMatrix(F,3);
	Z:=ZeroMatrix(F,3,3);
	M:=BlockMatrix(2,2,[Z,J,J,Z]);
	return OrthogonalComplement(W,sub<W|{x*M:x in Basis(w)}>);
end function;

kleinQuadric:=function(F);
	/* Enumerates the points of the Klein quadric as a set of 1-dimensional subspaces */
	V:=VectorSpace(F,3);
	W:=VectorSpace(F,6);
	Q:={};
	for a in V do
		if a eq V!0 or a ne Normalize(a) then continue; end if;
		for b in OrthogonalComplement(V,sub<V|a>) do
			Include(~Q,sub<W|W!(ElementToSequence(a) cat ElementToSequence(b))>);
		end for;
		Include(~Q,sub<W|W!([F!0,0,0] cat ElementToSequence(a))>);
	end for;
	return Q;
end function;

quadricPolarity:=function(Q,W);
	M:=InnerProductMatrix(QuadraticSpace(Q));
	V:=Generic(W);
	return OrthogonalComplement(V,sub<V|{x*M:x in Basis(W)}>);
end function;

quadricType:=function(Q,P);
	F:=CoefficientRing(Parent(Q));
	q:=#F;
	M:=InnerProductMatrix(QuadraticSpace(Q));
	V:=VectorSpace(F,4);
	G,P:=PGL(V);	/*We don't really need the group, but it is a quick way to get a normalized list of points.*/
	points:=[i:i in [1..#P]|Evaluate(Q,ElementToSequence(P[i])) eq 0];
	case #points:
		when 2*q^2+q+1:
			qType:="plane pair";
		when q^2+2*q+1:
			qType:="hyperbolic";
		when q^2+q+1:
			qType:=Dimension(SingularRadical(QuadraticSpace(Q))) eq 1 select "cone" else "plane";
		when q^2+1:
			qType:="elliptic";
		when q+1:
			qType:="line";
	end case;
	return points,qType;
end function;

embedQuadraticForm:=function(Q);
	F:=CoefficientRing(Parent(Q));
	M:=InnerProductMatrix(QuadraticSpace(Q));
	V:=VectorSpace(F,4);
	G,P:=PGL(V);
	pointIndices,qType:=quadricType(Q,P);
	/* Note: points are returned as indices in P. As P's ordering is stable, we can pick stable representatives lexicographically.*/
	points:={sub<V|P[x]>:x in pointIndices};
	
	case qType:
		when "hyperbolic":
			/* Find a 2-secant to the quadric */
			a:=pointIndices[1];
			i:=2;
			repeat
				b:=pointIndices[i];
				abLine:={sub<V|P[a]>} join {sub<V|f*P[a]+P[b]>:f in F};
				i+:=1;
			until #(abLine meet points) eq 2;
			
			aPlane:={sub<V|P[x]>:x in pointIndices|DotProduct(P[a]*M,P[x]) eq 0};
			bPlane:={sub<V|P[x]>:x in pointIndices|DotProduct(P[b]*M,P[x]) eq 0};
				
			/* Target 3-space is x3=x6=0 */
			newBasis:=[P[a],P[b]] cat [x.1:x in aPlane meet bPlane meet points];
			N:=Matrix(F,4,4,Eltseq(newBasis[1]) cat
							Eltseq(newBasis[3]) cat
							Eltseq(newBasis[2]/DotProduct(newBasis[1]*M,newBasis[2])) cat
							Eltseq(newBasis[4]/DotProduct(newBasis[3]*M,newBasis[4])));
			phi:=Transpose(Matrix(F,6,4,Eltseq(N1[1]) cat Eltseq(N1[2]) cat [0,0,0,0] cat Eltseq(N1[3]) cat Eltseq(N1[4]) cat [0,0,0,0])) where N1 is Transpose(N^(-1));
		when "cone":
			/* Find vertex and plane not meeting it */
			v:=Rep({sub<V|P[x]>:x in pointIndices|forall{y:y in pointIndices|DotProduct(P[x]*M,P[y]) eq 0}});
			j:=Position(pointIndices,Position(P,Normalize(v.1)));
			Remove(~pointIndices,j);
			a:=pointIndices[1];
			avLine:={sub<V|P[a]>} join {sub<V|f*P[a]+v.1>:f in F};
			i:=2;
			repeat
				b:=pointIndices[i];
				abLine:={sub<V|P[a]>} join {sub<V|f*P[a]+P[b]>:f in F};
				i+:=1;
			until #(abLine meet points) eq 2;
			bvLine:={sub<V|P[b]>} join {sub<V|f*P[b]+v.1>:f in F};
			repeat
				c:=pointIndices[i];
				i+:=1;
			until sub<V|P[c]> notin (avLine join bvLine);
			
			pi:=sub<V|P[a],P[b],P[c]>;
			conic:={x:x in points|x subset pi};
			aTangent:=Rep({sub<V|P[a],u>:u in Complement(pi,sub<V|P[a]>)|u ne 0 and #{x:x in conic|x subset sub<V|P[a],u>} eq 1});
			bTangent:=Rep({sub<V|P[b],u>:u in Complement(pi,sub<V|P[b]>)|u ne 0 and #{x:x in conic|x subset sub<V|P[b],u>} eq 1});
			R:=aTangent meet bTangent;
			d:=Evaluate(Q,Eltseq(R.1));
			newBasis:=[P[a],R.1,d/DotProduct(P[a]*M,P[b])*P[b],v.1];
			N:=Matrix(newBasis);
			/* Target 3-space is x3=0, x5=x2 */
			T:=Matrix(F,4,6,[1,0,0,0,0,0,0,1,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,1]);
			phi:=N^(-1)*T;
		else:
			print "Embedding of type " cat qType cat " is not supported.";
			return points,0;
	end case;
	return points,phi;
end function;
		