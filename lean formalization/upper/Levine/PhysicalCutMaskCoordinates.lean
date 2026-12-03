import Levine.PhysicalCutMaskPrice
import Levine.CensusStars

/-! A cut in a quotient chart is specified by four character bits and
one bit for each archive basis vector. Taking the XOR of the selected
basis words recovers its fifteen physical edge bits. -/
namespace Levine.PhysicalCutMasks
open Anchor CutSpace QuotientBridge SpaceCensus RankSeven.Ambient
open scoped BigOperators

private def combine : List SpaceCensus.Code → SpaceCensus.Code
  | [] => 0
  | v::vs => wordXor v (combine vs)

private theorem combine_eq (vs : List SpaceCensus.Code) :
    SpaceCensus.vector (combine vs)=(vs.map SpaceCensus.vector).sum := by
  induction vs with
  | nil => simpa [combine] using SpaceCensus.vector_zero
  | cons v vs ih => simp [combine,SpaceCensus.vector_xor,ih]

def quotientWord {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) : SpaceCensus.Code :=
  combine (List.ofFn fun j : Fin r => if x.val.testBit (4+j.val) then RankSeven.Ambient.column r k j else 0)

private theorem quotient_read {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) :
    SpaceCensus.vector (quotientWord k x)=quotientMap r k (tail (GraphicMinor.Codes.vector x)) := by
  rw [quotientWord,combine_eq,List.map_ofFn,List.sum_ofFn]
  change _=∑ j : Fin r,(tail (GraphicMinor.Codes.vector x) j) • SpaceCensus.vector (RankSeven.Ambient.column r k j)
  apply Finset.sum_congr rfl
  intro j _
  change SpaceCensus.vector (if x.val.testBit (4+j.val) then _ else _) =
    (if x.val.testBit (4+j.val) then (1:Bit) else 0) • _
  cases eq : x.val.testBit (4+j.val) <;> simp [eq,SpaceCensus.vector_zero]

def axes {r : ℕ} (x : GraphicMinor.Codes.Code (r+4)) : Fin 16 := ⟨x.val%16,Nat.mod_lt _ (by decide)⟩

private theorem axes_read {r : ℕ} (x : GraphicMinor.Codes.Code (r+4)) :
    pointOfNat (axes x).val=low (GraphicMinor.Codes.vector x) := by
  apply Prod.ext
  · funext t
    change (if (x.val%2^4).testBit t.val then (1:Bit) else 0)=_
    rw [Nat.testBit_mod_two_pow,decide_eq_true (by omega : t.val<4),Bool.true_and]
    rfl
  · change (if (x.val%2^4).testBit 3 then (1:Bit) else 0)=_
    rw [Nat.testBit_mod_two_pow,decide_eq_true (by decide : 3<4),Bool.true_and]
    rfl

def field {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) := CensusStars.liftMask (quotientWord k x) (axes x)

private theorem lift_bits (q : SpaceCensus.Code) (a : Fin 16) :
    GradientMask.signBits (CensusStars.liftMask q a) =
      zeroSection (SpaceCensus.vector q)+QuotientSymmetry.simplex (pointOfNat a.val) := by
  funext v
  let s := numbered.symm v
  have zero := section_bit (SpaceCensus.vector q) s
  rw [show Quotient.encode (SpaceCensus.vector q)=q.val from congrArg Fin.val (encoded_vector q)] at zero
  have one := simplex_bit a s
  simp only [s,Equiv.apply_symm_apply] at zero one
  simp only [GradientMask.signBits,GradientMask.cutBits,CensusStars.liftMask,Nat.testBit_mod_two_pow,
    decide_eq_true (numbered.symm v).isLt,Bool.true_and,Nat.testBit_xor,zero,one,bits,member,Pi.add_apply,
    QuotientSymmetry.simplex]
  exact (by decide : ∀ a b : Bit,(if decide (a≠0) ^^ decide (b≠0) then (1:Bit) else 0)=a+b) _ _

theorem field_read {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) :
    GradientMask.signBits (field k x)=packed r k (GraphicMinor.Codes.vector x) := by
  rw [field,lift_bits,quotient_read,axes_read]
  exact add_comm _ _

theorem field_small {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) : field k x < 2^15 :=
  Nat.mod_lt _ (by decide)

end Levine.PhysicalCutMasks
