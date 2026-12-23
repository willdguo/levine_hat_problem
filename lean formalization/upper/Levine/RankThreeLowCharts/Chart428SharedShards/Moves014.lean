import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68107 : moveTest 68107 = true := by kernel_check_true
private theorem target68107 : target (flat 68107) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68108 : moveTest 68108 = true := by kernel_check_true
private theorem target68108 : target (flat 68108) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68109 : moveTest 68109 = true := by kernel_check_true
private theorem target68109 : target (flat 68109) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68110 : moveTest 68110 = true := by kernel_check_true
private theorem target68110 : target (flat 68110) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68111 : moveTest 68111 = true := by kernel_check_true
private theorem target68111 : target (flat 68111) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68112 : moveTest 68112 = true := by kernel_check_true
private theorem target68112 : target (flat 68112) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68113 : moveTest 68113 = true := by kernel_check_true
private theorem target68113 : target (flat 68113) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68114 : moveTest 68114 = true := by kernel_check_true
private theorem target68114 : target (flat 68114) = 24100 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 68107 ≤ a) (hi : a < 68115) :
    CheckedAddress a := by
  have choice : a = 68107 ∨ a = 68108 ∨ a = 68109 ∨ a = 68110 ∨ a = 68111 ∨ a = 68112 ∨ a = 68113 ∨ a = 68114 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68107]
    exact ⟨move68107, price24087⟩
  · unfold CheckedAddress
    rw [target68108]
    exact ⟨move68108, price24087⟩
  · unfold CheckedAddress
    rw [target68109]
    exact ⟨move68109, price24090⟩
  · unfold CheckedAddress
    rw [target68110]
    exact ⟨move68110, price24090⟩
  · unfold CheckedAddress
    rw [target68111]
    exact ⟨move68111, price24093⟩
  · unfold CheckedAddress
    rw [target68112]
    exact ⟨move68112, price24097⟩
  · unfold CheckedAddress
    rw [target68113]
    exact ⟨move68113, price24097⟩
  · unfold CheckedAddress
    rw [target68114]
    exact ⟨move68114, price24100⟩

end Levine.RankThreeLowCharts.Chart428
