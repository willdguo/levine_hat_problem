import Levine.RankThreeLowCharts.Chart504SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart504SharedShards.Moves021
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0504

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 504 0 = 79680 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 504 = 79856 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 79680 ≤ a) (hi : a < 79856) :
    CheckedAddress a := by
  by_cases h11 : a < 79768
  · by_cases h5 : a < 79720
    · by_cases h2 : a < 79696
      · by_cases h1 : a < 79688
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 79704
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 79712
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h8 : a < 79744
      · by_cases h6 : a < 79728
        · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 79736
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 79752
        · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 79760
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
  · by_cases h16 : a < 79808
    · by_cases h13 : a < 79784
      · by_cases h12 : a < 79776
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 79792
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 79800
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
    · by_cases h19 : a < 79832
      · by_cases h17 : a < 79816
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 79824
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)
      · by_cases h20 : a < 79840
        · exact moves19 _ (by omega) (by omega)
        · by_cases h21 : a < 79848
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 504 id < 116067)
    (h : address 504 id < RankThreeLowData.upper 504) :
    CheckedAddress (address 504 id) := by
  have eq : address 504 id = address 504 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked504Local : Checked (Archive.basis 3 504) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row504.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 504 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal504
    (row504.sound (by decide) tags504 terminal504 replay504) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index504.hits (RankThreeLowData.stars 504) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index504.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 504 localChecks id ordered f high


#print axioms checked504Local

end Levine.RankThreeLowCharts.Chart504
