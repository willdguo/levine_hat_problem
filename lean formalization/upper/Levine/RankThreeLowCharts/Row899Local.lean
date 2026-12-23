import Levine.RankThreeLowCharts.Chart899SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart899SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0899

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 899 0 = 101215 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 899 = 101288 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 101215 ≤ a) (hi : a < 101288) :
    CheckedAddress a := by
  by_cases h5 : a < 101255
  · by_cases h2 : a < 101231
    · by_cases h1 : a < 101223
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 101239
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 101247
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 101271
    · by_cases h6 : a < 101263
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 101279
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 101287
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 899 id < 116067)
    (h : address 899 id < RankThreeLowData.upper 899) :
    CheckedAddress (address 899 id) := by
  have eq : address 899 id = address 899 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked899Local : Checked (Archive.basis 3 899) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row899.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 899 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal899
    (row899.sound (by decide) tags899 terminal899 replay899) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index899.hits (RankThreeLowData.stars 899) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index899.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 899 localChecks id ordered f high


#print axioms checked899Local

end Levine.RankThreeLowCharts.Chart899
