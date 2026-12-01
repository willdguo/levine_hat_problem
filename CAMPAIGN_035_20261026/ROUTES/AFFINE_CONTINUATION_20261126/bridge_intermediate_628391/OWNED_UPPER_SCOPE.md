# Scope addendum for the western portion of the upper coefficient band

After the main scope review, `wings/third/bridge_cover.geometry()` returned 402 selected closed cells and zero uncovered rectangles for $[0.865,0.8775]\times[1/2,1]$. I inspected the selection and dispatch only, without running a numerical worker. The geometry summary SHA-256 was `5c982a6ff3d4cc3076addae98e7a113e67341499e0ec4f711c2411f5882ce1c6`; the detection and exact pricing code in `wings/third/verify_bridge.py` had SHA-256 `abd126353583dc1efcdc70896102c776af052c6f08c6bdd2c4484e712ce19885`.

- There were 57 analytic slices: 56 paid and one thinning. Their displayed upper must be at most $b=628391/10^6$.
- There were 320 inherited numerical leaves priced at $s_0=201/320$: 180 density, 115 rich, eleven archive, seven oriented, five pair, one native and one matched.
- There were 25 bridge numerical leaves priced at $b$: ten rich, six density, five pair, three matched and one oriented.

The dispatch assigns $b$ to sources beginning with `bridge/` and $s_0$ to inherited sources. It sets both model target globals for each numerical record and reconstructs the box at that premise before integer pricing. If it removes supplemental rows, it recomputes the reduced witness on the new full system and requires its new bound to be at most $b$. None of the selected source families uses an upper bound on the signed score, an orientation coin, a Fano case split or a positive assumed line floor. The same maximizing-orientation argument from SCOPE.md therefore applies on this remaining band. This closes the scope question for the selected geometry, independently of when its full fresh-pricing receipt is produced.
