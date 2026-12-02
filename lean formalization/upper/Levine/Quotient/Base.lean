import Levine.Anchor
import Mathlib.Algebra.BigOperators.Fin

/-! Binary masks for the eleven-dimensional quotient by the four-bit
simplex code. Physical slots are numbered from 1 to 15. In the chosen
section the bits at slots 1, 2, 4, 8 vanish. -/

namespace Levine.Quotient

open Levine.Anchor Finset
open scoped BigOperators

abbrev Cube (d : ℕ) := Fin d → Bit
abbrev Q := Cube 11

def encode {d : ℕ} (q : Cube d) : ℕ :=
  ∑ i : Fin d, if q i = 1 then 2^i.val else 0

theorem encode_cons {d : ℕ} (b : Bit) (q : Cube d) :
    encode (Fin.cons b q) = (if b = 1 then 1 else 0) + 2 * encode q := by
  unfold encode
  rw [Fin.sum_univ_succ, Finset.mul_sum]
  simp only [Fin.cons_zero, Fin.cons_succ, Fin.val_zero, pow_zero, Fin.val_succ, pow_succ']
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  split <;> simp_all

/-- Insert gaps at the four unit-vector positions of the physical mask. -/
def sectionMask (q : ℕ) : ℕ :=
  ((q &&& 1) <<< 2) ||| ((q &&& 14) <<< 3) ||| ((q &&& 2032) <<< 4)

/-- The masks for the four coordinate characters, combined by addition
modulo two in each slot. -/
def simplexMask (r : ℕ) : ℕ :=
  (if r.testBit 0 then 21845 else 0) ^^^ (if r.testBit 1 then 26214 else 0) ^^^
    (if r.testBit 2 then 30840 else 0) ^^^ (if r.testBit 3 then 32640 else 0)

def pop15 (m : ℕ) : ℕ :=
  ((List.range 15).filter (fun i => m.testBit i)).length

def leaderNat (q : ℕ) : ℕ :=
  (List.range 16).foldl (fun best r => min best (pop15 (sectionMask q ^^^ simplexMask r))) 15

def leader (q : Q) : ℤ := leaderNat (encode q)

end Levine.Quotient
