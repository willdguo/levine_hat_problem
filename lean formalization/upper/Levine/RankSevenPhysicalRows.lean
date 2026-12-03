import Levine.RankSevenTetrahedralVerified

/-! These rank-seven price proofs apply to every diagram with the given
quotient image. The number of hats and the order of the endpoints are arbitrary. -/

namespace Levine.RankSeven.PhysicalRows

open SpaceCensus PhysicalChartRanks

/-- Rows covered by the marked tetrahedron calculation. -/
def additional : List (Fin 37) := TetrahedralVerified.tetrahedral

/-- All rank-seven rows covered by the assembled price proofs. -/
def rows : List (Fin 37) := additional ++ Verified.rows

theorem checked (k : Fin 37) (h : k ∈ rows) : Checked (Archive.basis 7 k.val) :=
  TetrahedralVerified.checked k h

/-- The six rank-seven cases left by the tetrahedron calculation. -/
theorem remaining :
    (List.finRange 37).filter (fun k => !rows.contains k) =
      [0, 2, 4, 13, 15, 16] :=
  TetrahedralVerified.remaining

end Levine.RankSeven.PhysicalRows
