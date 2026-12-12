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

end Levine.PhysicalBasis
