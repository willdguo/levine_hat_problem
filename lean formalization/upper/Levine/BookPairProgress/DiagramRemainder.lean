import Levine.BookPairProgress.CurrentCases
import Levine.BookPairProgress.ResidualPricesExistingArithmetic
import Levine.BookPairProgress.ResidualPricesNewArithmetic
import Levine.ResidualTransfers.Row0002
import Levine.ResidualTransfers.Row0011
import Levine.ResidualTransfers.Row0012
import Levine.ResidualTransfers.Row0014
import Levine.ResidualTransfers.Row0019
import Levine.ResidualTransfers.Row0040
import Levine.ResidualTransfers.Row0044

/-! Remove a catalogue index only after proving that its price covers
every placement. The count is taken after filtering the actual list,
so repeated indices cannot improve it. -/
namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def transfers : List (Fin 8371) := [2, 11, 12, 14, 19, 40, 44]

private theorem transferred : AllPriced transfers :=
  ⟨ResidualTransfers.Row0002.priced,
    ResidualTransfers.Row0011.priced,
    ResidualTransfers.Row0012.priced,
    ResidualTransfers.Row0014.priced,
    ResidualTransfers.Row0019.priced,
    ResidualTransfers.Row0040.priced,
    ResidualTransfers.Row0044.priced,
    True.intro⟩

private def coveredRows :=
  ResidualPricesExistingArithmetic.rows ++ ResidualPricesNewArithmetic.rows ++ transfers

private theorem coveredPrices : AllPriced coveredRows :=
  (ResidualPricesExistingArithmetic.prices.append
    ResidualPricesNewArithmetic.prices).append transferred

def outstanding := currentDiagrams.filter (fun j => j ∉ coveredRows)

theorem outstanding_count : outstanding.length = 36 := by decide +kernel

theorem outstanding_distinct : outstanding.Nodup := current_diagrams_distinct.filter _

theorem of_outstanding
    (rest : ∀ j : Fin 8371, j ∈ outstanding → (catalogue j).Low ∨ (catalogue j).Priced)
    (j : Fin 8371) (mem : j ∈ currentDiagrams) : (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases h : j ∈ coveredRows
  · exact Or.inr (coveredPrices.atIndex j h)
  exact rest j (List.mem_filter.mpr ⟨mem, decide_eq_true h⟩)

end Levine.BookPair.Verified
