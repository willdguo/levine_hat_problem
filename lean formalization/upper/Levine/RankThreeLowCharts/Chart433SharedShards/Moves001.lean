import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68950 : moveTest 68950 = true := by kernel_check_true
private theorem target68950 : target (flat 68950) = 24336 := of_decide_eq_true (by kernel_check_true)

private theorem move68951 : moveTest 68951 = true := by kernel_check_true
private theorem target68951 : target (flat 68951) = 24320 := of_decide_eq_true (by kernel_check_true)

private theorem move68952 : moveTest 68952 = true := by kernel_check_true
private theorem target68952 : target (flat 68952) = 24339 := of_decide_eq_true (by kernel_check_true)

private theorem move68953 : moveTest 68953 = true := by kernel_check_true
private theorem target68953 : target (flat 68953) = 24317 := of_decide_eq_true (by kernel_check_true)

private theorem move68954 : moveTest 68954 = true := by kernel_check_true
private theorem target68954 : target (flat 68954) = 24332 := of_decide_eq_true (by kernel_check_true)

private theorem move68955 : moveTest 68955 = true := by kernel_check_true
private theorem target68955 : target (flat 68955) = 24337 := of_decide_eq_true (by kernel_check_true)

private theorem move68956 : moveTest 68956 = true := by kernel_check_true
private theorem target68956 : target (flat 68956) = 24318 := of_decide_eq_true (by kernel_check_true)

private theorem move68957 : moveTest 68957 = true := by kernel_check_true
private theorem target68957 : target (flat 68957) = 24335 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 68950 ≤ a) (hi : a < 68958) :
    CheckedAddress a := by
  have choice : a = 68950 ∨ a = 68951 ∨ a = 68952 ∨ a = 68953 ∨ a = 68954 ∨ a = 68955 ∨ a = 68956 ∨ a = 68957 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68950]
    exact ⟨move68950, price24336⟩
  · unfold CheckedAddress
    rw [target68951]
    exact ⟨move68951, price24320⟩
  · unfold CheckedAddress
    rw [target68952]
    exact ⟨move68952, price24339⟩
  · unfold CheckedAddress
    rw [target68953]
    exact ⟨move68953, price24317⟩
  · unfold CheckedAddress
    rw [target68954]
    exact ⟨move68954, price24332⟩
  · unfold CheckedAddress
    rw [target68955]
    exact ⟨move68955, price24337⟩
  · unfold CheckedAddress
    rw [target68956]
    exact ⟨move68956, price24318⟩
  · unfold CheckedAddress
    rw [target68957]
    exact ⟨move68957, price24335⟩

end Levine.RankThreeLowCharts.Chart433
