import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20272 : moveTest 20272 = true := by kernel_check_true
private theorem target20272 : target (flat 20272) = 3862 := of_decide_eq_true (by kernel_check_true)

private theorem move20273 : moveTest 20273 = true := by kernel_check_true
private theorem target20273 : target (flat 20273) = 3850 := of_decide_eq_true (by kernel_check_true)

private theorem move20274 : moveTest 20274 = true := by kernel_check_true
private theorem target20274 : target (flat 20274) = 3892 := of_decide_eq_true (by kernel_check_true)

private theorem move20275 : moveTest 20275 = true := by kernel_check_true
private theorem target20275 : target (flat 20275) = 3877 := of_decide_eq_true (by kernel_check_true)

private theorem move20276 : moveTest 20276 = true := by kernel_check_true
private theorem target20276 : target (flat 20276) = 3914 := of_decide_eq_true (by kernel_check_true)

private theorem move20277 : moveTest 20277 = true := by kernel_check_true
private theorem target20277 : target (flat 20277) = 3865 := of_decide_eq_true (by kernel_check_true)

private theorem move20278 : moveTest 20278 = true := by kernel_check_true
private theorem target20278 : target (flat 20278) = 3876 := of_decide_eq_true (by kernel_check_true)

private theorem move20279 : moveTest 20279 = true := by kernel_check_true
private theorem target20279 : target (flat 20279) = 3913 := of_decide_eq_true (by kernel_check_true)

private theorem move20280 : moveTest 20280 = true := by kernel_check_true
private theorem target20280 : target (flat 20280) = 3876 := of_decide_eq_true (by kernel_check_true)

private theorem move20281 : moveTest 20281 = true := by kernel_check_true
private theorem target20281 : target (flat 20281) = 3913 := of_decide_eq_true (by kernel_check_true)

private theorem move20282 : moveTest 20282 = true := by kernel_check_true
private theorem target20282 : target (flat 20282) = 3854 := of_decide_eq_true (by kernel_check_true)

private theorem move20283 : moveTest 20283 = true := by kernel_check_true
private theorem target20283 : target (flat 20283) = 3896 := of_decide_eq_true (by kernel_check_true)

private theorem move20284 : moveTest 20284 = true := by kernel_check_true
private theorem target20284 : target (flat 20284) = 3864 := of_decide_eq_true (by kernel_check_true)

private theorem move20285 : moveTest 20285 = true := by kernel_check_true
private theorem target20285 : target (flat 20285) = 3903 := of_decide_eq_true (by kernel_check_true)

private theorem move20286 : moveTest 20286 = true := by kernel_check_true
private theorem target20286 : target (flat 20286) = 3864 := of_decide_eq_true (by kernel_check_true)

private theorem move20287 : moveTest 20287 = true := by kernel_check_true
private theorem target20287 : target (flat 20287) = 3903 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 20272 ≤ a) (hi : a < 20288) :
    CheckedAddress a := by
  have choice : a = 20272 ∨ a = 20273 ∨ a = 20274 ∨ a = 20275 ∨ a = 20276 ∨ a = 20277 ∨ a = 20278 ∨ a = 20279 ∨ a = 20280 ∨ a = 20281 ∨ a = 20282 ∨ a = 20283 ∨ a = 20284 ∨ a = 20285 ∨ a = 20286 ∨ a = 20287 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20272]
    exact ⟨move20272, price3862⟩
  · unfold CheckedAddress
    rw [target20273]
    exact ⟨move20273, price3850⟩
  · unfold CheckedAddress
    rw [target20274]
    exact ⟨move20274, price3892⟩
  · unfold CheckedAddress
    rw [target20275]
    exact ⟨move20275, price3877⟩
  · unfold CheckedAddress
    rw [target20276]
    exact ⟨move20276, price3914⟩
  · unfold CheckedAddress
    rw [target20277]
    exact ⟨move20277, price3865⟩
  · unfold CheckedAddress
    rw [target20278]
    exact ⟨move20278, price3876⟩
  · unfold CheckedAddress
    rw [target20279]
    exact ⟨move20279, price3913⟩
  · unfold CheckedAddress
    rw [target20280]
    exact ⟨move20280, price3876⟩
  · unfold CheckedAddress
    rw [target20281]
    exact ⟨move20281, price3913⟩
  · unfold CheckedAddress
    rw [target20282]
    exact ⟨move20282, price3854⟩
  · unfold CheckedAddress
    rw [target20283]
    exact ⟨move20283, price3896⟩
  · unfold CheckedAddress
    rw [target20284]
    exact ⟨move20284, price3864⟩
  · unfold CheckedAddress
    rw [target20285]
    exact ⟨move20285, price3903⟩
  · unfold CheckedAddress
    rw [target20286]
    exact ⟨move20286, price3864⟩
  · unfold CheckedAddress
    rw [target20287]
    exact ⟨move20287, price3903⟩

end Levine.RankThreeLowCharts.Chart47
