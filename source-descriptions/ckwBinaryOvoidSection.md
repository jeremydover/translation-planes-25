# Section of Conway, Kleidman and Wilson's binary ovoids

## Reference
Conway, J.H., Kleidman, P.B., and Wilson, R.A., New Families of Ovoids in O8+. Geom. Dedicata 26:157-170, 1988.

Moorhouse, G.E., Ovoids from the E8 Root Lattice. Geom. Dedicata 46:287-297, 1993.

## Instance Data
p
=
Type: Integer
Description: Order of ground field for the construction, which must be an odd prime.

P
=
Type: Sequence
Description: Sequence of elements of the prime field GF(p) giving a point of H(7,q) that is not in the H7 ovoid. The sequence must have length 8.

### Example
```json
{"p":5,"P":[1,3,1,0,0,2,1,2]}
```

## Implementation

### Function

ckwBinaryOvoidSectionImplementation(p,P);

### Input

p: odd prime
P: sequence of integers as above

### Output

If successful, a Magma PlaneProj object modeling an ovoidal section plane.