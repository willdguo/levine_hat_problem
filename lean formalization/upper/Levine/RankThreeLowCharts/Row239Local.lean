import Levine.RankThreeLowCharts.Chart239SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart239SharedShards.Moves019
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0239

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 239 0 = 48392 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 239 = 48706 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 48392 ≤ a) (hi : a < 48706) :
    CheckedAddress a := by
  by_cases h10 : a < 48552
  · by_cases h5 : a < 48472
    · by_cases h2 : a < 48424
      · by_cases h1 : a < 48408
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 48440
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 48456
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h7 : a < 48504
      · by_cases h6 : a < 48488
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 48520
        · exact moves7 _ (by omega) (by omega)
        · by_cases h9 : a < 48536
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
  · by_cases h15 : a < 48632
    · by_cases h12 : a < 48584
      · by_cases h11 : a < 48568
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 48600
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 48616
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
    · by_cases h17 : a < 48664
      · by_cases h16 : a < 48648
        · exact moves15 _ (by omega) (by omega)
        · exact moves16 _ (by omega) (by omega)
      · by_cases h18 : a < 48680
        · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 48696
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 239 id < 116067)
    (h : address 239 id < RankThreeLowData.upper 239) :
    CheckedAddress (address 239 id) := by
  have eq : address 239 id = address 239 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked239Local : Checked (Archive.basis 3 239) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row239.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 239 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal239
    (row239.sound (by decide) tags239 terminal239 replay239) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index239.hits (RankThreeLowData.stars 239) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index239.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 239 localChecks id ordered f high


#print axioms checked239Local

end Levine.RankThreeLowCharts.Chart239
