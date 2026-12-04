load "library/quadric-flocks.m";
load "library/bruck-bose.m";

royleDeficiencyOneHyperbolicFlocksImplementation:=function(label);
	flock:=AssociativeArray();
	flock["X1"]:=<5,[0,0,1,1,1,1,0,1,1,2,3,3,1,4,2,0,1,1,1,2]>;
	flock["X2"]:=<5,[0,0,1,1,1,1,0,1,1,2,3,3,1,4,2,0,1,3,1,4]>;
	flock["X3"]:=<7,[0,0,1,1,1,1,0,4,1,1,4,0,1,1,6,6,1,1,1,5,1,1,2,2,1,1,5,1]>;
	flock["X4"]:=<7,[0,0,1,1,1,1,0,3,1,2,2,0,1,3,4,5,1,5,1,4,1,6,5,1,1,6,3,6]>;
	
	if IsDefined(flock,label) eq false then print "Invalid label"; return 0; end if;
		
	q:=flock[label][1];
	F:=GF(q);
	V:=VectorSpace(F,4);
	W:=VectorSpace(F,6);
	
	
	Z<x0,x1,x2,x3>:=PolynomialRing(F,4);
	Q:=x0*x1+x2*x3;
	points,phi:=embedQuadraticForm(Q);
	
	fSeq:=Partition(flock[label][2],4);
	flockPlanes:=[quadricPolarity(Q,sub<V|V!x>):x in fSeq];
	flockPlanes5:=[sub<W|{x*phi:x in Basis(y)}>:y in flockPlanes];
	polarPlanes:=[kleinPolarity(x):x in flockPlanes5];
	klein:=kleinQuadric(F);
	conics:=[{x:x in klein|x subset y}:y in polarPlanes];
	pOvoid:=(&join conics) diff (&meet conics);
	
	missingPoints:={x:x in points|#{y:y in flockPlanes|x subset y} eq 0};
	ovoid:=pOvoid join {sub<W|(x.1)*phi>:x in missingPoints};
	S:={klein5To3(x):x in ovoid};
	
	return buildTranslationPlane(S);
end function;
