import Levine.ChartWalshRelabel
import Levine.LocalDoubleGridBasis
import Levine.ChartWalshWide
import Levine.ChartEdgeColumns

/-! Prove a symmetry on the unit addresses only. Each controlled
address flip then acts on a full cut mask by shifting two sets of bits
and leaving the rest in place. The same proof serves all masks for
which the search uses that symmetry. -/

namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor CutSpace QuotientBridge QuotientSymmetry GraphRankOne
open ChartWalshPrice.Adaptive.Pivot PhysicalCutMasks RankSeven.Ambient
open GraphicMinor.Codes (Code vector fromNat word vector_word vector_injective unit xor)
open LocalDoubleCut.Grid ChartPackedColumns
open private next from Levine.LocalDoubleGrid
open private linearize from Levine.LocalDoubleGridBasis
open private LocalDoubleCut.Grid.clear from Levine.ChartWalshWide
open private word_bit from Levine.LowUnsignedTransport
open private sum_coordinates from Levine.CubeFourier

variable {d r k : ℕ}

private def blend (d j a b : ℕ) :=
  a ^^^ (stripe d j &&& (a ^^^ b))

private theorem blend_bit (j : Fin d) (a b : ℕ) (i : Code d) :
    (blend d j.val a b).testBit i.val =
      if i.val.testBit j.val then b.testBit i.val else a.testBit i.val := by
  rw [blend,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_xor,stripe_bit j.isLt i.isLt]
  cases i.val.testBit j.val <;> cases a.testBit i.val <;> cases b.testBit i.val <;> rfl

private def flip (d j a : ℕ) := blend d j (a >>> 2^j) (a <<< 2^j)

private theorem flip_bit (j : Fin d) (a : ℕ) (i : Code d) :
    (flip d j.val a).testBit i.val = a.testBit (xor i (unit j)).val := by
  rw [flip,blend_bit]
  change _ = a.testBit (i.val ^^^ 2^j.val)
  cases h : i.val.testBit j.val
  · rw [if_neg (by decide : ¬false = true),Nat.testBit_shiftRight,
      LocalDoubleCut.Grid.clear _ _ h,Nat.add_comm]
  · have off : (i.val ^^^ 2^j.val).testBit j.val = false := by simp [h]
    have e := LocalDoubleCut.Grid.clear _ _ off
    rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero] at e
    rw [if_pos rfl,Nat.testBit_shiftLeft,
      decide_eq_true (by omega : 2^j.val ≤ i.val), Bool.true_and,
      show i.val - 2^j.val = i.val ^^^ 2^j.val by omega]

private def shift (a : ℕ) (m : Move d) := blend d m.1.val a (flip d m.2.val a)

private theorem shift_bit (a : ℕ) (m : Move d) (i : Code d) :
    (shift a m).testBit i.val = a.testBit (next i m).val := by
  rw [shift,blend_bit,flip_bit,next]
  split <;> rfl

private theorem undo (m : Move d) (h : m.1 ≠ m.2) (i : Code d) : next (next i m) m = i := by
  have ne : m.2.val ≠ m.1.val := fun e => h (Fin.ext e.symm)
  have unchanged : (next i m).val.testBit m.1.val = i.val.testBit m.1.val := by
    cases b : i.val.testBit m.1.val <;> simp [next,b,GraphicMinor.Codes.xor,
      GraphicMinor.Codes.unit,Nat.testBit_xor,ne]
  rw [next,unchanged]
  cases b : i.val.testBit m.1.val <;> apply Fin.ext <;>
    simp [next,b,GraphicMinor.Codes.xor,Nat.xor_assoc]

private theorem fold_bit (ms : List (Move d))
    (ok : ms.all (fun m => decide (m.1 ≠ m.2)) = true) (src : ℕ) (x : Code d) :
    src.testBit x.val = (ms.foldl shift src).testBit (perm ms x).val := by
  induction ms generalizing src x with
  | nil => rfl
  | cons m ms ih =>
    obtain ⟨valid,tail⟩ := Bool.and_eq_true_iff.mp ok
    change _ = (ms.foldl shift (shift src m)).testBit (perm ms (next x m)).val
    rw [← ih tail,shift_bit,undo m (of_decide_eq_true valid)]

