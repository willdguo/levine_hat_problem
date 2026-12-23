import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114947 : moveTest 114947 = true := by kernel_check_true
private theorem target114947 : target (flat 114947) = 50198 := of_decide_eq_true (by kernel_check_true)

private theorem move114948 : moveTest 114948 = true := by kernel_check_true
private theorem target114948 : target (flat 114948) = 50154 := of_decide_eq_true (by kernel_check_true)

private theorem move114949 : moveTest 114949 = true := by kernel_check_true
private theorem target114949 : target (flat 114949) = 50156 := of_decide_eq_true (by kernel_check_true)

private theorem move114950 : moveTest 114950 = true := by kernel_check_true
private theorem target114950 : target (flat 114950) = 50152 := of_decide_eq_true (by kernel_check_true)

private theorem move114951 : moveTest 114951 = true := by kernel_check_true
private theorem target114951 : target (flat 114951) = 50205 := of_decide_eq_true (by kernel_check_true)

private theorem move114952 : moveTest 114952 = true := by kernel_check_true
private theorem target114952 : target (flat 114952) = 50204 := of_decide_eq_true (by kernel_check_true)

private theorem move114953 : moveTest 114953 = true := by kernel_check_true
private theorem target114953 : target (flat 114953) = 50171 := of_decide_eq_true (by kernel_check_true)

private theorem move114954 : moveTest 114954 = true := by kernel_check_true
private theorem target114954 : target (flat 114954) = 50167 := of_decide_eq_true (by kernel_check_true)

private theorem move114955 : moveTest 114955 = true := by kernel_check_true
private theorem target114955 : target (flat 114955) = 50166 := of_decide_eq_true (by kernel_check_true)

private theorem move114956 : moveTest 114956 = true := by kernel_check_true
private theorem target114956 : target (flat 114956) = 50170 := of_decide_eq_true (by kernel_check_true)

private theorem move114957 : moveTest 114957 = true := by kernel_check_true
private theorem target114957 : target (flat 114957) = 50159 := of_decide_eq_true (by kernel_check_true)

private theorem move114958 : moveTest 114958 = true := by kernel_check_true
private theorem target114958 : target (flat 114958) = 50157 := of_decide_eq_true (by kernel_check_true)

private theorem move114959 : moveTest 114959 = true := by kernel_check_true
private theorem target114959 : target (flat 114959) = 50207 := of_decide_eq_true (by kernel_check_true)

private theorem move114960 : moveTest 114960 = true := by kernel_check_true
private theorem target114960 : target (flat 114960) = 50206 := of_decide_eq_true (by kernel_check_true)

private theorem move114961 : moveTest 114961 = true := by kernel_check_true
private theorem target114961 : target (flat 114961) = 50149 := of_decide_eq_true (by kernel_check_true)

private theorem move114962 : moveTest 114962 = true := by kernel_check_true
private theorem target114962 : target (flat 114962) = 50151 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 114947 ≤ a) (hi : a < 114963) :
    CheckedAddress a := by
  have choice : a = 114947 ∨ a = 114948 ∨ a = 114949 ∨ a = 114950 ∨ a = 114951 ∨ a = 114952 ∨ a = 114953 ∨ a = 114954 ∨ a = 114955 ∨ a = 114956 ∨ a = 114957 ∨ a = 114958 ∨ a = 114959 ∨ a = 114960 ∨ a = 114961 ∨ a = 114962 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114947]
    exact ⟨move114947, price50198⟩
  · unfold CheckedAddress
    rw [target114948]
    exact ⟨move114948, price50154⟩
  · unfold CheckedAddress
    rw [target114949]
    exact ⟨move114949, price50156⟩
  · unfold CheckedAddress
    rw [target114950]
    exact ⟨move114950, price50152⟩
  · unfold CheckedAddress
    rw [target114951]
    exact ⟨move114951, price50205⟩
  · unfold CheckedAddress
    rw [target114952]
    exact ⟨move114952, price50204⟩
  · unfold CheckedAddress
    rw [target114953]
    exact ⟨move114953, price50171⟩
  · unfold CheckedAddress
    rw [target114954]
    exact ⟨move114954, price50167⟩
  · unfold CheckedAddress
    rw [target114955]
    exact ⟨move114955, price50166⟩
  · unfold CheckedAddress
    rw [target114956]
    exact ⟨move114956, price50170⟩
  · unfold CheckedAddress
    rw [target114957]
    exact ⟨move114957, price50159⟩
  · unfold CheckedAddress
    rw [target114958]
    exact ⟨move114958, price50157⟩
  · unfold CheckedAddress
    rw [target114959]
    exact ⟨move114959, price50207⟩
  · unfold CheckedAddress
    rw [target114960]
    exact ⟨move114960, price50206⟩
  · unfold CheckedAddress
    rw [target114961]
    exact ⟨move114961, price50149⟩
  · unfold CheckedAddress
    rw [target114962]
    exact ⟨move114962, price50151⟩

end Levine.RankThreeLowCharts.Chart1472
