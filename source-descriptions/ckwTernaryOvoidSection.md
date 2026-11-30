# Section of Conway, Kleidman and Wilson's ternary ovoids

## Reference
Conway, J.H., Kleidman, P.B., and Wilson, R.A., New Families of Ovoids in O8+. Geom. Dedicata 26:157-170, 1988.

Moorhouse, G.E., Ovoids from the E8 Root Lattice. Geom. Dedicata 46:287-297, 1993.

Cooperstein, B.N., A Sporadic Ovoid in O+(8,5) and Some Non-Desarguesian Translation Planes of Order 25. J. Comb. Theory (Series A) 54:135-140, 1990.

Shult, E.E., A Sporadic Ovoid in O+(8,7). Algebras, Groups and Geometries 2:495-513, 1985.

## Instance Data
kind
====
Type: Integer
Description: A label for which of the ternary constructions to create. Possible values are 1, 2 and 3.

p
=
Type: Integer
Description: Order of ground field for the construction, which must be prime. Additionally, for first kind p must be 1 mod 3; for second and third kind, p must be 2 mod 3 and odd.

P
=
Type: Sequence
Description: Sequence of elements of the prime field GF(p) giving a point of H(7,p) that is not in the H7 ovoid. The sequence must have length 8.

### Example
```json
{"kind":1,"p":7,"P":[1,0,3,5,1,6,6,2]}
```

## Implementation

### Function

ckwTernaryOvoidSectionImplementation(kind,p,P);

### Input

kind: integer: 1, 2, or 3
p: prime meeting conditions stated above
P: sequence of integers as above

### Output

If successful, a Magma PlaneProj object modeling an ovoidal section plane.

## Notes
The implementation here follows Conway et al., but the nomenclature of types (first, second, third), including the base lattice vectors, is from Moorhouse. Cooperstein and Shult provided constructions of sporadic ovoids which give rise to planes in our range of interest, but these have been subsumed into the families here.