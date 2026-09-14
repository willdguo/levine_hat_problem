# SUPPORT-LOSS-001 early reconstruction argument v1

Status: candidate working argument, saved before the complete proof is developed.

Inputs: exactly the three files and hashes in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`; no promoted dependencies.

Represent each nonzero frequency by an edge joining the two distinct classes of its complementary tokens. For a class-bit assignment, an edge with equal endpoint bits contributes only a constant to the row score. An edge with unequal endpoint bits contributes one selected affine bit. Thus row dependence is described by the cut edges of the class graph. A global maximizing row supplies a comparison row in every hyperplane. Every frequency lies in exactly seven hyperplanes, so the support loss is a sum of nonnegative integer local improvements.

The intended elementary route is to find a small binary frequency dependency whose cut-edge signs force some hyperplane improvement for every global maximizing row, on a class-bit event of uniformly bounded probability. The brief suggests binary frequency addition; triples `a,b,a+b` are therefore the initial dependency to examine. Any event probability must be taken in the original independent class bits, including repeated class labels, disconnected graphs, and absent local classes.

Nothing in this early note claims that the needed obstruction or probability bound has yet been established. The immutable reconstruction will supply all details or explicitly identify any unresolved gap.
