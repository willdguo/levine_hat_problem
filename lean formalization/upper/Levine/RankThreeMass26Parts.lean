import Levine.RankThreeMass26Signed

/-! Isolate each component of the original mass-26 Boolean receipt.
All implications are definitional unfoldings of the original test. -/
namespace Levine.RankThreeMass26Signed

open RankThreeCircuitCharts
open private layout from Levine.RankThreeMass26Signed
open private Receipt.row Receipt.extra Cell.check from Levine.RankThreeCircuitCharts

def pricePart (p : Receipt) : Bool :=
  (Receipt.row p).testWith (Receipt.extra p)

def cellPart (p : Receipt) (c : Cell) : Bool :=
  Cell.check c p.cube.val layout

theorem test_of_parts (p : Receipt)
    (hp : pricePart p = true)
    (hc : p.cells.all (cellPart p) = true) : test p = true := by
  exact Bool.and_eq_true_iff.mpr ⟨hp, hc⟩

end Levine.RankThreeMass26Signed
