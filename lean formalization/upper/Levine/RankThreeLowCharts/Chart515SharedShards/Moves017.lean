import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80954 : moveTest 80954 = true := by kernel_check_true
private theorem target80954 : target (flat 80954) = 30937 := of_decide_eq_true (by kernel_check_true)

private theorem move80955 : moveTest 80955 = true := by kernel_check_true
private theorem target80955 : target (flat 80955) = 30929 := of_decide_eq_true (by kernel_check_true)

private theorem move80956 : moveTest 80956 = true := by kernel_check_true
private theorem target80956 : target (flat 80956) = 30933 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 80954 ≤ a) (hi : a < 80957) :
    CheckedAddress a := by
  have choice : a = 80954 ∨ a = 80955 ∨ a = 80956 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80954]
    exact ⟨move80954, price30937⟩
  · unfold CheckedAddress
    rw [target80955]
    exact ⟨move80955, price30929⟩
  · unfold CheckedAddress
    rw [target80956]
    exact ⟨move80956, price30933⟩

end Levine.RankThreeLowCharts.Chart515
