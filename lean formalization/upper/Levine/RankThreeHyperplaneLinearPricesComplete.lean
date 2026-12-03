import Levine.RankThreeHyperplaneLinearPricesChecks.Rows0
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows16
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows32
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows48
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows64
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows80
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows96
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows112
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows128
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows144
import Levine.RankThreeHyperplaneLinearPricesChecks.Rows160

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
open private passed0 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows0
open private passed16 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows16
open private passed32 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows32
open private passed48 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows48
open private passed64 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows64
open private passed80 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows80
open private passed96 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows96
open private passed112 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows112
open private passed128 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows128
open private passed144 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows144
open private passed160 from Levine.RankThreeHyperplaneLinearPricesChecks.Rows160
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def verifiedRows : List (Fin (Archive.count 3)) := [group0, group16, group32, group48, group64, group80, group96, group112, group128, group144, group160].flatten

theorem count : verifiedRows.length = 162 := by decide +kernel

theorem tested (k : Fin (Archive.count 3)) (sel : selected k.val = true) : test k.val = true := by
  have contains : ∀ j : Fin (Archive.count 3), selected j.val = true → j ∈ verifiedRows := by
    decide +kernel
  obtain ⟨xs, used, mem⟩ := List.mem_flatten.mp (contains k sel)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at used
  rcases used with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed128 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed144 k mem)).2
  · exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed160 k mem)).2

theorem checked (k : Fin (Archive.count 3)) (sel : selected k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  intro n
  exact checked_of_test k sel (tested k sel)

end Levine.RankThreeHyperplaneLinearPrices
