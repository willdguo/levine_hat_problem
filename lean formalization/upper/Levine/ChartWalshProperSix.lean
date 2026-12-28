import Levine.ChartWalshFivePageScan
import Levine.LocalDoublePriceUnion

/-!
The dimension-six proper-image test combines three independent computations.
Small groups of prices give a paid mask. The pivot test gives the allowed
mask. Every address left in their difference must pass the original guard.
-/
namespace Levine.LocalDoubleCut.Six.Steps

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (fromNat)
open private gather_or from Levine.LocalDoublePriceUnion
open private force force_eq from Levine.ChartWalshSparse

variable {d : ℕ}

private theorem union_append (rot : List (Move (5+4))) (sc : Scheme d)
    (xs ys : List Certificate) :
    Bundle.union rot sc (xs ++ ys) = Bundle.union rot sc xs ||| Bundle.union rot sc ys := by
  induction xs with
  | nil => simp [Bundle.union]
  | cons x xs ih => rw [List.cons_append,Bundle.union,Bundle.union,ih,Nat.or_assoc]

def prices (rot : List (Move (5+4))) (e : Entry d) (w : Plan) (xs : List ℕ) :=
  Full.gather d (Bundle.union rot e.scheme (xs.filterMap (fun j => w.prices[j]?)))

variable {rot : List (Move (5+4))} {e : Entry d} {w : Plan}
  {a b : ℕ} {xs ys : List ℕ}

theorem append (ha : (prices rot e w xs == a) = true)
    (hb : (prices rot e w ys == b) = true) :
    (prices rot e w (xs ++ ys) == (a ||| b)) = true := by
  simp only [prices, beq_iff_eq] at *
  rw [List.filterMap_append, union_append, gather_or, ha, hb]

theorem reindex (h : (prices rot e w xs == a) = true) (eq : xs = e.indices) :
    (prices rot e w e.indices == a) = true := by
  rw [←eq]
  exact h

def valid (k : ℕ) (t : OneExtra.Table 5 d) (e : Entry d) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 5 p &&
    decide (5+4-(FourSubspaces.basis p).length = 6)

def balance (t : OneExtra.Table 5 d) (ps : List Pivot) (paid : ℕ) :=
  let live := stackedPermitted d t.planes ps
  live ^^^ (live &&& paid)

def visit (e : Entry d) (guard : ℕ → ℕ → Bool) (x : ℕ) : Bool :=
  force x fun i => force (e.address i) fun ptr =>
    force (Payments.Pairs.fast 5 e.scheme (fromNat d i).val) (guard ptr)

theorem checked (patterns : Patterns 5) (rot : List (Move (5+4))) (k : ℕ)
    (t : OneExtra.Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) (paid bits : ℕ)
    (basic : valid k t e p = true)
    (prices_ok : (prices rot e w e.indices == paid) = true)
    (same : (balance t ps paid == bits) = true)
    (ok : Five.Page.Parts.block (visit e guard) d 0 bits = true) :
    test rot k t ps e w guard p = true := by
  have mask : stackedRemaining rot t ps e w = bits := by
    rw [← beq_iff_eq.mp same, ← beq_iff_eq.mp prices_ok]
    rfl
  have hv : visit e guard =
      fun a => force (Basic.reduced 5 e.scheme (fromNat d a)) (guard (e.address a)) := by
    funext x
    simp only [visit, force_eq, Payments.Pairs.fast_eq patterns, Basic.reduced_eq patterns]
  apply test_of_stacked
  rw [stackedTest, mask, ← hv]
  exact Bool.and_eq_true_iff.mpr ⟨basic, ok⟩

open private full Full.union from Levine.LocalDoubleFullMasks
open private detBits plane loops from Levine.LocalDoubleSixMasks

def rejected (t : OneExtra.Table 5 d) (ps : List Pivot) :=
  let v := t.planes
  Full.Stacked.reject d ps (fun p => detBits v p.1 p.2) (plane v)

def loopMask (t : OneExtra.Table 5 d) := loops d t.planes

def residual (d paid bad zeroBits : ℕ) :=
  let live := full d ^^^ (zeroBits ||| bad)
  live ^^^ (live &&& paid)

private theorem rejected_union {α : Type} (f : α → ℕ) (u v : List α) :
    Full.union f (u ++ v) = Full.union f u ||| Full.union f v := by
  induction u with
  | nil => simp [Full.union]
  | cons x u ih => rw [List.cons_append,Full.union,Full.union,ih,Nat.or_assoc]

variable {t : OneExtra.Table 5 d} {u v : List Pivot}

theorem rejected_append (ha : (rejected t u == a) = true) (hb : (rejected t v == b) = true) :
    (rejected t (u ++ v) == (a ||| b)) = true := by
  simp only [rejected,beq_iff_eq,Full.Stacked.reject_eq] at *
  rw [rejected_union,ha,hb]

theorem rejected_reindex (h : (rejected t u == a) = true) (ps : List Pivot) (eq : u = ps) :
    (rejected t ps == a) = true := by
  rw [←eq]
  exact h

theorem balanced (t : OneExtra.Table 5 d) (ps : List Pivot) (paid bad zeroBits bits : ℕ)
    (pivots : (rejected t ps == bad) = true)
    (zeros : (loopMask t == zeroBits) = true)
    (same : (residual d paid bad zeroBits == bits) = true) :
    (balance t ps paid == bits) = true := by
  rw [← beq_iff_eq.mp pivots, ← beq_iff_eq.mp zeros] at same
  exact same
end Levine.LocalDoubleCut.Six.Steps
