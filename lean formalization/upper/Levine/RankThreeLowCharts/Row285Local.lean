import Levine.RankThreeLowCharts.Chart285SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart285SharedShards.Moves018
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0285

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 285 0 = 57327 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 285 = 57473 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 57327 ≤ a) (hi : a < 57473) :
    CheckedAddress a := by
  by_cases h9 : a < 57399
  · by_cases h4 : a < 57359
    · by_cases h2 : a < 57343
      · by_cases h1 : a < 57335
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 57351
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 57375
      · by_cases h5 : a < 57367
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 57383
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 57391
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h14 : a < 57439
    · by_cases h11 : a < 57415
      · by_cases h10 : a < 57407
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 57423
        · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 57431
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
    · by_cases h16 : a < 57455
      · by_cases h15 : a < 57447
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)
      · by_cases h17 : a < 57463
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 57471
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 285 id < 116067)
    (h : address 285 id < RankThreeLowData.upper 285) :
    CheckedAddress (address 285 id) := by
  have eq : address 285 id = address 285 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked285Local : Checked (Archive.basis 3 285) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row285.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 285 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal285
    (row285.sound (by decide) tags285 terminal285 replay285) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index285.hits (RankThreeLowData.stars 285) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index285.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 285 localChecks id ordered f high


#print axioms checked285Local

end Levine.RankThreeLowCharts.Chart285
