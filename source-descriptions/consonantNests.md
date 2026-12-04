# Planes from nests that are the symmetric difference of consonant nests

## Reference
Dover, J. M. (2026). Replaceable complexes in regular spreads of PG(3,q) for small q: a dataset (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.22928770

## Instance Data
label
=====
Type: String
Description: A label describing the nest to be replaced. Possible values can be obtained from the replaceable complexes dataset, or the implementation code.
  
### Example
```json
{"label":"5-0001-0001-1"}
```

## Implementation

### Function

consonantNestsImplementation(label);

### Input

label: string indexing the desired plane

### Output

A Magma PlaneProj object modeling the plane obtained from the reversing the symmetric difference of the listed nests.

## Notes

The astute observer will note that there are many fewer models associated with this source in models.jsonl than there are nest constructions provided by the implementation. Ultimately, every plane in this dataset that can be obtained from nest replacement is already modeled with rcNestReplacement. The models associated with this source seek to provide explanation for some nest replacements that are not "known", in the sense that the nests do not otherwise lie in an infinite family such as the Baker-Ebert q-nests. However, we also want the provenance explanation to be meaningful, in that the two source nests must be "known" in the same sense; that random nest X is a consonant symmetric difference of random nests Y and Z does not seem to provide meaningful information. In a nutshell, we have opted to have this function be a comprehensive constructor for all such planes, but are curating the models derived from it.