import Levine.RankThreeLowCharts.Chart642SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart642SharedShards.Moves015
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0642

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 642 0 = 88849 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 642 = 88975 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 88849 ≤ a) (hi : a < 88975) :
    CheckedAddress a := by
  by_cases h8 : a < 88913
  · by_cases h4 : a < 88881
    · by_cases h2 : a < 88865
      · by_cases h1 : a < 88857
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 88873
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 88897
      · by_cases h5 : a < 88889
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 88905
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
  · by_cases h12 : a < 88945
    · by_cases h10 : a < 88929
      · by_cases h9 : a < 88921
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 88937
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
    · by_cases h14 : a < 88961
      · by_cases h13 : a < 88953
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 88969
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 642 id < 116067)
    (h : address 642 id < RankThreeLowData.upper 642) :
    CheckedAddress (address 642 id) := by
  have eq : address 642 id = address 642 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked642Local : Checked (Archive.basis 3 642) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row642.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 642 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal642
    (row642.sound (by decide) tags642 terminal642 replay642) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index642.hits (RankThreeLowData.stars 642) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index642.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 642 localChecks id ordered f high


#print axioms checked642Local

end Levine.RankThreeLowCharts.Chart642
