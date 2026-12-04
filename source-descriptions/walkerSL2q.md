# Walker SL(2,q) Planes

## Reference
Walker, M. A Characterization of some Translation Planes. Abh. Math. Sem. Univ. Hamburg, 49:216-233, 1979.

## Instance Data
label
=====
Type: String
Description: A string describing which of the spreads in Walker's paper should be constructed. Possible values are U, B, and F.

### Example
```json
{"label":"B"}
```

## Implementation

### Function
walkerSL2qImplementation(label);

### Input
label: string as described above

### Output
A Magma PlaneProj object modeling one of Walker's sporadic planes of order 25 which admit SL(2,5).

## Notes
Walker also notes in his paper that the Desarguesian planes and Hall planes of order q^2 also admit SL(2,q) in their translation complement; however, that is more noting this property than a construction, so we do not include those here.