structure Action (r : ℕ) where
  labels : List (Fin 4)
  moves : List (Move (r+4))

def Action.valid (k : ℕ) (a : Action r) :=
  a.moves.all (fun m => decide (m.1 ≠ m.2)) &&
  (List.finRange (r+4)).all fun i =>
    LowUnsigned.maskWord a.labels (field k (unit i)) == field k (perm a.moves (unit i))

private theorem map_unit (a : Action r) (ok : a.valid k = true) (i : Fin (r+4)) :
    packed r k (vector (perm a.moves (unit i))) =
      reorder (basisWord a.labels) (packed r k (vector (unit i))) := by
  have h : LowUnsigned.maskWord a.labels (field k (unit i)) = field k (perm a.moves (unit i)) :=
    beq_iff_eq.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 i (List.mem_finRange i))
  rw [←field_read, ←field_read, ←h]
  funext v
  obtain ⟨u,rfl⟩ := numbered.surjective v
  change GradientMask.signBits _ (numbered u) =
    GradientMask.signBits _ (points (basisWord a.labels) (numbered u))
  rw [←slot_word]
  simp only [GradientMask.signBits, GradientMask.cutBits, Equiv.symm_apply_apply, word_bit]

private theorem map_all (a : Action r) (ok : a.valid k = true) (x : Code (r+4)) :
    packed r k (vector (perm a.moves x)) =
      reorder (basisWord a.labels) (packed r k (vector x)) := by
  let T := linearize (perm a.moves) (perm_xor a.moves)
  let F := (packed r k).comp T
  let G := (reorder (basisWord a.labels)).comp (packed r k)
  have basis (i : Fin (r+4)) : F (GraphicMinor.coordinate i) =
      G (GraphicMinor.coordinate i) := by
    change packed r k (vector (perm a.moves (word (GraphicMinor.coordinate i)))) =
      reorder (basisWord a.labels) (packed r k (GraphicMinor.coordinate i))
    rw [GraphicMinor.Codes.word_coordinate]
    simpa only [GraphicMinor.Codes.vector_unit] using map_unit a ok i
  have all (v : Quotient.Cube (r+4)) : F v = G v := by
    calc
      _ = F (∑ i, v i • GraphicMinor.coordinate i) := congrArg F (sum_coordinates v).symm
      _ = G (∑ i, v i • GraphicMinor.coordinate i) := by simp only [map_sum,map_smul,basis]
      _ = _ := congrArg G (sum_coordinates v)
  have hit := all (vector x)
  change packed r k (vector (perm a.moves (word (vector x)))) = _ at hit
  rw [GraphicMinor.Codes.word_vector] at hit
  exact hit

def guard (bank : List (Action r)) (base : ℕ → ℕ → Bool) (ptr m : ℕ) :=
  bank[ptr % bank.length]?.any fun a => base (ptr / bank.length) (a.moves.foldl shift m)

theorem safe (bank : List (Action r)) (base : ℕ → ℕ → Bool)
    (valid : bank.all (Action.valid k) = true) (proof : Spaces.Safe r k base) :
    Spaces.Safe r k (guard bank base) := by
  intro n i j distinct odd image rank ptr m given yes f high
  unfold guard at yes
  cases e : bank[ptr % bank.length]? with
  | none => simp [e] at yes
  | some a =>
    have ok := List.all_eq_true.mp valid a (List.mem_of_getElem? e)
    have paid : base (ptr / bank.length) (a.moves.foldl shift m) = true := by simpa [e] using yes
    have done : Spaces.Safe r k (gate (a.moves.foldl shift m)) := by
      intro n i j distinct odd image rank _ u given eq
      have same : u = a.moves.foldl shift m := beq_iff_eq.mp eq
      subst u
      exact proof i j distinct odd image rank _ _ given paid
    exact relabel_of (map_all a ok) (fold_bit a.moves (Bool.and_eq_true_iff.mp ok).1 m)
      done i j distinct odd image rank ptr m given (by simp [gate]) f high

end Levine.GraphCutSpan.Fixed.Symmetry
