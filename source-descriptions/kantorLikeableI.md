# Kantor's Likeable Function Construction - Example I

## Reference
Kantor, W.M. On point-transitive affine planes. Israel J. Math. 42:227-234,1982.

## Instance Data
q
=
Type: Integer
Description: Order of the field for spread construction, must be equivalent to 2 mod 3.

### Example
```json
{"q":8}
```

## Implementation

### Function
kantorLikeableIImplementation(q);

### Input
q: integer that is a prime power equivalent to 2 mod 3

### Output
A Magma PlaneProj object modeling the Kantor likeable plane of type I

## Notes
Specifically, this family of examples is constructed from Kantor's likeable function f(x) = 0 for all x in GF(q).
