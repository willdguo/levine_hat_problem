import Levine.RankSixSigned.Numeric
import Levine.SignedStarPairs

/-! Transfer the paired hat-word check to the rank-six certificate.
The two additions agree at each orientation even though they use different
orders of summation. -/
namespace Levine.RankSixSigned

open LowSigned GradientPacked SpaceCensus.Packed
open private balanced_value from Levine.LowSignedUniformArithmetic

set_option exponentiation.threshold 2048
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000

def Input.asRow (r : Input) : Row := ⟨0,r.stars,r.layout,r.tags,[],[r.survivor]⟩

theorem Input.checked_of_pairs (r : Input)
    (ok : (LowUnsigned.shapeOK r.layout r.stars &&
      SignedStarTerminal.paired r.asRow bank) = true) : r.check = true := by
  obtain ⟨shape,paired⟩ := Bool.and_eq_true_iff.mp ok
  have u := SignedStarTerminal.uniform_of_paired r.asRow bank
    (LowUnsigned.facts_of_check shape) paired
  simp only [Layout.uniformOK, asRow, Row.exception, List.map_nil, List.nil_append,
    marked, Nat.or_zero, Bool.and_eq_true, beq_iff_eq] at u
  rw [check, Bool.and_eq_true, beq_iff_eq]
  refine ⟨u.1, Nat.eq_of_testBit_eq ?_⟩
  intro i
  rw [Nat.testBit_and]
  by_cases h : i < 1024
  · have nz : nativeMask.testBit i = true :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
    have bit := congrArg (fun m : ℕ => m.testBit i) u.2
    simp only [Nat.testBit_and, nz, Bool.and_true, Nat.testBit_or, Bool.or_eq_true] at bit ⊢
    rcases bit with yes | yes
    · left
      let z : Fin 1024 := ⟨i,h⟩
      apply (below_spec _ _ (code z)).mpr
      have eq : value r.total (code z) = value (r.layout.totalTable bank r.tags) (code z) := by
        rw [r.value_total, Layout.totalTable, balanced_value]
        rfl
      rw [eq]
      exact (below_spec _ _ (code z)).mp yes
    · exact Or.inr yes
  · have off : nativeMask.testBit i = false :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
    simp [off]

end Levine.RankSixSigned
