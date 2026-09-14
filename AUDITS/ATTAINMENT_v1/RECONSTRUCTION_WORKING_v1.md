# ATTAINMENT-001 proof-blind reconstruction v1 — WORKING

This file is an early checkpoint, not an audit verdict. Inputs: S-0001, claim contract v1, pre-audit brief v1. Promoted dependencies: none.

The specified six-class witness has three frequency blocks: frequencies 1–3 join classes 0,1,2; frequencies 4–15 join classes 3,4,5. I will expand each pair through affine characters and derive the exact sixteen-row maximum for every assignment of the six independent fair bits.

No conclusion has yet been assumed. Final output will be a complete independent argument or a precise remaining gap, with actual-input hashes.

## Derived checkpoint

Write the low three class bits as a,b,c and the high three as d,e,f. For row signs u,v,w,t, the row score is a+b+c+4(d+e+f) plus half the character polynomial

    (a-c)u+(b-c)v+(a-b)uv
      +(1-u)(1+v)[(f-d)w+(e-d)t+(e-f)wt].

The bracket has maximum 0 when d=e=f and 2 otherwise. When it is 2, the distinguished low-sign pair (u,v)=(-1,1) always maximizes the whole polynomial, giving 8+2(b-a). When it is 0, the maximum is 0 if a=b=c and 2 otherwise. The independent three-bit cubes therefore give expected polynomial maximum 51/8, hence expected score 171/16. The complete proof is written independently in immutable `RECONSTRUCTION_v1.md`.
