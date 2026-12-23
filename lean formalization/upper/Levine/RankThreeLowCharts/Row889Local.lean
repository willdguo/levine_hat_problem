import Levine.RankThreeLowCharts.Chart889SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart889SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0889

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 889 0 = 100078 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 889 = 100129 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 100078 ≤ a) (hi : a < 100129) :
    CheckedAddress a := by
  by_cases h3 : a < 100102
  · by_cases h1 : a < 100086
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 100094
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 100118
    · by_cases h4 : a < 100110
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 100126
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 889 id < 116067)
    (h : address 889 id < RankThreeLowData.upper 889) :
    CheckedAddress (address 889 id) := by
  have eq : address 889 id = address 889 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked889Local : Checked (Archive.basis 3 889) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row889.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 889 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal889
    (row889.sound (by decide) tags889 terminal889 replay889) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index889.hits (RankThreeLowData.stars 889) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index889.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 889 localChecks id ordered f high


#print axioms checked889Local

end Levine.RankThreeLowCharts.Chart889
