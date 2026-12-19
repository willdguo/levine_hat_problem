import Levine.ChartWalshPageModel

/-! A lift symmetry need not preserve a page. When the high address
depends only on the old high address, it transports all lifts from
one page to another. We check that condition on affine functions. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open GraphicMinor.Codes (Code vector word fromNat xor)
open LocalDoubleCut.Grid ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
open ChartWalshPrice.Adaptive PhysicalCutMasks GraphCutSpan.Kernel
open private sample Affine same_of_sample toggle_aff toggle from Levine.ChartWalshAffine

variable {r k d D b : ℕ}

structure PageMove (r D b : ℕ) where
  lift : Lift r D
  moves : List (Move b)
  toggles : List (Fin b)

def PageMove.map (s : PageMove r D b) (y : Code b) :=
  toggle s.toggles (perm s.moves y)

def PageMove.valid (k : ℕ) (l : Pages.Layout D d) (sc : Scheme D)
    (s : PageMove r D b) :=
  s.lift.valid k sc &&
  sample (fun x => l.high b (s.lift.map x)) == sample (fun x => s.map (l.high b x))

private theorem high_xor (l : Pages.Layout D d) (x y : Code D) :
    l.high b (xor x y) = xor (l.high b x) (l.high b y) := by
  rw [Pages.Layout.high,perm_xor,slice_xor]
  rfl

theorem PageMove.high {s : PageMove r D b} {l : Pages.Layout D d} {sc : Scheme D}
    (ok : s.valid k l sc = true) (x : Code D) :
    l.high b (s.lift.map x) = s.map (l.high b x) := by
  refine congrFun (same_of_sample (fun x => l.high b (s.lift.map x))
    (fun x => s.map (l.high b x)) ?_ ?_
    (beq_iff_eq.mp (Bool.and_eq_true_iff.mp ok).2)) x
  · intro x y z
    simp only [Lift.map]
    rw [perm_xor,perm_xor,toggle_aff,high_xor,high_xor]
  · intro x y z
    simp only [PageMove.map]
    rw [high_xor,high_xor,perm_xor,perm_xor,toggle_aff]

def dispatch (steps : List (PageMove r D b)) (test : ℕ → Bool) (n : ℕ) :=
  (steps.any fun s => decide ((s.map (fromNat b n)).val < n)) || test n

def addressGate (r : ℕ) (sc : Scheme D) (a : ℕ) :=
  gate (maskAt r sc (fromNat D a)) 0

theorem descend {sc : Scheme D} {l : Pages.Layout D d} {steps : List (PageMove r D b)}
    {test : ℕ → Bool} (patterns : Patterns r)
    (valid : steps.all (PageMove.valid k l sc) = true)
    (yes : Segment (dispatch steps test) 0 (2^b))
    (seed : ∀ x : Code D, test (l.high b x).val = true →
      Pivot.Spaces.Safe r k (gate (maskAt r sc x))) :
    Pivot.Spaces.Safe r k (addressGate r sc) := by
  have all (m : ℕ) : ∀ x : Code D, (l.high b x).val < m →
      Pivot.Spaces.Safe r k (gate (maskAt r sc x)) := by
    induction m with
    | zero =>
      intro x h
      exact (Nat.not_lt_zero _ h).elim
    | succ m ih =>
      intro x h n
      let y := l.high b x
      have check := yes y.val (Nat.zero_le _) y.isLt
      rw [dispatch,Bool.or_eq_true,List.any_eq_true] at check
      rcases check with ⟨s,mem,smaller⟩|paid
      · have ok := List.all_eq_true.mp valid s mem
        apply Lift.transfer patterns (Bool.and_eq_true_iff.mp ok).1 x
        apply ih
        rw [PageMove.high ok]
        have less := of_decide_eq_true smaller
        rw [show fromNat b y.val = y from Fin.ext (Nat.mod_eq_of_lt y.isLt)] at less
        exact Nat.lt_of_lt_of_le less (Nat.le_of_lt_succ h)
      · exact seed x paid
  intro n i j distinct odd chart rank ptr m rep eq
  let x := fromNat D ptr
  exact all (2^b) x (l.high b x).isLt i j distinct odd chart rank 0 m rep eq

theorem resolved {sc : Scheme D} {w : Plan} (patterns : Patterns r)
    (sv : sc.valid r 66 = true) :
    Star.Resolved r k w (addressGate r sc) 66 := by
  intro n i j _ _ chart rank T image
  obtain ⟨a,ha⟩ := index_of_valid image sv
  refine Or.inr ⟨a.val,maskAt r sc a,maskAt_iff patterns
    (RankSeven.Ambient.covers i j chart rank) image sv a ha,?_⟩
  rw [addressGate,show fromNat D a.val = a from Fin.ext (Nat.mod_eq_of_lt a.isLt)]
  exact beq_iff_eq.mpr rfl

end Levine.GraphCutSpan.Fixed.Symmetry
