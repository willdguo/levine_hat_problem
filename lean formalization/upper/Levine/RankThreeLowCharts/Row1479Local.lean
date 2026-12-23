import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1479SharedShards.Moves018
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1479

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1479 0 = 115205 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1479 = 115357 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 115205 ≤ a) (hi : a < 115357) :
    CheckedAddress a := by
  by_cases h9 : a < 115277
  · by_cases h4 : a < 115237
    · by_cases h2 : a < 115221
      · by_cases h1 : a < 115213
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 115229
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 115253
      · by_cases h5 : a < 115245
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 115261
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 115269
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h14 : a < 115317
    · by_cases h11 : a < 115293
      · by_cases h10 : a < 115285
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 115301
        · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 115309
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
    · by_cases h16 : a < 115333
      · by_cases h15 : a < 115325
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)
      · by_cases h17 : a < 115341
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 115349
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1479 id < 116067)
    (h : address 1479 id < RankThreeLowData.upper 1479) :
    CheckedAddress (address 1479 id) := by
  have eq : address 1479 id = address 1479 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1479Local : Checked (Archive.basis 3 1479) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1479.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1479 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1479
    (row1479.sound (by decide) tags1479 terminal1479 replay1479) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1479.hits (RankThreeLowData.stars 1479) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1479.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1479 localChecks id ordered f high


#print axioms checked1479Local

end Levine.RankThreeLowCharts.Chart1479
