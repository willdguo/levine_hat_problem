import Levine.PhysicalMinorReceipt
import Levine.CutChartWords

/-! Non-graphic full chart spaces. All cuts of the proposed graph appear
among the archived coefficient words, and each coefficient word is required
to be an actual cut. -/
namespace Levine.FullChartMinor
open Anchor CutSpace QuotientBridge PhysicalCutMasks
open GraphicMinor.Codes (Code)
open PhysicalMinorReceipt

def Realizable (r k : ℕ) : Prop :=
  ∃ (n : ℕ) (i j : Point → Fin n), ∀ c, c ∈ LinearMap.range (cutMap i j) ↔
    ∃ x : Code (r+4), GradientMask.signBits (field k x) = c

theorem excludes {r k : ℕ} (w : Witness r)
    (good : w.verified (field k) (2^(2^(r+4))-1) = true) : ¬ Realizable r k := by
  rintro ⟨n, i, j, full⟩
  apply w.excludes i j (field k) _ _ good
  · intro c hc
    obtain ⟨x, contains⟩ := (full c).mp hc
    exact ⟨x, by simp [Nat.testBit_two_pow_sub_one, x.isLt], contains⟩
  · intro x _
    exact (full _).mpr ⟨x,rfl⟩

private def row188 : Witness 4 :=
  ⟨![199,164,185,200], ![1,9,5,10], [4,11,8,2]⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 65536 in
/-- The full lift of rank-four representative 188 is not a graph cut space. -/
theorem four188 : ¬ Realizable 4 188 := excludes row188 (by decide +kernel)

end Levine.FullChartMinor
