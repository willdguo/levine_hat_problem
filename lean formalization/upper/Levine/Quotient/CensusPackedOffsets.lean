import Levine.Quotient.CensusPackedDefs

/-! The successive bit toggles reconstruct the original eleven-bit offset. -/

namespace Levine.SpaceCensus.Packed

private theorem partial_bits (w : Code) (n k : ℕ) (hn : n ≤ 11) :
    (maskAux w n).val.testBit k = (decide (k < n) && w.val.testBit k) := by
  induction n with
  | zero => simp [maskAux]
  | succ n ih =>
    have h : n < 11 := by omega
    have prev := ih (by omega)
    by_cases he : k=n
    · subst k
      cases hw : w.val.testBit n <;>
        simp [maskAux,h,hw,wordXor,unit,Nat.testBit_xor,prev]
    · have same : k < n+1 ↔ k < n := by omega
      cases hw : w.val.testBit n <;>
        simp [maskAux,h,hw,wordXor,unit,Nat.testBit_xor,prev,same,Ne.symm he]

theorem mask_full (w : Code) : maskAux w 11=w := by
  apply wordEquiv.injective
  change vector _=vector _
  funext k
  simp [vector,QuotientRankOne.unpack,partial_bits w 11 k.val (by decide),k.isLt]

end Levine.SpaceCensus.Packed
