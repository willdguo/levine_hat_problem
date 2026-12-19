import Levine.ChartWalshAffine
import Levine.LocalDoubleFullSplit

/-! Cover full-image addresses by repeatedly pulling a mask of already
safe addresses back through certified affine changes. No cycle or
termination check is needed for this forward induction. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open GraphicMinor.Codes (Code fromNat xor unit)
open LocalDoubleCut.Grid LocalDoubleCut.Full
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
open ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse
open private shift shift_bit flip flip_bit from Levine.ChartWalshSymmetry
open private toggle from Levine.ChartWalshAffine
open private next from Levine.LocalDoubleGrid
open private scan scan_sound from Levine.LocalDoubleFull
open private force force_eq from Levine.ChartWalshSparse

variable {r k d : ℕ}

private def turn (z : ℕ) (js : List (Fin d)) := js.foldr (fun j v => flip d j.val v) z

private theorem turn_bit (z : ℕ) (js : List (Fin d)) (x : Code d) :
    (turn z js).testBit x.val = z.testBit (toggle js x).val := by
  induction js generalizing x with
  | nil => rfl
  | cons j js ih =>
    change (flip d j.val (turn z js)).testBit x.val = _
    rw [flip_bit]
    exact ih (xor x (unit j))

private def back (z : ℕ) (ms : List (Move d)) := ms.foldr (fun m v => shift v m) z

private theorem back_bit (z : ℕ) (ms : List (Move d)) (x : Code d) :
    (back z ms).testBit x.val = z.testBit (perm ms x).val := by
  induction ms generalizing x with
  | nil => rfl
  | cons m ms ih =>
    change (shift (back z ms) m).testBit x.val = _
    rw [shift_bit]
    exact ih (next x m)

def grow (z : ℕ) (a : Lift r d) := z ||| back (turn z a.toggles) a.moves

private def Safe (r k : ℕ) (sc : Scheme d) (z : ℕ) :=
  ∀ x : Code d, z.testBit x.val = true →
    Pivot.Spaces.Safe r k (gate (maskAt r sc x))

private theorem grow_safe {z : ℕ} {sc : Scheme d} {as : List (Lift r d)}
    (patterns : Patterns r) (good : as.all (Lift.valid k sc) = true)
    (seed : Safe r k sc z) : Safe r k sc (as.foldl grow z) := by
  induction as generalizing z with
  | nil => exact seed
  | cons a as ih =>
    obtain ⟨first,rest⟩ := Bool.and_eq_true_iff.mp good
    apply ih rest
    intro x hx n
    rw [grow,Nat.testBit_or,Bool.or_eq_true,back_bit,turn_bit] at hx
    rcases hx with left|right
    · exact seed x left
    · exact Lift.transfer patterns first x (seed _ right)

private theorem seed_safe {z : ℕ} {e : Entry d} {base : ℕ → ℕ → Bool}
    (patterns : Patterns 4) (proof : Pivot.Spaces.Safe 4 k base)
    (initial : part e base d 0 z = true) : Safe 4 k e.scheme z := by
  intro x hx n i j distinct odd image rank _ m rep eq
  have hit := scan_sound _ _ _ _ initial x.val x.isLt hx
  have same : m = maskAt 4 e.scheme x := beq_iff_eq.mp eq
  subst m
  apply proof i j distinct odd image rank (e.address x.val) _ rep
  simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
    show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using hit

def covered (z : ℕ) (as : List (Lift 4 d)) (e : Entry d) (x m : ℕ) :=
  decide (x < 2^d) && (as.foldl grow z).testBit x && gate (maskAt 4 e.scheme (fromNat d x)) 0 m

theorem covered_safe {z : ℕ} {e : Entry d} {base : ℕ → ℕ → Bool}
    {as : List (Lift 4 d)}
    (patterns : Patterns 4) (proof : Pivot.Spaces.Safe 4 k base)
    (initial : part e base d 0 z = true) (good : as.all (Lift.valid k e.scheme) = true) :
    Pivot.Spaces.Safe 4 k (covered z as e) := by
  intro n i j distinct odd image rank x m rep valid
  obtain ⟨inputs,h⟩ := Bool.and_eq_true_iff.mp valid
  obtain ⟨small,present⟩ := Bool.and_eq_true_iff.mp inputs
  have yes : (as.foldl grow z).testBit (fromNat d x).val = true := by
    simpa only [fromNat,Nat.mod_eq_of_lt (of_decide_eq_true small)] using present
  exact grow_safe patterns good (seed_safe patterns proof initial) _ yes
    i j distinct odd image rank 0 m rep h

private theorem scan_ok {f : ℕ → Bool} (d x z : ℕ)
    (limit : z < 2^(2^d))
    (ok : ∀ j, j < 2^d → z.testBit j = true → f (x+j) = true) :
    scan f d x z = true := by
  induction d generalizing x z with
  | zero =>
    rw [scan,Bool.or_eq_true]
    have lt : z < 2 := limit
    by_cases zero : z = 0
    · exact .inl (beq_iff_eq.mpr zero)
    have one : z = 1 := by omega
    subst z
    exact .inr (ok 0 (by decide) (by decide))
  | succ d ih =>
    rw [scan,Bool.or_eq_true]
    right
    apply Bool.and_eq_true_iff.mpr
    constructor
    · apply ih _ _ (Nat.mod_lt _ (Nat.two_pow_pos _))
      intro j hj bit
      rw [Nat.testBit_mod_two_pow,decide_eq_true hj,Bool.true_and] at bit
      exact ok j (by rw [pow_succ]; omega) bit
    · have bound : z >>> (2^d) < 2^(2^d) := by
        rw [Nat.shiftRight_eq_div_pow,Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _),←pow_add,
          ←Nat.mul_two,←pow_succ]
        exact limit
      apply ih _ _ bound
      intro j hj bit
      rw [Nat.testBit_shiftRight] at bit
      rw [Nat.add_assoc]
      exact ok _ (by rw [pow_succ]; omega) bit

def done (d z y : ℕ) (as : List (Lift 4 d)) :=
  decide (y < 2^(2^d)) && (y &&& as.foldl grow z == y)

def direct (e : Entry d) : Entry d := { e with address := id }

theorem test_of_done {z y : ℕ} {e : Entry d} {as : List (Lift 4 d)}
    {rot : List (Move 8)} {t : Table 4 d} {w : Plan} {p : FourSubspaces.Index}
    (patterns : Patterns 4)
    (pass : residual rot k t e w p y = true)
    (all : done d z y as = true) :
    LocalDoubleCut.Full.test rot k t (direct e) w (covered z as e) p = true := by
  obtain ⟨inputs,rest⟩ := Bool.and_eq_true_iff.mp pass
  obtain ⟨limit,hit⟩ := Bool.and_eq_true_iff.mp all
  rw [LocalDoubleCut.Full.test,Bool.and_eq_true]
  refine ⟨inputs,?_⟩
  rw [show remaining rot t (direct e) w = y from beq_iff_eq.mp rest]
  apply scan_ok _ _ _ (of_decide_eq_true limit)
  intro j hj hjy
  have key := congrArg (fun m : ℕ => m.testBit j) (beq_iff_eq.mp hit)
  simp only [Nat.testBit_and,hjy,Bool.true_and] at key
  simp only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,direct,id_eq,
    covered,decide_eq_true hj,key,gate,beq_self_eq_true,Bool.true_and]

end Levine.GraphCutSpan.Fixed.Symmetry
