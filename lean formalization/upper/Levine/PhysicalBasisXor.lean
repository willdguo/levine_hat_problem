import Levine.PhysicalBasis

/-! A four-bit table can be tested for additivity using natural-number XOR. -/
namespace Levine.PhysicalBasis
open Anchor CutSpace QuotientBridge

def act (p : Move) (a : Fin 16) : Fin 16 :=
  Fin.cases 0 (fun k => (p k).succ) a

def add (a b : Fin 16) : Fin 16 := ⟨a.val ^^^ b.val, Nat.xor_lt_two_pow (n:=4) a.isLt b.isLt⟩

def xorTest (p : Move) :=
  (List.finRange 16).all fun a => (List.finRange 16).all fun b =>
    act p (add a b) == add (act p a) (act p b)

private theorem map_point (p : Move) (a : Fin 16) :
    send p (pointOfNat a.val) = pointOfNat (act p a).val := by
  refine Fin.cases ?_ (fun k => ?_) a
  · have h : pointOfNat 0 = 0 := by decide
    change send p (pointOfNat 0) = pointOfNat 0
    simp [send,h]
  · change send p (numbered k).val = (numbered (p k)).val
    simp only [send, dif_neg (numbered k).property, numbered.symm_apply_apply]

private theorem add_point : ∀ a b : Fin 16,
    pointOfNat (add a b).val = pointOfNat a.val + pointOfNat b.val := by decide +kernel

theorem linear_of_xor (p : Move) (ok : xorTest p = true) : linear p = true := by
  apply decide_eq_true
  intro u v
  have all : ∀ x : Four, ∃ a : Fin 16, pointOfNat a.val = x := by decide
  obtain ⟨a,rfl⟩ := all u
  obtain ⟨b,rfl⟩ := all v
  have h : act p (add a b) = add (act p a) (act p b) :=
    beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp ok a (List.mem_finRange _)) b
      (List.mem_finRange _))
  rw [← add_point, map_point, h, add_point, map_point, map_point]

def expansion (p : Move) (a : Fin 16) : ℕ :=
  (if a.val.testBit 0 then (act p 1).val else 0) ^^^
  (if a.val.testBit 1 then (act p 2).val else 0) ^^^
  (if a.val.testBit 2 then (act p 4).val else 0) ^^^
  (if a.val.testBit 3 then (act p 8).val else 0)

private theorem component (u v : Bool) (n : ℕ) :
    (if u != v then n else 0) = ((if u then n else 0) ^^^ (if v then n else 0)) := by
  cases u <;> cases v <;> simp

private theorem expands (p : Move) (a b : Fin 16) :
    expansion p (add a b) = expansion p a ^^^ expansion p b := by
  simp only [expansion, add, Nat.testBit_xor, component]
  ac_rfl

def basic (p : Move) : Bool :=
  (List.finRange 16).all fun a => (act p a).val == expansion p a

theorem linear_of_basic (p : Move) (ok : basic p = true) : linear p = true := by
  have eq (a : Fin 16) : (act p a).val = expansion p a :=
    beq_iff_eq.mp (List.all_eq_true.mp ok _ (List.mem_finRange a))
  apply linear_of_xor
  refine List.all_eq_true.mpr fun a _ => List.all_eq_true.mpr fun b _ => beq_iff_eq.mpr ?_
  apply Fin.ext
  change (act p (add a b)).val = (act p a).val ^^^ (act p b).val
  rw [eq,eq,eq,expands]

end Levine.PhysicalBasis
