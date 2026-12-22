import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves004
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves005
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves006
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves007
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves008
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves009
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves010
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves011
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves012
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves013
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves014
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves015
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves016
import Levine.RankThreeLowCharts.Chart1093LocalShards.Moves017
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1093

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1093 0 = 109087 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1093 = 109231 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 109087 ≤ a) (hi : a < 109231) :
    CheckedAddress a := by
  by_cases h9 : a < 109159
  · by_cases h4 : a < 109119
    · by_cases h2 : a < 109103
      · by_cases h1 : a < 109095
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 109111
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 109135
      · by_cases h5 : a < 109127
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 109143
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 109151
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h13 : a < 109191
    · by_cases h11 : a < 109175
      · by_cases h10 : a < 109167
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 109183
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
    · by_cases h15 : a < 109207
      · by_cases h14 : a < 109199
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 109215
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 109223
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1093 id < 116067)
    (h : address 1093 id < RankThreeLowData.upper 1093) :
    CheckedAddress (address 1093 id) := by
  have eq : address 1093 id = address 1093 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1093Local : Checked (Archive.basis 3 1093) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1093.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1093 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1093
    (row1093.sound (by decide) tags1093 terminal1093 replay1093) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1093.hits (RankThreeLowData.stars 1093) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1093.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1093 localChecks id ordered f high


#print axioms checked1093Local

end Levine.RankThreeLowCharts.Chart1093
