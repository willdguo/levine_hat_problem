import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1183SharedShards.Moves018
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1183

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1183 0 = 110304 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1183 = 110456 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 110304 ≤ a) (hi : a < 110456) :
    CheckedAddress a := by
  by_cases h9 : a < 110376
  · by_cases h4 : a < 110336
    · by_cases h2 : a < 110320
      · by_cases h1 : a < 110312
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 110328
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 110352
      · by_cases h5 : a < 110344
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 110360
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 110368
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h14 : a < 110416
    · by_cases h11 : a < 110392
      · by_cases h10 : a < 110384
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 110400
        · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 110408
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
    · by_cases h16 : a < 110432
      · by_cases h15 : a < 110424
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)
      · by_cases h17 : a < 110440
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 110448
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1183 id < 116067)
    (h : address 1183 id < RankThreeLowData.upper 1183) :
    CheckedAddress (address 1183 id) := by
  have eq : address 1183 id = address 1183 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1183Local : Checked (Archive.basis 3 1183) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1183.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1183 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1183
    (row1183.sound (by decide) tags1183 terminal1183 replay1183) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1183.hits (RankThreeLowData.stars 1183) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1183.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1183 localChecks id ordered f high


#print axioms checked1183Local

end Levine.RankThreeLowCharts.Chart1183
