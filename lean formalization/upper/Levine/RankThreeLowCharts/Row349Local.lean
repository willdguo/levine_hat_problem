import Levine.RankThreeLowCharts.Chart349SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart349SharedShards.Moves020
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0349

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 349 0 = 62214 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 349 = 62378 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 62214 ≤ a) (hi : a < 62378) :
    CheckedAddress a := by
  by_cases h10 : a < 62294
  · by_cases h5 : a < 62254
    · by_cases h2 : a < 62230
      · by_cases h1 : a < 62222
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 62238
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 62246
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h7 : a < 62270
      · by_cases h6 : a < 62262
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 62278
        · exact moves7 _ (by omega) (by omega)
        · by_cases h9 : a < 62286
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
  · by_cases h15 : a < 62334
    · by_cases h12 : a < 62310
      · by_cases h11 : a < 62302
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 62318
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 62326
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
    · by_cases h18 : a < 62358
      · by_cases h16 : a < 62342
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 62350
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
      · by_cases h19 : a < 62366
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 62374
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 349 id < 116067)
    (h : address 349 id < RankThreeLowData.upper 349) :
    CheckedAddress (address 349 id) := by
  have eq : address 349 id = address 349 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked349Local : Checked (Archive.basis 3 349) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row349.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 349 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal349
    (row349.sound (by decide) tags349 terminal349 replay349) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index349.hits (RankThreeLowData.stars 349) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index349.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 349 localChecks id ordered f high


#print axioms checked349Local

end Levine.RankThreeLowCharts.Chart349
