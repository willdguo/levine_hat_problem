import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106719 : moveTest 106719 = true := by kernel_check_true
private theorem target106719 : target (flat 106719) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106720 : moveTest 106720 = true := by kernel_check_true
private theorem target106720 : target (flat 106720) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106721 : moveTest 106721 = true := by kernel_check_true
private theorem target106721 : target (flat 106721) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106722 : moveTest 106722 = true := by kernel_check_true
private theorem target106722 : target (flat 106722) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106723 : moveTest 106723 = true := by kernel_check_true
private theorem target106723 : target (flat 106723) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106724 : moveTest 106724 = true := by kernel_check_true
private theorem target106724 : target (flat 106724) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106725 : moveTest 106725 = true := by kernel_check_true
private theorem target106725 : target (flat 106725) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106726 : moveTest 106726 = true := by kernel_check_true
private theorem target106726 : target (flat 106726) = 45346 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 106719 ≤ a) (hi : a < 106727) :
    CheckedAddress a := by
  have choice : a = 106719 ∨ a = 106720 ∨ a = 106721 ∨ a = 106722 ∨ a = 106723 ∨ a = 106724 ∨ a = 106725 ∨ a = 106726 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106719]
    exact ⟨move106719, price45339⟩
  · unfold CheckedAddress
    rw [target106720]
    exact ⟨move106720, price45338⟩
  · unfold CheckedAddress
    rw [target106721]
    exact ⟨move106721, price45325⟩
  · unfold CheckedAddress
    rw [target106722]
    exact ⟨move106722, price45328⟩
  · unfold CheckedAddress
    rw [target106723]
    exact ⟨move106723, price45342⟩
  · unfold CheckedAddress
    rw [target106724]
    exact ⟨move106724, price45329⟩
  · unfold CheckedAddress
    rw [target106725]
    exact ⟨move106725, price45327⟩
  · unfold CheckedAddress
    rw [target106726]
    exact ⟨move106726, price45346⟩

end Levine.RankThreeLowCharts.Chart1037
