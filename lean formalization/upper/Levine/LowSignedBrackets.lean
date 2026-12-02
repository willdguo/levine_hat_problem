import Levine.LowSignedProfile
import Levine.LowSignedProfileConverse
import Levine.LowSignedBracketMachine
import Levine.GradientBracketData.Columns

/-! The lower and upper tables bound all sixteen frequencies at once.
Their difference bounds the same orientation profile that appears in
the physical pricing argument. -/
namespace Levine.LowSigned

open GradientBrackets GradientBrackets.Data GradientPacked GradientPackedTable
open SpaceCensus SpaceCensus.Packed
open private leTables_of from Levine.LowSignedProfileConverse

set_option maxRecDepth 16384
set_option exponentiation.threshold 32768

private theorem columns_eq : Sheets.column=col := by
  rw [checked_columns]
  funext j
  exact (by decide +kernel : ∀ i : Fin 15,Sheets.column i=columns i) j

private theorem scores_eq (c : ℕ) : Sheets.scores c=countWith col c := by
  unfold Sheets.scores
  rw [columns_eq]
  rfl

private theorem read_eq (p : Planes) (z : Fin 1024) :
    GraphPlanes.read z.val p=value p (code z) := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [GraphPlanes.read,value,ih,code]
    cases a.testBit z.val <;> rfl

def Sheets.Bracket.profile (b : Sheets.Bracket) : Profile := by
  refine ⟨b.cut,b.width,verifies_of_upper _ _ ?_⟩
  obtain ⟨ends,delta⟩ := Bool.and_eq_true_iff.mp b.checked
  obtain ⟨low,high⟩ := Bool.and_eq_true_iff.mp ends
  apply GradientBrackets.correct (scores:=Sheets.scores b.cut) (lo:=b.low) (hi:=b.high)
  · exact (scores_eq _).symm
  · exact beq_iff_eq.mp low
  · exact beq_iff_eq.mp high
  · apply leTables_of
    intro z
    have mask : GraphPlanes.leMask nativeMask b.high (GraphPlanes.plus b.low b.width)=nativeMask :=
      beq_iff_eq.mp delta
    have active : nativeMask.testBit z.val=true :=
      (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
    have pos : (GraphPlanes.leMask nativeMask b.high (GraphPlanes.plus b.low b.width)).testBit z.val=true := by
      rw [mask]
      exact active
    have h := (GraphPlanes.leMask_bit z.val nativeMask active b.high (GraphPlanes.plus b.low b.width)).mp pos
    rw [GraphPlanes.read_plus,read_eq,read_eq,read_eq] at h
    rw [plus_value]
    exact h

end Levine.LowSigned
