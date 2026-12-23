import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49949 : moveTest 49949 = true := by kernel_check_true
private theorem target49949 : target (flat 49949) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49950 : moveTest 49950 = true := by kernel_check_true
private theorem target49950 : target (flat 49950) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move49951 : moveTest 49951 = true := by kernel_check_true
private theorem target49951 : target (flat 49951) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49952 : moveTest 49952 = true := by kernel_check_true
private theorem target49952 : target (flat 49952) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49953 : moveTest 49953 = true := by kernel_check_true
private theorem target49953 : target (flat 49953) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49954 : moveTest 49954 = true := by kernel_check_true
private theorem target49954 : target (flat 49954) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49955 : moveTest 49955 = true := by kernel_check_true
private theorem target49955 : target (flat 49955) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49956 : moveTest 49956 = true := by kernel_check_true
private theorem target49956 : target (flat 49956) = 17099 := of_decide_eq_true (by kernel_check_true)

theorem moves33 (a : ℕ) (lo : 49949 ≤ a) (hi : a < 49957) :
    CheckedAddress a := by
  have choice : a = 49949 ∨ a = 49950 ∨ a = 49951 ∨ a = 49952 ∨ a = 49953 ∨ a = 49954 ∨ a = 49955 ∨ a = 49956 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49949]
    exact ⟨move49949, price17092⟩
  · unfold CheckedAddress
    rw [target49950]
    exact ⟨move49950, price17103⟩
  · unfold CheckedAddress
    rw [target49951]
    exact ⟨move49951, price17099⟩
  · unfold CheckedAddress
    rw [target49952]
    exact ⟨move49952, price17101⟩
  · unfold CheckedAddress
    rw [target49953]
    exact ⟨move49953, price17100⟩
  · unfold CheckedAddress
    rw [target49954]
    exact ⟨move49954, price17098⟩
  · unfold CheckedAddress
    rw [target49955]
    exact ⟨move49955, price17102⟩
  · unfold CheckedAddress
    rw [target49956]
    exact ⟨move49956, price17099⟩

end Levine.RankThreeLowCharts.Chart242
