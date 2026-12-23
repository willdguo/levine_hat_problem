import Levine.RankThreeLowCharts.Chart515SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart515SharedShards.Moves017
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0515

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 515 0 = 80818 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 515 = 80957 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 80818 ≤ a) (hi : a < 80957) :
    CheckedAddress a := by
  by_cases h9 : a < 80890
  · by_cases h4 : a < 80850
    · by_cases h2 : a < 80834
      · by_cases h1 : a < 80826
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 80842
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 80866
      · by_cases h5 : a < 80858
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 80874
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 80882
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h13 : a < 80922
    · by_cases h11 : a < 80906
      · by_cases h10 : a < 80898
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 80914
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
    · by_cases h15 : a < 80938
      · by_cases h14 : a < 80930
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 80946
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 80954
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 515 id < 116067)
    (h : address 515 id < RankThreeLowData.upper 515) :
    CheckedAddress (address 515 id) := by
  have eq : address 515 id = address 515 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked515Local : Checked (Archive.basis 3 515) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row515.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 515 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal515
    (row515.sound (by decide) tags515 terminal515 replay515) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index515.hits (RankThreeLowData.stars 515) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index515.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 515 localChecks id ordered f high


#print axioms checked515Local

end Levine.RankThreeLowCharts.Chart515
