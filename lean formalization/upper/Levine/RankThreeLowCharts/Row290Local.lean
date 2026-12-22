import Levine.RankThreeLowCharts.Chart290SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart290SharedShards.Moves020
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0290

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 290 0 = 58209 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 290 = 58377 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 58209 ≤ a) (hi : a < 58377) :
    CheckedAddress a := by
  by_cases h10 : a < 58289
  · by_cases h5 : a < 58249
    · by_cases h2 : a < 58225
      · by_cases h1 : a < 58217
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 58233
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 58241
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h7 : a < 58265
      · by_cases h6 : a < 58257
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 58273
        · exact moves7 _ (by omega) (by omega)
        · by_cases h9 : a < 58281
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
  · by_cases h15 : a < 58329
    · by_cases h12 : a < 58305
      · by_cases h11 : a < 58297
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 58313
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 58321
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
    · by_cases h18 : a < 58353
      · by_cases h16 : a < 58337
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 58345
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
      · by_cases h19 : a < 58361
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 58369
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 290 id < 116067)
    (h : address 290 id < RankThreeLowData.upper 290) :
    CheckedAddress (address 290 id) := by
  have eq : address 290 id = address 290 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked290Local : Checked (Archive.basis 3 290) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row290.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 290 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal290
    (row290.sound (by decide) tags290 terminal290 replay290) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index290.hits (RankThreeLowData.stars 290) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index290.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 290 localChecks id ordered f high


#print axioms checked290Local

end Levine.RankThreeLowCharts.Chart290
