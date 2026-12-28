import Levine.ChartWalshFivePageScan
import Levine.LocalDoublePriceUnion

/-! A full rank-five page can be checked in independent groups of prices
and pivots. The two append lemmas account for every member of the original
lists. Only the resulting 65,536-bit masks are needed for the last scan. -/
namespace Levine.LocalDoubleCut.Five.Page.Chunks

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (fromNat)
open private gather_or from Levine.LocalDoublePriceUnion
open private full Full.union from Levine.LocalDoubleFullMasks
open private plane loops from Levine.LocalDoubleFiveMasks

private theorem union_append (rot : List (Move (4+4))) (layout : Pages.Layout 20 16)
    (sc : Scheme 20) (y : ℕ) (xs ys : List Certificate) :
    Pages.union 5 rot layout sc (fromNat 4 y) (xs ++ ys) =
      Pages.union 5 rot layout sc (fromNat 4 y) xs |||
        Pages.union 5 rot layout sc (fromNat 4 y) ys := by
  induction xs with
  | nil => simp [Pages.union]
  | cons x xs ih => rw [List.cons_append,Pages.union,Pages.union,ih,Nat.or_assoc]

def prices (rot : List (Move (4+4))) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (y : ℕ) (indices : List ℕ) :=
  let cs := indices.filterMap (fun j => w.prices[j]?)
  Full.gather 16 (Pages.union 5 rot l sc (fromNat 4 y) cs)

def rejected (t : Full.Table 5 20) (l : Pages.Layout 20 16) (y : ℕ) (ps : List Pivot) :=
  let v := (table t l (fromNat 4 y)).planes
  Full.Stacked.reject 16 ps (fun p => v p.1 p.2) (plane v)

def loopMask (t : Full.Table 5 20) (l : Pages.Layout 20 16) (y : ℕ) :=
  loops 16 (table t l (fromNat 4 y)).planes

def residual (a b c : ℕ) :=
  let keep := full 16 ^^^ (c ||| b)
  keep ^^^ (keep &&& a)

variable {rot : List (Move (4+4))} {l : Pages.Layout 20 16}
    {sc : Scheme 20} {w : Plan} {y a b c : ℕ} {t : Full.Table 5 20}

theorem prices_append {xs ys : List ℕ}
    (ha : (prices rot l sc w y xs == a) = true)
    (hb : (prices rot l sc w y ys == b) = true) :
    (prices rot l sc w y (xs ++ ys) == (a ||| b)) = true := by
  simp only [prices,beq_iff_eq] at *
  rw [List.filterMap_append,union_append,gather_or,ha,hb]

private theorem rejected_append_aux {α : Type} (f : α → ℕ) (xs ys : List α) :
    Full.union f (xs ++ ys) = Full.union f xs ||| Full.union f ys := by
  induction xs with
  | nil => simp [Full.union]
  | cons x xs ih => rw [List.cons_append,Full.union,Full.union,ih,Nat.or_assoc]

theorem rejected_append {xs ys : List Pivot}
    (ha : (rejected t l y xs == a) = true)
    (hb : (rejected t l y ys == b) = true) :
    (rejected t l y (xs ++ ys) == (a ||| b)) = true := by
  simp only [rejected,beq_iff_eq,Full.Stacked.reject_eq] at *
  rw [rejected_append_aux,ha,hb]

theorem combine {ps : ℕ → List Pivot} {bank : ℕ → List ℕ}
    (bound : y < 16)
    (paid : (prices rot l sc w y (bank y) == a) = true)
    (bad : (rejected t l y (ps y) == b) = true)
    (zero : (loopMask t l y == c) = true) :
    stackedRemaining rot t l sc w bank ps (fromNat 4 y) = residual a b c := by
  have hy : (fromNat 4 y).val = y := Nat.mod_eq_of_lt bound
  rw [← beq_iff_eq.mp paid,← beq_iff_eq.mp bad,← beq_iff_eq.mp zero]
  simp only [stackedRemaining,stackedPermitted,prices,rejected,loopMask,residual,hy]

theorem checked (patterns : Patterns 5)
    (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y bits mask : ℕ)
    (combine : stackedRemaining rot t l sc w bank ps (fromNat 4 y) = mask)
    (same : (mask == bits) = true)
    (ok : Parts.block (Parts.visit l sc guard addr y) 16 0 bits = true) :
    Segment (stackedTest rot t l sc w bank ps guard addr) y (y+1) :=
  Parts.checked patterns rot t l sc w bank ps guard addr y bits
    (beq_iff_eq.mpr (combine.trans (beq_iff_eq.mp same))) ok


theorem prices_reindex {xs : List ℕ} (h : (prices rot l sc w y xs == a) = true)
    (target : List ℕ) (eq : xs = target) : (prices rot l sc w y target == a) = true := by
  rw [←eq]
  exact h

theorem rejected_reindex {xs : List Pivot} (h : (rejected t l y xs == a) = true)
    (target : List Pivot) (eq : xs = target) : (rejected t l y target == a) = true := by
  rw [←eq]
  exact h

end Levine.LocalDoubleCut.Five.Page.Chunks
