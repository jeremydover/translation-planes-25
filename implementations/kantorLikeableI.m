load "library/kantor-likeable.m";

kantorLikeableIImplementation:=function(q);
	if not(IsPrimePower(q)) or (q mod 3) ne 2 then print "q = 2 (mod 3) must a prime power"; return 0; end if;
	F:=GF(q);
	f:=map<F->F|x:->0>;
	Pi:=likeablePlane(f);
	return Pi;
end function;
