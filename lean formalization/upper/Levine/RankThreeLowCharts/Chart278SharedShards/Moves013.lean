import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56871 : moveTest 56871 = true := by kernel_check_true
private theorem target56871 : target (flat 56871) = 18836 := of_decide_eq_true (by kernel_check_true)

private theorem move56872 : moveTest 56872 = true := by kernel_check_true
private theorem target56872 : target (flat 56872) = 18847 := of_decide_eq_true (by kernel_check_true)

private theorem move56873 : moveTest 56873 = true := by kernel_check_true
private theorem target56873 : target (flat 56873) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56874 : moveTest 56874 = true := by kernel_check_true
private theorem target56874 : target (flat 56874) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56875 : moveTest 56875 = true := by kernel_check_true
private theorem target56875 : target (flat 56875) = 18837 := of_decide_eq_true (by kernel_check_true)

private theorem move56876 : moveTest 56876 = true := by kernel_check_true
private theorem target56876 : target (flat 56876) = 18846 := of_decide_eq_true (by kernel_check_true)

private theorem move56877 : moveTest 56877 = true := by kernel_check_true
private theorem target56877 : target (flat 56877) = 18832 := of_decide_eq_true (by kernel_check_true)

private theorem move56878 : moveTest 56878 = true := by kernel_check_true
private theorem target56878 : target (flat 56878) = 18832 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 56871 ≤ a) (hi : a < 56879) :
    CheckedAddress a := by
  have choice : a = 56871 ∨ a = 56872 ∨ a = 56873 ∨ a = 56874 ∨ a = 56875 ∨ a = 56876 ∨ a = 56877 ∨ a = 56878 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56871]
    exact ⟨move56871, price18836⟩
  · unfold CheckedAddress
    rw [target56872]
    exact ⟨move56872, price18847⟩
  · unfold CheckedAddress
    rw [target56873]
    exact ⟨move56873, price18838⟩
  · unfold CheckedAddress
    rw [target56874]
    exact ⟨move56874, price18835⟩
  · unfold CheckedAddress
    rw [target56875]
    exact ⟨move56875, price18837⟩
  · unfold CheckedAddress
    rw [target56876]
    exact ⟨move56876, price18846⟩
  · unfold CheckedAddress
    rw [target56877]
    exact ⟨move56877, price18832⟩
  · unfold CheckedAddress
    rw [target56878]
    exact ⟨move56878, price18832⟩

end Levine.RankThreeLowCharts.Chart278
