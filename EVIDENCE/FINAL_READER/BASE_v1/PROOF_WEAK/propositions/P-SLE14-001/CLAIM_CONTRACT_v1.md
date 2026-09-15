# Claim contract — R-WALSH s-at-most-fourteen theorem v1

## Statement and hypotheses

Use exactly the objects and conventions of STATEMENT.md. For a partition \(\Pi\) of all thirty
distinct affine columns, define
\[
s_\Pi=\left|\left\{a\in\mathbb F_2^4\setminus\{0\}:
\Pi(a,0)\ne\Pi(a,1)\right\}\right|.
\]

The exact contracted claim is
\[
\boxed{\forall\Pi,\quad s_\Pi\le14\Longrightarrow
A_4(\Pi)\le\frac{171}{16}.}
\]

The quantifier includes every \(1\le C\le30\), every arrangement of nonempty classes, every
shared class-bit identification, loops and parallel class edges, all class-bit states, and all
sixteen rows including zero. The complementary tokens \((a,0)\) and \((a,1)\) remain distinct
objects even when they occupy one class.

## Required outputs and edge cases

A complete argument must:

1. derive the exact class-incidence identity with the correct tail/head ownership and loop
   treatment;
2. cover disjointly and exhaustively \(s\le12\), \(s=13\), and \(s=14\);
3. preserve original global class-bit identities under every frequency-subspace restriction;
4. justify every finite domain, symmetry, rank split, pruning or lower-bound step and bind any
   computer-assisted lemma to exact source, output, certificate, and resource limits; and
5. state explicitly that the claim excludes \(s=15\), does not prove the universal conjecture,
   and does not imply the \(V_2\) bound.

## Object identity and quantifier boundaries

- A loop label means only that its two distinct affine tokens share one class.
- A nonloop label is one oriented edge from the class containing \((a,0)\) to the class containing
  \((a,1)\).
- Restrictions delete absent class intersections but never merge distinct global classes.
- Any local row space must be proved to coincide with all functionals on the restricted frequency
  subspace.
- A finite certificate must establish the stated universal finite lemma, not only tested examples
  or a fixed graph.

## Dependencies

Promoted mathematical dependencies: none. The exact finite sources, outputs, and certificates
bound by candidate R-WALSH-sle14_v1 are internal parts of that candidate proof, not promoted
premises.
