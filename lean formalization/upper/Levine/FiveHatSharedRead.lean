import Levine.FiveHatJoint
import Levine.TriangleCoordinates
import Mathlib.Data.Nat.Bitwise

/-! The shared three-bit frequency that the compatibility calculation
compares is an actual reading of the common physical anchor. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame QuotientBridge
open Distinct (Label)
open scoped Classical

private def pack3 (f : Fin 3 → Bit) : ℕ :=
  (decide (f 0 ≠ 0)).toNat + 2*(decide (f 1 ≠ 0)).toNat + 4*(decide (f 2 ≠ 0)).toNat

private theorem pack_lt : ∀ f, pack3 f < 2^3 := by decide +kernel
private theorem pack_add : ∀ f g, pack3 (f+g) = pack3 f ^^^ pack3 g := by decide +kernel

private theorem exists_point_code : ∀ v : Four, ∃ r : Label, pointOfNat r.val = v := by decide +kernel
noncomputable def pointCode (v : Four) : Label := Classical.choose (exists_point_code v)
private theorem pointCode_spec (v : Four) : pointOfNat (pointCode v).val = v :=
  Classical.choose_spec (exists_point_code v)

private theorem digit_dot : ∀ r u : Label, (SevenHat.oddDot r.val u.val).toNat =
    (decide (Triangle.decode r (pointOfNat u.val) ≠ 0)).toNat := by decide +kernel

def origin (c : GraphRelabel.Change) (frame : Fin 3 → Three) (i : Fin 3) : Four :=
  c.basis.symm (frame i,0)

private def codeShift (c : GraphRelabel.Change) (frame : Fin 3 → Three) (common : Fin 8) : Fin 8 :=
  ⟨pack3 (fun i => linear c.offset (origin c frame i)) ^^^ common.val,
    Nat.xor_lt_two_pow (pack_lt _) (show common.val < 2^3 from common.isLt)⟩

noncomputable def viewOfChange (s : Bool) (c : GraphRelabel.Change) (frame : Fin 3 → Three)
    (positions : Head → Head) (globalReverse : Bool) (common : Fin 8) : View where
  second := s
  basis i := pointCode (origin c frame i)
  position := positions
  reverse := c.reverseAll.xor globalReverse
  shift := codeShift c frame common

theorem old_read (s : Bool) (c : GraphRelabel.Change) (frame : Fin 3 → Three)
    (positions : Head → Head) (globalReverse : Bool) (common : Fin 8) (r : Label) :
    (viewOfChange s c frame positions globalReverse common).old r =
      pack3 (fun i => Triangle.oldCoordinate c r (frame i)) ^^^ common.val := by
  let a := fun i => Triangle.decode r (origin c frame i)
  let b := fun i => linear c.offset (origin c frame i)
  have h (i : Fin 3) : (SevenHat.oddDot r.val (pointCode (origin c frame i)).val).toNat =
      (decide (a i ≠ 0)).toNat := by rw [digit_dot, pointCode_spec]
  unfold View.old
  simp only [viewOfChange, h, codeShift]
  change pack3 a ^^^ (pack3 b ^^^ common.val) = _
  rw [← Nat.xor_assoc, ← pack_add]
  rfl

theorem old_read_eq {s t : Bool} {c d : GraphRelabel.Change} {frame : Fin 3 → Three}
    {p q : Head → Head} {u v : Bool} {shift : Fin 8} {r z : Label}
    (h : (viewOfChange s c frame p u shift).old r = (viewOfChange t d frame q v shift).old z) :
    (fun i => Triangle.oldCoordinate c r (frame i)) = fun i => Triangle.oldCoordinate d z (frame i) := by
  rw [old_read,old_read,Nat.xor_left_inj] at h
  exact (by decide : Function.Injective pack3) h

/-- This raw chart character belongs to an actual output coordinate,
independently of which input made the selector choose that coordinate. -/
noncomputable def siteCode {n : ℕ} (c : GraphRelabel.Change) (S : Four →ₗ[Bit] Observations n)
    (l : Fin n) : Label := SevenPhysical.label ((selectedLabel S l).comp c.basis.toLinearMap + linear c.offset)

theorem site_old {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (l : Fin n) :
    Triangle.oldCoordinate c (siteCode c (extend T y) l) = fun t => T t l :=
  Triangle.actualCode_old c T y (fun _ => l) (fun _ => true)

theorem site_fourth {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (l : Fin n) :
    Triangle.fourthCoordinate c (siteCode c (extend T y) l) = (physicalWord n y) l :=
  Triangle.actualCode_fourth c T y (fun _ => l) (fun _ => true)

/-- The sign at the seed after an anchor translation by `t`. -/
def seedBit (c : GraphRelabel.Change) (t : Three) (r : Label) : Bit := Triangle.undoLabel c r (t,1)

private theorem seed_parts (c : GraphRelabel.Change) (t : Three) (r : Label) :
    seedBit c t r = Triangle.oldCoordinate c r t + Triangle.undoLabel c r (0,1) := by
  change Triangle.undoLabel c r (t,1) = _
  rw [show (t,(1 : Bit)) = (t,0)+(0,1) by simp, map_add]
  rfl

theorem physical_seed_bit {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (t : Three) (l : Fin n) :
    seedBit c t (siteCode c (extend T y) l) = (y + T t) l := by
  have hh : Triangle.undoLabel c (siteCode c (extend T y) l) = selectedLabel (extend T y) l :=
    Triangle.actualCode_undo c (extend T y) (fun _ => l) (fun _ => true)
  unfold seedBit
  rw [hh]
  simp [selectedLabel, extend, add_comm]

/-- Choosing the reference sign on a bin makes its reference frequency
positive and the other full frequency on that same old bin negative. -/
theorem same_bin_sign (c : GraphRelabel.Change) (t : Three) (r ref : Label)
    (hs : Triangle.oldCoordinate c r = Triangle.oldCoordinate c ref) :
    bitToHat (seedBit c t r + seedBit c t ref) = decide (r=ref) := by
  have hbit : seedBit c t r + seedBit c t ref = 0 ↔ r=ref := by
    rw [seed_parts, seed_parts, hs]
    have cancel : ∀ a b c : Bit, (a+b)+(a+c)=0 ↔ b=c := by decide
    rw [cancel, Triangle.old_fourth_separate c r ref hs]
    exact bitToHat.injective.eq_iff.symm
  change decide (seedBit c t r + seedBit c t ref = 0) = _
  simp only [hbit]

theorem physical_bin_sign {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (t : Three) (l : Fin n) (ref : Label)
    (hs : Triangle.oldCoordinate c (siteCode c (extend T y) l) = Triangle.oldCoordinate c ref) :
    bitToHat ((y+T t) l + seedBit c t ref) = decide (siteCode c (extend T y) l = ref) := by
  rw [← physical_seed_bit c T y t l]
  exact same_bin_sign c t _ ref hs

/-- Two extensions of one physical anchor automatically meet the
frequency-consistency hypothesis, for every physical output hat. -/
theorem same_old_from_changes {n : ℕ} (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (c d : GraphRelabel.Change) (frame : Fin 3 → Three) (common : Fin 8)
    (s t : Bool) (p q : Head → Head) (u v : Bool) (l : Fin n) :
    (viewOfChange s c frame p u common).old (siteCode c (extend T y) l) =
      (viewOfChange t d frame q v common).old (siteCode d (extend T z) l) := by
  simp only [old_read, site_old]

end Levine.FiveHats.Joint
