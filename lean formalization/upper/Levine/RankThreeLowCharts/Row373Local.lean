import Levine.RankThreeLowCharts.Chart373SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart373SharedShards.Moves017
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0373

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 373 0 = 65363 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 373 = 65643 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 65363 ≤ a) (hi : a < 65643) :
    CheckedAddress a := by
  by_cases h9 : a < 65507
  · by_cases h4 : a < 65427
    · by_cases h2 : a < 65395
      · by_cases h1 : a < 65379
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 65411
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 65459
      · by_cases h5 : a < 65443
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 65475
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 65491
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h13 : a < 65571
    · by_cases h11 : a < 65539
      · by_cases h10 : a < 65523
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 65555
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
    · by_cases h15 : a < 65603
      · by_cases h14 : a < 65587
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 65619
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 65635
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 373 id < 116067)
    (h : address 373 id < RankThreeLowData.upper 373) :
    CheckedAddress (address 373 id) := by
  have eq : address 373 id = address 373 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked373Local : Checked (Archive.basis 3 373) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row373.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 373 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal373
    (row373.sound (by decide) tags373 terminal373 replay373) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index373.hits (RankThreeLowData.stars 373) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index373.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 373 localChecks id ordered f high


#print axioms checked373Local

end Levine.RankThreeLowCharts.Chart373
