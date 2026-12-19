import Levine.RankSevenTwo.FullTree
import Levine.LocalDoubleParity

/-! The cut mask and the graphic-minor test both consult the same
2,048 incidence rows. Doubling the row at each binary coordinate
agrees with the standard calculation on every input. -/
namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions PhysicalCutMasks
open private cached from Levine.RankSevenTwo.Quick

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def row (a : Cells 7) := LocalDoubleCut.Parity.bits a.val 11

private theorem agrees : row = ChartPackedColumns.normal 7 :=
  funext (by decide +kernel)

private def inspect (f : Cells 7 → ℕ) (m : ℕ) : Bool :=
  let v := page66.lookup m
  if v.testBit 0 then page66.remaining[v/2]? == some m
  else (Page.unpack 7 v).quick cached (edgeColumn f (field 2)) m

def quickPath := Exceptions.residual 66 (page66.exceptional 66)
  (fun path => path.length == 7 && inspect row (leafMask 7 row 66 path)) 3

theorem graph_of_quick {n : ℕ} {path : List ℕ}
    (ok : blocks 66 quickPath n path = true) : blocks 66 graphPath n path = true := by
  unfold quickPath at ok
  rw [agrees] at ok
  exact ok

end Levine.RankSeven.Two.Full
