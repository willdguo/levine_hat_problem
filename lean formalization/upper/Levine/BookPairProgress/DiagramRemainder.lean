import Levine.BookPairProgress.CurrentCases
import Levine.BookPairProgress.ResidualPricesExistingArithmetic
import Levine.BookPairProgress.ResidualPricesNewArithmetic
import Levine.ResidualTransfers.Row0000
import Levine.ResidualTransfers.Row0002
import Levine.ResidualTransfers.Row0003
import Levine.ResidualTransfers.Row0004
import Levine.ResidualTransfers.Row0006
import Levine.ResidualTransfers.Row0007
import Levine.ResidualTransfers.Row0008
import Levine.ResidualTransfers.Row0009
import Levine.ResidualTransfers.Row0010
import Levine.ResidualTransfers.Row0011
import Levine.ResidualTransfers.Row0012
import Levine.ResidualTransfers.Row0013
import Levine.ResidualTransfers.Row0014
import Levine.ResidualTransfers.Row0015
import Levine.ResidualTransfers.Row0016
import Levine.ResidualTransfers.Row0017
import Levine.ResidualTransfers.Row0018
import Levine.ResidualTransfers.Row0019
import Levine.ResidualTransfers.Row0020
import Levine.ResidualTransfers.Row0021
import Levine.ResidualTransfers.Row0022
import Levine.ResidualTransfers.Row0023
import Levine.ResidualTransfers.Row0024
import Levine.ResidualTransfers.Row0031
import Levine.ResidualTransfers.Row0032
import Levine.ResidualTransfers.Row0033
import Levine.ResidualTransfers.Row0034
import Levine.ResidualTransfers.Row0035
import Levine.ResidualTransfers.Row0036
import Levine.ResidualTransfers.Row0037
import Levine.ResidualTransfers.Row0038
import Levine.ResidualTransfers.Row0039
import Levine.ResidualTransfers.Row0040
import Levine.ResidualTransfers.Row0041
import Levine.ResidualTransfers.Row0042
import Levine.ResidualTransfers.Row0043
import Levine.ResidualTransfers.Row0044
import Levine.ResidualTransfers.Row8131
import Levine.ResidualTransfers.Row8133
import Levine.ResidualTransfers.Row8227
import Levine.ResidualTransfers.Row8228
import Levine.ResidualTransfers.Row8230

/-! Remove a catalogue index only after proving that its price covers
every placement. The count is taken after filtering the actual list,
so repeated indices cannot improve it. -/
namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def transfers : List (Fin 8371) := [0, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 8131, 8133, 8227, 8228, 8230]

private theorem transferred : AllPriced transfers :=
  ⟨ResidualTransfers.Row0000.priced,
    ResidualTransfers.Row0002.priced,
    ResidualTransfers.Row0003.priced,
    ResidualTransfers.Row0004.priced,
    ResidualTransfers.Row0006.priced,
    ResidualTransfers.Row0007.priced,
    ResidualTransfers.Row0008.priced,
    ResidualTransfers.Row0009.priced,
    ResidualTransfers.Row0010.priced,
    ResidualTransfers.Row0011.priced,
    ResidualTransfers.Row0012.priced,
    ResidualTransfers.Row0013.priced,
    ResidualTransfers.Row0014.priced,
    ResidualTransfers.Row0015.priced,
    ResidualTransfers.Row0016.priced,
    ResidualTransfers.Row0017.priced,
    ResidualTransfers.Row0018.priced,
    ResidualTransfers.Row0019.priced,
    ResidualTransfers.Row0020.priced,
    ResidualTransfers.Row0021.priced,
    ResidualTransfers.Row0022.priced,
    ResidualTransfers.Row0023.priced,
    ResidualTransfers.Row0024.priced,
    ResidualTransfers.Row0031.priced,
    ResidualTransfers.Row0032.priced,
    ResidualTransfers.Row0033.priced,
    ResidualTransfers.Row0034.priced,
    ResidualTransfers.Row0035.priced,
    ResidualTransfers.Row0036.priced,
    ResidualTransfers.Row0037.priced,
    ResidualTransfers.Row0038.priced,
    ResidualTransfers.Row0039.priced,
    ResidualTransfers.Row0040.priced,
    ResidualTransfers.Row0041.priced,
    ResidualTransfers.Row0042.priced,
    ResidualTransfers.Row0043.priced,
    ResidualTransfers.Row0044.priced,
    ResidualTransfers.Row8131.priced,
    ResidualTransfers.Row8133.priced,
    ResidualTransfers.Row8227.priced,
    ResidualTransfers.Row8228.priced,
    ResidualTransfers.Row8230.priced,
    True.intro⟩

private def coveredRows :=
  ResidualPricesExistingArithmetic.rows ++ ResidualPricesNewArithmetic.rows ++ transfers

private theorem coveredPrices : AllPriced coveredRows :=
  (ResidualPricesExistingArithmetic.prices.append
    ResidualPricesNewArithmetic.prices).append transferred

def outstanding := currentDiagrams.filter (fun j => j ∉ coveredRows)

theorem outstanding_count : outstanding.length = 1 := by decide +kernel

theorem outstanding_distinct : outstanding.Nodup := current_diagrams_distinct.filter _

theorem of_outstanding
    (rest : ∀ j : Fin 8371, j ∈ outstanding → (catalogue j).Low ∨ (catalogue j).Priced)
    (j : Fin 8371) (mem : j ∈ currentDiagrams) : (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases h : j ∈ coveredRows
  · exact Or.inr (coveredPrices.atIndex j h)
  exact rest j (List.mem_filter.mpr ⟨mem, decide_eq_true h⟩)

end Levine.BookPair.Verified
