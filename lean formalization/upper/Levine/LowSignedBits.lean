import Levine.LowSignedMachine
import Levine.QuotientCoding

/-! Reading a coordinate of the packed Boolean mask. -/
namespace Levine.LowSigned

open Anchor QuotientBridge

theorem bits_read {k : ℕ} (f : Fin k → Bool) (j : Fin k) : (bits f).testBit j.val=f j := by
  have eq : bits f=Quotient.encode (fun t => if f t then (1:Bit) else 0) := by
    simp only [bits,Quotient.encode,List.sum_ofFn]
    apply Finset.sum_congr rfl
    intro t _
    by_cases h : f t=true <;> simp [h]
  rw [eq,encode_testBit]
  cases f j <;> decide

end Levine.LowSigned
