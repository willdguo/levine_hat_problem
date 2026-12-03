import Levine.RankFourHyperplanePricesChecks.Rows0
import Levine.RankFourHyperplanePricesChecks.Rows16
import Levine.RankFourHyperplanePricesChecks.Rows32
import Levine.RankFourHyperplanePricesChecks.Rows48
import Levine.RankFourHyperplanePricesChecks.Rows64
import Levine.RankFourHyperplanePricesChecks.Rows80
import Levine.RankFourHyperplanePricesChecks.Rows96
import Levine.RankFourHyperplanePricesChecks.Rows112
import Levine.RankFourHyperplanePricesChecks.Rows128

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
open private passed0 from Levine.RankFourHyperplanePricesChecks.Rows0
open private passed16 from Levine.RankFourHyperplanePricesChecks.Rows16
open private passed32 from Levine.RankFourHyperplanePricesChecks.Rows32
open private passed48 from Levine.RankFourHyperplanePricesChecks.Rows48
open private passed64 from Levine.RankFourHyperplanePricesChecks.Rows64
open private passed80 from Levine.RankFourHyperplanePricesChecks.Rows80
open private passed96 from Levine.RankFourHyperplanePricesChecks.Rows96
open private passed112 from Levine.RankFourHyperplanePricesChecks.Rows112
open private passed128 from Levine.RankFourHyperplanePricesChecks.Rows128
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def verifiedRows : List (Fin (Archive.count 4)) := [group0, group16, group32, group48, group64, group80, group96, group112, group128].flatten

theorem count : verifiedRows.length = 142 := by decide +kernel

theorem tested (k : Fin (Archive.count 4)) (sel : selected k.val = true) : test k.val = true := by
  have contains : ∀ j : Fin (Archive.count 4), selected j.val = true → j ∈ verifiedRows := by
    decide +kernel
  obtain ⟨xs, used, mem⟩ := List.mem_flatten.mp (contains k sel)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at used
  rcases used with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed128 k mem)).2

theorem checked (k : Fin (Archive.count 4)) (sel : selected k.val = true) :
    Checked (Archive.basis 4 k.val) := by
  intro n
  exact checked_of_test k sel (tested k sel)

end Levine.RankFourHyperplanePrices
