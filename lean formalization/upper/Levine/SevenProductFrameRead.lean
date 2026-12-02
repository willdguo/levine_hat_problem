import Levine.SevenProductShape

/-! Reading a four-bit linear form in a prescribed frame amounts to
four parity computations on its generators. -/

namespace Levine.SevenProduct
open Anchor CutSpace QuotientBridge Finset
open scoped BigOperators Classical

def Frame.generator (f : Frame) : Fin 4 → Code := ![f.old 0,f.old 1,f.old 2,f.last]

theorem Frame.on_basis (f : Frame) (i : Fin 4) :
    f.map (pointOfNat (2^i.val))=pointOfNat (f.generator i).val := by
  have a : ∀ i : Fin 3, pointOfNat (2^i.val)=((Pi.single i 1 : Three),0) := by decide
  have b : pointOfNat 8=(0,1) := by decide
  fin_cases i
  · rw [show (2^(0:ℕ))=2^(0:Fin 3).val by rfl,a,Frame.old_apply]
    simp [Frame.generator,Pi.single_apply]
  · rw [show (2^(1:ℕ))=2^(1:Fin 3).val by rfl,a,Frame.old_apply]
    simp [Frame.generator,Pi.single_apply]
  · rw [show (2^(2:ℕ))=2^(2:Fin 3).val by rfl,a,Frame.old_apply]
    simp [Frame.generator,Pi.single_apply]
  · change f.map (pointOfNat 8)=pointOfNat f.last.val
    rw [b,Frame.last_apply]

def Frame.readCode (f : Frame) (r : Code) : Code := Fin.ofNat 16
    ((if SevenHat.oddDot r.val (f.old 0).val then 1 else 0)+
    (if SevenHat.oddDot r.val (f.old 1).val then 2 else 0)+
    (if SevenHat.oddDot r.val (f.old 2).val then 4 else 0)+
    (if SevenHat.oddDot r.val f.last.val then 8 else 0))

theorem Frame.readCode_eq (f : Frame) (r : Code) :
    f.readCode r=encode ((Triangle.decode r).comp f.map) := by
  have bit : ∀ a b : Code, decide (Triangle.decode a (pointOfNat b.val)≠0)=SevenHat.oddDot a.val b.val := by decide
  have one (a b : Code) (n : ℕ) : (if Triangle.decode a (pointOfNat b.val)=0 then 0 else n)=
      (if SevenHat.oddDot a.val b.val then n else 0) := by
    rw [← bit]
    by_cases z : Triangle.decode a (pointOfNat b.val)=0 <;> simp [z]
  simp [encode,LinearMap.comp_apply,Frame.on_basis,one,Fin.sum_univ_four,Frame.generator,Frame.readCode]

theorem encode_add_code : ∀ r s : Code, encode (Triangle.decode r+Triangle.decode s)=xor r s := by decide

end Levine.SevenProduct
