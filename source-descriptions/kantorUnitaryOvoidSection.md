# Section of Kantor's unitary ovoid of H(7,q)

## Reference
Kantor, W.M., Ovoids and Translation Planes. Can. J. Math. 34:1195-1207, 1982.

## Instance Data
q
=
Type: Integer
Description: Order of ground field for the construction; for this implementation we must have q=2(mod 3)

P
=
Type: Sequence
Description: Sequence of elements of the prime field of GF(q) giving a point of H(7,q) that is not in the H7 ovoid. The sequence must consist of elements of the prime field GF(p), where q=p^e, and must have length 8e. In Kantor's notation, the point is (b,c,alpha,beta,gamma), where alpha, beta and gamma live in GF(q^2), and are represented as a pair of elements over the standard polynomial basis for Magma.

### Example
```json
{"q":8,"P":[0,1,1,1,1,0,1,0,1,0,1,1,0,1,0,0,1,1,0,1,0,0,1,0]}
```

## Implementation

### Function

kantorUnitaryOvoidSectionImplementation(q,P);

### Input

q: integer that is a power of a prime, equivalent to 2 (mod 3)
P: sequence of integers as above

### Output

If successful, a Magma PlaneProj object modeling the a Kantor ovoidal section plane.
