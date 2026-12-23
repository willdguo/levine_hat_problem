import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114915 : moveTest 114915 = true := by kernel_check_true
private theorem target114915 : target (flat 114915) = 50144 := of_decide_eq_true (by kernel_check_true)

private theorem move114916 : moveTest 114916 = true := by kernel_check_true
private theorem target114916 : target (flat 114916) = 50135 := of_decide_eq_true (by kernel_check_true)

private theorem move114917 : moveTest 114917 = true := by kernel_check_true
private theorem target114917 : target (flat 114917) = 50192 := of_decide_eq_true (by kernel_check_true)

private theorem move114918 : moveTest 114918 = true := by kernel_check_true
private theorem target114918 : target (flat 114918) = 50175 := of_decide_eq_true (by kernel_check_true)

private theorem move114919 : moveTest 114919 = true := by kernel_check_true
private theorem target114919 : target (flat 114919) = 50190 := of_decide_eq_true (by kernel_check_true)

private theorem move114920 : moveTest 114920 = true := by kernel_check_true
private theorem target114920 : target (flat 114920) = 50193 := of_decide_eq_true (by kernel_check_true)

private theorem move114921 : moveTest 114921 = true := by kernel_check_true
private theorem target114921 : target (flat 114921) = 50189 := of_decide_eq_true (by kernel_check_true)

private theorem move114922 : moveTest 114922 = true := by kernel_check_true
private theorem target114922 : target (flat 114922) = 50191 := of_decide_eq_true (by kernel_check_true)

private theorem move114923 : moveTest 114923 = true := by kernel_check_true
private theorem target114923 : target (flat 114923) = 50130 := of_decide_eq_true (by kernel_check_true)

private theorem move114924 : moveTest 114924 = true := by kernel_check_true
private theorem target114924 : target (flat 114924) = 50129 := of_decide_eq_true (by kernel_check_true)

private theorem move114925 : moveTest 114925 = true := by kernel_check_true
private theorem target114925 : target (flat 114925) = 50129 := of_decide_eq_true (by kernel_check_true)

private theorem move114926 : moveTest 114926 = true := by kernel_check_true
private theorem target114926 : target (flat 114926) = 50130 := of_decide_eq_true (by kernel_check_true)

private theorem move114927 : moveTest 114927 = true := by kernel_check_true
private theorem target114927 : target (flat 114927) = 50197 := of_decide_eq_true (by kernel_check_true)

private theorem move114928 : moveTest 114928 = true := by kernel_check_true
private theorem target114928 : target (flat 114928) = 50197 := of_decide_eq_true (by kernel_check_true)

private theorem move114929 : moveTest 114929 = true := by kernel_check_true
private theorem target114929 : target (flat 114929) = 50172 := of_decide_eq_true (by kernel_check_true)

private theorem move114930 : moveTest 114930 = true := by kernel_check_true
private theorem target114930 : target (flat 114930) = 50165 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 114915 ≤ a) (hi : a < 114931) :
    CheckedAddress a := by
  have choice : a = 114915 ∨ a = 114916 ∨ a = 114917 ∨ a = 114918 ∨ a = 114919 ∨ a = 114920 ∨ a = 114921 ∨ a = 114922 ∨ a = 114923 ∨ a = 114924 ∨ a = 114925 ∨ a = 114926 ∨ a = 114927 ∨ a = 114928 ∨ a = 114929 ∨ a = 114930 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114915]
    exact ⟨move114915, price50144⟩
  · unfold CheckedAddress
    rw [target114916]
    exact ⟨move114916, price50135⟩
  · unfold CheckedAddress
    rw [target114917]
    exact ⟨move114917, price50192⟩
  · unfold CheckedAddress
    rw [target114918]
    exact ⟨move114918, price50175⟩
  · unfold CheckedAddress
    rw [target114919]
    exact ⟨move114919, price50190⟩
  · unfold CheckedAddress
    rw [target114920]
    exact ⟨move114920, price50193⟩
  · unfold CheckedAddress
    rw [target114921]
    exact ⟨move114921, price50189⟩
  · unfold CheckedAddress
    rw [target114922]
    exact ⟨move114922, price50191⟩
  · unfold CheckedAddress
    rw [target114923]
    exact ⟨move114923, price50130⟩
  · unfold CheckedAddress
    rw [target114924]
    exact ⟨move114924, price50129⟩
  · unfold CheckedAddress
    rw [target114925]
    exact ⟨move114925, price50129⟩
  · unfold CheckedAddress
    rw [target114926]
    exact ⟨move114926, price50130⟩
  · unfold CheckedAddress
    rw [target114927]
    exact ⟨move114927, price50197⟩
  · unfold CheckedAddress
    rw [target114928]
    exact ⟨move114928, price50197⟩
  · unfold CheckedAddress
    rw [target114929]
    exact ⟨move114929, price50172⟩
  · unfold CheckedAddress
    rw [target114930]
    exact ⟨move114930, price50165⟩

end Levine.RankThreeLowCharts.Chart1472
