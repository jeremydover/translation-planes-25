# Planes from Bruen chains and tabs of chains
## Reference
Bruen, A.A., Inversive geometry and some translation planes, I, Geom. Dedicata 7:81-98, 1978.

Baker, R.D., Ebert, G.L., Weida, R., Another Look at Bruen Chains. J. Comb. Theory Ser. A 48:77-90, 1988.

Dover, J. M. (2026). Replaceable complexes in regular spreads of PG(3,q) for small q: a dataset (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.22928770

## Instance Data
label
=====
Type: String
Description: A label describing the nest to be replaced. Possible values are:
  "Bruen-chain-1" - the original chain found by Bruen
  "BEW-single-1" - the single tab of chains found and described by Baker et al.
  "WD-single-1" - a single tab found in the replaceable complexes dataset
  "WD-double-1" - a double tab found in the replaceable complexes dataset
  "WD-cross-1" - a cross-tab found in the replaceable complexes dataset
  "WD-cross-2" - a cross-tab found in the replaceable complexes dataset
  
### Example
```json
{"label":"Bruen-chain-1"}
```

## Implementation

### Function

bruenChainsImplementation(label);

### Input

label: string indexing the desired plane

### Output

A Magma PlaneProj object modeling the plane obtained by reversing the chains/tabs of chains listed.