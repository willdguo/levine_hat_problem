import Levine.RankThreeLowCharts.Chart278SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart278SharedShards.Moves020
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0278

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 278 0 = 56767 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 278 = 56929 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 56767 ≤ a) (hi : a < 56929) :
    CheckedAddress a := by
  by_cases h10 : a < 56847
  · by_cases h5 : a < 56807
    · by_cases h2 : a < 56783
      · by_cases h1 : a < 56775
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 56791
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 56799
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h7 : a < 56823
      · by_cases h6 : a < 56815
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 56831
        · exact moves7 _ (by omega) (by omega)
        · by_cases h9 : a < 56839
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
  · by_cases h15 : a < 56887
    · by_cases h12 : a < 56863
      · by_cases h11 : a < 56855
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 56871
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 56879
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
    · by_cases h18 : a < 56911
      · by_cases h16 : a < 56895
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 56903
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
      · by_cases h19 : a < 56919
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 56927
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 278 id < 116067)
    (h : address 278 id < RankThreeLowData.upper 278) :
    CheckedAddress (address 278 id) := by
  have eq : address 278 id = address 278 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked278Local : Checked (Archive.basis 3 278) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row278.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 278 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal278
    (row278.sound (by decide) tags278 terminal278 replay278) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index278.hits (RankThreeLowData.stars 278) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index278.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 278 localChecks id ordered f high


#print axioms checked278Local

end Levine.RankThreeLowCharts.Chart278
