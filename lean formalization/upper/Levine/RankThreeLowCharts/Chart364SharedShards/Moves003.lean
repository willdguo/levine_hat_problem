import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62573 : moveTest 62573 = true := by kernel_check_true
private theorem target62573 : target (flat 62573) = 21190 := of_decide_eq_true (by kernel_check_true)

private theorem move62574 : moveTest 62574 = true := by kernel_check_true
private theorem target62574 : target (flat 62574) = 21247 := of_decide_eq_true (by kernel_check_true)

private theorem move62575 : moveTest 62575 = true := by kernel_check_true
private theorem target62575 : target (flat 62575) = 21244 := of_decide_eq_true (by kernel_check_true)

private theorem move62576 : moveTest 62576 = true := by kernel_check_true
private theorem target62576 : target (flat 62576) = 21224 := of_decide_eq_true (by kernel_check_true)

private theorem move62577 : moveTest 62577 = true := by kernel_check_true
private theorem target62577 : target (flat 62577) = 21245 := of_decide_eq_true (by kernel_check_true)

private theorem move62578 : moveTest 62578 = true := by kernel_check_true
private theorem target62578 : target (flat 62578) = 21213 := of_decide_eq_true (by kernel_check_true)

private theorem move62579 : moveTest 62579 = true := by kernel_check_true
private theorem target62579 : target (flat 62579) = 21250 := of_decide_eq_true (by kernel_check_true)

private theorem move62580 : moveTest 62580 = true := by kernel_check_true
private theorem target62580 : target (flat 62580) = 21215 := of_decide_eq_true (by kernel_check_true)

private theorem move62581 : moveTest 62581 = true := by kernel_check_true
private theorem target62581 : target (flat 62581) = 21228 := of_decide_eq_true (by kernel_check_true)

private theorem move62582 : moveTest 62582 = true := by kernel_check_true
private theorem target62582 : target (flat 62582) = 21226 := of_decide_eq_true (by kernel_check_true)

private theorem move62583 : moveTest 62583 = true := by kernel_check_true
private theorem target62583 : target (flat 62583) = 21192 := of_decide_eq_true (by kernel_check_true)

private theorem move62584 : moveTest 62584 = true := by kernel_check_true
private theorem target62584 : target (flat 62584) = 21249 := of_decide_eq_true (by kernel_check_true)

private theorem move62585 : moveTest 62585 = true := by kernel_check_true
private theorem target62585 : target (flat 62585) = 21207 := of_decide_eq_true (by kernel_check_true)

private theorem move62586 : moveTest 62586 = true := by kernel_check_true
private theorem target62586 : target (flat 62586) = 21192 := of_decide_eq_true (by kernel_check_true)

private theorem move62587 : moveTest 62587 = true := by kernel_check_true
private theorem target62587 : target (flat 62587) = 21249 := of_decide_eq_true (by kernel_check_true)

private theorem move62588 : moveTest 62588 = true := by kernel_check_true
private theorem target62588 : target (flat 62588) = 21223 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 62573 ≤ a) (hi : a < 62589) :
    CheckedAddress a := by
  have choice : a = 62573 ∨ a = 62574 ∨ a = 62575 ∨ a = 62576 ∨ a = 62577 ∨ a = 62578 ∨ a = 62579 ∨ a = 62580 ∨ a = 62581 ∨ a = 62582 ∨ a = 62583 ∨ a = 62584 ∨ a = 62585 ∨ a = 62586 ∨ a = 62587 ∨ a = 62588 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62573]
    exact ⟨move62573, price21190⟩
  · unfold CheckedAddress
    rw [target62574]
    exact ⟨move62574, price21247⟩
  · unfold CheckedAddress
    rw [target62575]
    exact ⟨move62575, price21244⟩
  · unfold CheckedAddress
    rw [target62576]
    exact ⟨move62576, price21224⟩
  · unfold CheckedAddress
    rw [target62577]
    exact ⟨move62577, price21245⟩
  · unfold CheckedAddress
    rw [target62578]
    exact ⟨move62578, price21213⟩
  · unfold CheckedAddress
    rw [target62579]
    exact ⟨move62579, price21250⟩
  · unfold CheckedAddress
    rw [target62580]
    exact ⟨move62580, price21215⟩
  · unfold CheckedAddress
    rw [target62581]
    exact ⟨move62581, price21228⟩
  · unfold CheckedAddress
    rw [target62582]
    exact ⟨move62582, price21226⟩
  · unfold CheckedAddress
    rw [target62583]
    exact ⟨move62583, price21192⟩
  · unfold CheckedAddress
    rw [target62584]
    exact ⟨move62584, price21249⟩
  · unfold CheckedAddress
    rw [target62585]
    exact ⟨move62585, price21207⟩
  · unfold CheckedAddress
    rw [target62586]
    exact ⟨move62586, price21192⟩
  · unfold CheckedAddress
    rw [target62587]
    exact ⟨move62587, price21249⟩
  · unfold CheckedAddress
    rw [target62588]
    exact ⟨move62588, price21223⟩

end Levine.RankThreeLowCharts.Chart364
