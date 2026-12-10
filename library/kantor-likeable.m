load "library/bruck-bose.m";

/* This file contains a few functions for dealing with Kantor's likeable function construction.*/

isLikeable:=function(f);
	K:=Domain(f);
	if Characteristic(K) eq 3 then print "Likeable functions do not exist over fields of characteristic 3."; return false; end if;
	isAdditive:=forall{<x,y>:x,y in K|f(x+y) eq f(x)+f(y)};
	isAnisotropic:=forall{<u,t>:u,t in K|(u eq 0 and t eq 0) or u^2 ne t^2*u-1/3*t^4+t*f(t)};
	return isAdditive and isAnisotropic;
end function;

likeablePlane:=function(f);
	if not(isLikeable(f)) then print "Mapping is not likeable."; return 0; end if;
	K:=Domain(f);
	V:=VectorSpace(K,4);
	sp:={sub<V|{V![0,0,1,0],V![0,0,0,1]}>} join {sub<V|{V![1,t,u,t*u-1/3*t^3+f(t)],V![0,1,t,u]}>:u,t in K};
	Pi:=buildTranslationPlane(sp);
	return Pi;
end function;