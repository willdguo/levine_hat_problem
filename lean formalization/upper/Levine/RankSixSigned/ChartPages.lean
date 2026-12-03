import Levine.RankSixSigned.PageGeometry
import Levine.LowStarChart
import Levine.Quotient.Archive.Bases
import Levine.Quotient.CensusBoolean

/-! In rank-six quotient 251, five edge triples have even parity on every
vertex star. Each triple is a triangle on the common physical edge at label
2. The only formal labels outside those triangles are 1, 3, 5 and 7. -/
namespace Levine.RankSixSigned

open Anchor CutSpace GraphReduction QuotientBridge SpaceCensus
open private physical_tag from Levine.CensusStars

def leftPage : Fin 5 → Fin 15 := ![3,7,8,11,12]

def rightPage : Fin 5 → Fin 15 := ![5,9,10,13,14]

private def allowed (m : ℕ) := (List.finRange 5).all fun q =>
  m.testBit 1 == (m.testBit (leftPage q).val != m.testBit (rightPage q).val)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem patterns : (LowStarChart.candidates (Archive.basis 6 251)).all allowed = true := by
  kernel_check_true

/-- The five leaves may coincide. Each one differs from both common hubs. -/
theorem chart_pages {n : ℕ} (i j : Point → Fin n) (different : ∀ v, i v ≠ j v)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 6 251)) (q : Fin 5) :
    let a := i (numbered 1)
    let b := j (numbered 1)
    let c := (i (numbered (leftPage q)), j (numbered (leftPage q)))
    let d := (i (numbered (rightPage q)), j (numbered (rightPage q)))
    ∃ v, v ≠ a ∧ v ≠ b ∧
      ((connects c a v ∧ connects d b v) ∨ (connects c b v ∧ connects d a v)) := by
  dsimp only
  apply page_of_parity _ _ _ _ _ _ (different _) (different _) (different _)
  intro x
  obtain ⟨m, hm, reads⟩ := physical_tag _ i j x
    (image ▸ LinearMap.mem_range_self (projected i j) (vertex x))
  have ok := List.all_eq_true.mp patterns m ((LowStarChart.candidate_iff _ m).mpr hm)
  have atPage := beq_iff_eq.mp (List.all_eq_true.mp ok q (List.mem_finRange q))
  change m.testBit (1 : Fin 15).val = (m.testBit (leftPage q).val != m.testBit (rightPage q).val) at atPage
  rw [reads 1, reads (leftPage q), reads (rightPage q)] at atPage
  exact atPage

end Levine.RankSixSigned
