import Levine.SevenProductLayout

/-! On a fixed normalization, both seven-hat scores are integer linear
forms in the original visible zero-one hat indicators. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

def Gauge.factor (v : Gauge) (r : Code) (s : SevenHat.Slot) : ℤ :=
  SevenHat.coefficient s * (if v.complement then -1 else 1) *
    (if SevenHat.oddDot (v.read r).val (s.val+1) then -1 else 1)

theorem Gauge.score_terms {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (w : Word m) (r : Code) :
    v.score a w r=∑ s, v.factor r s *
      (indicator (w (a (SevenHat.edge s).1))-indicator (w (a (SevenHat.edge s).2))) := by
  simp only [Gauge.score,SevenHat.score,SevenHat.cost,SevenPhysical.visible_bit,Gauge.factor]
  apply Finset.sum_congr rfl
  intro s _
  have flipbits : ∀ b c : Bool,indicator (!b)-indicator (!c)=-(indicator b-indicator c) := by decide
  cases h : v.complement <;> simp only [Bool.false_eq_true,if_false,if_true,flipbits,mul_one] <;> ring

def Gauge.coeff {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (r : Code) (i : Fin m) : ℤ :=
  ∑ s,v.factor r s * ((if a (SevenHat.edge s).1=i then 1 else 0)-
    (if a (SevenHat.edge s).2=i then 1 else 0))

theorem Gauge.score_linear {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (w : Word m) (r : Code) :
    v.score a w r=∑ i,v.coeff a r i *indicator (w i) := by
  rw [v.score_terms]
  simp only [Gauge.coeff,Finset.sum_mul]
  rw [Finset.sum_comm (f:=fun (i : Fin m) (s : SevenHat.Slot) => _)]
  apply Finset.sum_congr rfl
  intro s _
  simp only [mul_assoc,← Finset.mul_sum,sub_mul,Finset.sum_sub_distrib,ite_mul,one_mul,zero_mul,
    Finset.sum_ite_eq,Finset.mem_univ,if_true]

def binaryWord (m : ℕ) (r : Fin (2^m)) : Word m := fun i => r.val.testBit i.val

noncomputable def uniformWords (m : ℕ) : Fin (2^m) ≃ Word m := by
  apply Equiv.ofBijective (binaryWord m)
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  constructor
  · intro a b h
    apply Fin.ext
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases low : i<m
    · exact congrFun h ⟨i,low⟩
    · have high : 2^m ≤ (2:ℕ)^i := Nat.pow_le_pow_right (by decide) (by omega)
      rw [Nat.testBit_lt_two_pow (a.isLt.trans_le high),Nat.testBit_lt_two_pow (b.isLt.trans_le high)]
  · simp [FiniteGame.Word]

end Levine.SevenProduct
