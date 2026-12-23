import Levine.RankThreeLowCharts.Chart894SharedShards.Input
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100573 : moveTest 100573 = true := by kernel_check_true
private theorem target100573 : target (flat 100573) = 43138 := of_decide_eq_true (by kernel_check_true)

private theorem move100574 : moveTest 100574 = true := by kernel_check_true
private theorem target100574 : target (flat 100574) = 43140 := of_decide_eq_true (by kernel_check_true)

private theorem move100575 : moveTest 100575 = true := by kernel_check_true
private theorem target100575 : target (flat 100575) = 43145 := of_decide_eq_true (by kernel_check_true)

private theorem move100576 : moveTest 100576 = true := by kernel_check_true
private theorem target100576 : target (flat 100576) = 43163 := of_decide_eq_true (by kernel_check_true)

private theorem move100577 : moveTest 100577 = true := by kernel_check_true
private theorem target100577 : target (flat 100577) = 43153 := of_decide_eq_true (by kernel_check_true)

private theorem move100578 : moveTest 100578 = true := by kernel_check_true
private theorem target100578 : target (flat 100578) = 43157 := of_decide_eq_true (by kernel_check_true)

private theorem move100579 : moveTest 100579 = true := by kernel_check_true
private theorem target100579 : target (flat 100579) = 43164 := of_decide_eq_true (by kernel_check_true)

private theorem move100580 : moveTest 100580 = true := by kernel_check_true
private theorem target100580 : target (flat 100580) = 43154 := of_decide_eq_true (by kernel_check_true)

private theorem move100581 : moveTest 100581 = true := by kernel_check_true
private theorem target100581 : target (flat 100581) = 43158 := of_decide_eq_true (by kernel_check_true)

private theorem move100582 : moveTest 100582 = true := by kernel_check_true
private theorem target100582 : target (flat 100582) = 43134 := of_decide_eq_true (by kernel_check_true)

private theorem move100583 : moveTest 100583 = true := by kernel_check_true
private theorem target100583 : target (flat 100583) = 43137 := of_decide_eq_true (by kernel_check_true)

private theorem move100584 : moveTest 100584 = true := by kernel_check_true
private theorem target100584 : target (flat 100584) = 43176 := of_decide_eq_true (by kernel_check_true)

private theorem move100585 : moveTest 100585 = true := by kernel_check_true
private theorem target100585 : target (flat 100585) = 43179 := of_decide_eq_true (by kernel_check_true)

private theorem move100586 : moveTest 100586 = true := by kernel_check_true
private theorem target100586 : target (flat 100586) = 43175 := of_decide_eq_true (by kernel_check_true)

private theorem move100587 : moveTest 100587 = true := by kernel_check_true
private theorem target100587 : target (flat 100587) = 43133 := of_decide_eq_true (by kernel_check_true)

private theorem move100588 : moveTest 100588 = true := by kernel_check_true
private theorem target100588 : target (flat 100588) = 43136 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 100573 ≤ a) (hi : a < 100589) :
    CheckedAddress a := by
  have choice : a = 100573 ∨ a = 100574 ∨ a = 100575 ∨ a = 100576 ∨ a = 100577 ∨ a = 100578 ∨ a = 100579 ∨ a = 100580 ∨ a = 100581 ∨ a = 100582 ∨ a = 100583 ∨ a = 100584 ∨ a = 100585 ∨ a = 100586 ∨ a = 100587 ∨ a = 100588 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100573]
    exact ⟨move100573, price43138⟩
  · unfold CheckedAddress
    rw [target100574]
    exact ⟨move100574, price43140⟩
  · unfold CheckedAddress
    rw [target100575]
    exact ⟨move100575, price43145⟩
  · unfold CheckedAddress
    rw [target100576]
    exact ⟨move100576, price43163⟩
  · unfold CheckedAddress
    rw [target100577]
    exact ⟨move100577, price43153⟩
  · unfold CheckedAddress
    rw [target100578]
    exact ⟨move100578, price43157⟩
  · unfold CheckedAddress
    rw [target100579]
    exact ⟨move100579, price43164⟩
  · unfold CheckedAddress
    rw [target100580]
    exact ⟨move100580, price43154⟩
  · unfold CheckedAddress
    rw [target100581]
    exact ⟨move100581, price43158⟩
  · unfold CheckedAddress
    rw [target100582]
    exact ⟨move100582, price43134⟩
  · unfold CheckedAddress
    rw [target100583]
    exact ⟨move100583, price43137⟩
  · unfold CheckedAddress
    rw [target100584]
    exact ⟨move100584, price43176⟩
  · unfold CheckedAddress
    rw [target100585]
    exact ⟨move100585, price43179⟩
  · unfold CheckedAddress
    rw [target100586]
    exact ⟨move100586, price43175⟩
  · unfold CheckedAddress
    rw [target100587]
    exact ⟨move100587, price43133⟩
  · unfold CheckedAddress
    rw [target100588]
    exact ⟨move100588, price43136⟩

end Levine.RankThreeLowCharts.Chart894
