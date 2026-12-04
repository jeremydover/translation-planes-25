# Royle Deficiency One Hyperbolic Flocks

## Reference
Johnson, N.L. Translation planes admitting Baer groups and partial flocks of quadric sets. Simon Stevin 63:167–188, 1989.

Royle, G.F., An orderly algorithm and some applications in finite geometry.” Discrete Math. 185:105–115, 1998.

## Instance Data
label
=====
Type: String
Description: The index used by Royle to designated the deficiency one flocks found. Possible values are "Xn", where n is 1, 2, 3 or 4.

### Example
```json
{"label":"X4"}
```

## Implementation

### Function

royleDeficiencyOneHyperbolicFlocksImplementation(label);

### Input

label: string as above

### Output

A Magma PlaneProj object modeling the planes arising from Johnson's deficiency one flock construction using the partial flocks found by Royle.
