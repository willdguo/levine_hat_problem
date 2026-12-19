import Levine.LocalDoubleFastSound
import Levine.DoubleMarkedBounds

/-! Two partially specified normals determine the same prefix of their
sum. Compute three independent lower bounds on the hyperplane sums for
that prefix. If one price covers the entire rectangle of continuations,
the terminal tests there are unnecessary. Else split the rectangle and
retain the original price or graph-minor check at each leaf. -/
namespace Levine.LocalDoubleCut.Fast

open LocalStarPrice PhysicalCutMasks
open GraphicMinor.Codes (fromNat xor)
open DoubleMarkedBounds (width)
open private next_residue initial from Levine.DoubleMarkedBounds
open private pointed from Levine.LocalDoubleFast
open private checkIndex index index_paid from Levine.LocalDoubleRouting

private def force {α : Type} (n : ℕ) (f : ℕ → α) :=
  match n with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem force_eq {α : Type} (n : ℕ) (f : ℕ → α) : force n f = f n := by
  cases n <;> rfl

/-- Minimum over all completions of the prefix, with the first four
bits reserved for the restriction to the simplex. -/
private def floorAt (table : ℕ) : ℕ → ℕ → ℕ → ℤ
  | 0, _, a => readBudget table a
  | fuel+1, d, a =>
    min (floorAt table fuel (d+1) a)
      (force (a + width d) (floorAt table fuel (d+1)))

private theorem full_residue {r : ℕ} (x : Cells r) :
    x.val % width r = x.val :=
  Nat.mod_eq_of_lt (x.isLt.trans_eq (congrArg (2 ^ ·) (Nat.add_comm r 4)))

private theorem lower {r : ℕ} (table : ℕ) (x : Cells r) (fuel d : ℕ) (size : d+fuel=r) :
    floorAt table fuel d (x.val % width d) ≤ readBudget table x.val := by
  induction fuel generalizing d with
  | zero =>
    rw [Nat.add_zero] at size
    rw [size,full_residue,floorAt]
  | succ fuel ih =>
    have step := ih (d+1) (by omega)
    rw [floorAt,force_eq]
    rcases next_residue x.val d with h|h
    · rw [h] at step
      exact min_le_of_left_le step
    · rw [h] at step
      exact min_le_of_right_le step

variable {r : ℕ} (w : Receipt r) (t : Routing) (a : FourSubspaces.Index)
    (early : List ℕ) (p q : ℕ)

private def prefixPaid (fuel d x y : ℕ) :=
  early.any fun j => (w.prices[j]?).any fun z =>
    let lo := fun i => force i (floorAt z.2 fuel d)
    decide (2 * fee p q z.1 + readBudget z.2 0 ≤ lo x + lo y + lo (x ^^^ y))

private def visit : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, x, y =>
    let v := (fromNat (r+4) x, fromNat (r+4) y)
    pointed w (index t a v) p q v
  | fuel+1, d, x, y =>
    prefixPaid w early p q (fuel+1) d x y ||
      (visit fuel (d+1) x y &&
       visit fuel (d+1) (x+width d) y &&
       visit fuel (d+1) x (y+width d) &&
       visit fuel (d+1) (x+width d) (y+width d))

def trimmed (L : ℕ) (w : Receipt r) (t : Routing) (early : List ℕ) (a : FourSubspaces.Index) :=
  match FourSubspaces.basis a with
  | [s,u] =>
    !PhysicalMaskRanks.allowed r L (r+2) ||
      visit w t a early (r+2) (credit r L (r+2)) r 0 s.val u.val
  | _ => routed L w t a

variable {g : Geometry r}

private theorem paid_of_prefix (g : Geometry r)
    (x y : Cells r) (fuel d : ℕ) (size : d+fuel=r)
    (ok : prefixPaid w early p q fuel d (x.val % width d) (y.val % width d) = true) :
    paid g w p q (x,y) = true := by
  obtain ⟨j,_,hj⟩ := List.any_eq_true.mp ok
  cases eq : w.prices[j]? with
  | none => simp [eq] at hj
  | some z =>
    simp only [eq, Option.any_some, force_eq, decide_eq_true_eq] at hj
    have xx := lower z.2 x fuel d size
    have yy := lower z.2 y fuel d size
    have zz := lower z.2 (xor x y) fuel d size
    change floorAt z.2 fuel d ((x.val ^^^ y.val) % (2^(4+d))) ≤ _ at zz
    rw [Nat.xor_mod_two_pow] at zz
    have bound := hj.trans (add_le_add (add_le_add xx yy) zz)
    exact Bool.or_eq_true_iff.mpr (.inl (List.any_eq_true.mpr
      ⟨z, List.mem_of_getElem? eq, decide_eq_true bound⟩))

private theorem end_paid (agree : Agrees g) (v : Cells r × Cells r)
    (ok : pointed w (index t a v) p q v = true) : paid g w p q v = true := by
  apply index_paid g w (index t a v) p q v
  simp only [checkIndex,funext agree.bits]
  exact ok

private theorem visit_paid (agree : Agrees g) (x y : Cells r) (fuel d : ℕ) (size : d+fuel=r)
    (ok : visit w t a early p q fuel d (x.val % width d) (y.val % width d) = true) :
    paid g w p q (x,y) = true := by
  induction fuel generalizing d with
  | zero =>
    rw [Nat.add_zero] at size
    have eq (i : Cells r) : fromNat (r+4) i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    simp only [size,full_residue,visit,eq] at ok
    exact end_paid w t a p q agree (x,y) ok
  | succ fuel ih =>
    simp only [visit,Bool.or_eq_true,Bool.and_eq_true] at ok
    rcases ok with paidNow | ⟨⟨⟨l,h⟩,u⟩,v⟩
    · exact paid_of_prefix w early p q g _ _ _ _ size paidNow
    apply ih (d+1) (by omega)
    rcases next_residue x.val d with hx|hx <;> rcases next_residue y.val d with hy|hy
    · rwa [hx,hy]
    · rwa [hx,hy]
    · rwa [hx,hy]
    · rwa [hx,hy]

theorem row_of_trimmed (agree : Agrees g) (L : ℕ) (ok : trimmed L w t early a = true) :
    row g L w a = true := by
  unfold trimmed at ok
  split at ok
  · rename_i s u eq
    simp only [Bool.or_eq_true] at ok
    simp only [row,eq,List.length_cons,List.length_nil,Bool.or_eq_true]
    refine ok.imp_right ?_
    intro result
    apply List.all_eq_true.mpr
    intro pair member
    obtain ⟨i,_,inside⟩ := List.mem_flatMap.mp member
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp inside
    apply visit_paid w t a early _ _ agree _ _ r 0 (Nat.zero_add r)
    rwa [initial,initial]
  · exact row_of_routed g L w t a ((routed_eq agree L w t a).symm.trans ok)

open SpaceCensus

theorem checked_of_trimmed {k L : ℕ} (agree : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (bound : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (early : List ℕ) (valid : data L k w = true)
    (rows : ∀ a, trimmed L w t early a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits bound words w ((data_eq agree L k w).symm.trans valid)
  intro a
  exact row_of_trimmed w t a early agree L (rows a)

end Levine.LocalDoubleCut.Fast
