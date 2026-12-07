load "library/bruck-bose.m";

bruenChainsImplementation:=function(label);
	tabs:=AssociativeArray();
	tabs["Bruen-chain-1"]:=[[1,0,1,0,0,1,3,1,0,0,1,0,4,3,1,0]];
	tabs["BEW-single-1"]:=[[2,0,3,1,3,3,3,1,4,1,1,0,1,2,1,0],[1,2,3,1,2,0,1,0,4,1,1,0,0,4,3,1]];
	tabs["WD-single-1"]:=[[2,0,3,1,3,3,3,1,4,1,1,0,1,2,1,0],[1,2,3,1,2,3,3,1,4,1,1,0,4,3,3,1]];
	tabs["WD-double-1"]:=[[2,0,3,1,3,3,3,1,4,1,1,0,1,2,1,0],[1,4,3,1,2,0,3,1,4,1,1,0,4,4,3,1]];
	tabs["WD-cross-1"]:=[[1,3,1,0,4,0,1,0,2,2,3,1,3,1,3,1],[3,1,1,0,0,4,1,0,1,3,3,1,2,2,3,1],[4,0,1,0,2,2,1,0,0,4,3,1,1,3,3,1]];
	tabs["WD-cross-2"]:=[[0,0,1,0,4,0,1,0,1,2,1,0,0,4,3,1],[1,3,1,0,4,1,1,0,0,3,1,0,0,4,3,1],[2,0,3,1,3,3,3,1,4,1,1,0,1,2,1,0]];
	
	if IsDefined(tabs,label) eq false then print "Invalid label"; return 0; end if;
	
	q:=5;
	K<w>:=GF(q^2);
	M,chi:=VectorSpace(K,PrimeField(K));
	C:=[];
	for i in {1..#tabs[label]} do
		N:={};
		seq:=Partition(tabs[label][i],2*Dimension(M));
		for j in {1..#seq} do
			S:=Partition(seq[j],Dimension(M));
			Include(~N,<(M!S[1])@@chi,(M!S[2])@@chi>);
		end for;
		Append(~C,N);
	end for;
	N:={};
	for c in C do
		N:=N sdiff c;
	end for;
	
	phi:=buildFieldStructures(q,2);
	nsp:=buildConnectedNestSpread(phi,SetToSequence(N));
	if Type(nsp) eq RngIntElt then return 0;
	else return buildTranslationPlane(nsp);
	end if;
end function;
