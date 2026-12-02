import Levine.BookPairDiagram
import Levine.SevenProductColumns

/-! A single integer stores a book's sixteen frequency scores. A guarded
subtraction therefore checks all frequencies of one input word at once. -/

namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

def shifted (z : Fin 4) (r : Code) : Code := xor r (Fin.ofNat 16 z.val)

private def coefficients : Fin 4 → Fin 7 → ℤ × ℤ := ![
  ![(-0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff,-0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff), (-0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff,-0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff), (0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001,0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001), (-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,-0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff), (0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001), (0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001), (-0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,-0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff)],
  ![(0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff,0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff), (-0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff,-0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff), (-0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001,-0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001), (-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,-0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff), (-0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,-0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001), (0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001), (0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff)],
  ![(-0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff,0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff), (-0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff,0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff), (0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001,-0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001), (-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff), (0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,-0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001), (0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001), (-0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff)],
  ![(0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff,-0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff), (-0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff,0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff), (-0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001,0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001), (-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff), (-0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001), (0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001), (0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,-0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff)]]

def coefficient (z : Fin 4) (t : Fin 7) (b : Bool) : ℤ :=
  if b then (coefficients z t).2 else (coefficients z t).1

private theorem coefficient_eq : ∀ (z : Fin 4) (t : Fin 7) (b : Bool),
    Packed.vector (fun r => character (shifted z r) (dir t b)) = coefficient z t b := by decide +kernel

def Chart.packed (C : Chart) {last : ℕ} (w : Word (last+1)) (z : Fin 4) : ℤ :=
  ∑ t : Fin 7,C.weight t * (
    (indicator (w (C.hat last 1)) - indicator (w (C.hat last (2*(t.val+1))))) * coefficient z t false +
    (indicator (w (C.hat last 0)) - indicator (w (C.hat last (2*(t.val+1)+1)))) * coefficient z t true)

theorem Chart.packed_eq (C : Chart) {last : ℕ} (w : Word (last+1)) (z : Fin 4) :
    Packed.vector (fun r => C.score w (shifted z r))=C.packed w z := by
  simp only [Chart.score,Chart.packed,Packed.vector_sum,Packed.vector_mul,Packed.vector_add,coefficient_eq]

private theorem character_abs (r v : Code) : |character r v|=1 := by
  unfold character
  split <;> norm_num

theorem Chart.score_abs (C : Chart) {last : ℕ} (w : Word (last+1)) (r : Code) : |C.score w r|≤882 := by
  unfold Chart.score
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ _ : Fin 7,(126:ℤ) := by
      apply Finset.sum_le_sum
      intro t _
      rw [abs_mul]
      have wpos : 0≤C.weight t := Int.natCast_nonneg _
      have ww : C.weight t≤63 := by
        have b := Nat.mod_lt (C.weights >>> (6*t.val)) (by decide : 0<64)
        unfold Chart.weight
        exact_mod_cast (by omega : (C.weights >>> (6*t.val))%64≤63)
      rw [abs_of_nonneg wpos]
      have gap : ∀ a b : Bool,|indicator a-indicator b|≤1 := by decide
      apply (mul_le_mul_of_nonneg_left (abs_add_le _ _) wpos).trans
      simp only [abs_mul,character_abs,mul_one]
      have a := gap (w (C.hat last 1)) (w (C.hat last (2*(t.val+1))))
      have b := gap (w (C.hat last 0)) (w (C.hat last (2*(t.val+1)+1)))
      nlinarith [mul_le_mul_of_nonneg_left (add_le_add a b) wpos]
    _ = _ := by norm_num

def below (z h : ℤ) : Bool := Packed.accepted (h*(Packed.ones 16:ℤ)-z) 16

theorem below_sound (f : Code → ℤ) (h : ℤ) (small : |h|≤100000000)
    (bounded : ∀ r,|f r|≤100000000) (ok : below (Packed.vector f) h=true) (r : Code) : f r≤h := by
  apply Packed.vector_dominates (fun _ : Code => h) f _ _ r
  · intro j
    have a := abs_le.mp small
    have b := abs_le.mp (bounded j)
    change -(Packed.marker:ℤ)<h-f j ∧ h-f j<Packed.marker
    norm_num [Packed.marker]
    omega
  · rw [Packed.constant]
    exact ok

end Levine.BookPair
