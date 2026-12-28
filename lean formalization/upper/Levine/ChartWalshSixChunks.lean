import Levine.ChartWalshPageMerge
import Levine.ChartWalshFivePageScan

/-!
The six-dimensional checker tests a full page of 65536 addresses.
The prices can be evaluated in groups because gathering distributes over
bitwise union. The scans can also be checked in groups when their union
is exactly the set of remaining addresses.
-/
namespace Levine.LocalDoubleCut.Six.Page.Chunks

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private force force_eq from Levine.ChartWalshSparse

set_option maxHeartbeats 1200000

private theorem gather_or (d a b : ℕ) :
    Full.gather d (a ||| b) = Full.gather d a ||| Full.gather d b := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_or]
  by_cases h : i < 2^d
  · let x : GraphicMinor.Codes.Code d := ⟨i,h⟩
    rw [Full.gather_bit _ x,Full.gather_bit a x,Full.gather_bit b x,Nat.testBit_or]
  · simp [Full.gather,Nat.testBit_mod_two_pow,h]

private theorem union_append (rot : List (Move (4+4))) (y : ℕ)
    (xs ys : List Certificate) :
    Merge.union Merge.standard rot (fromNat 8 y) (xs ++ ys) =
      Merge.union Merge.standard rot (fromNat 8 y) xs |||
        Merge.union Merge.standard rot (fromNat 8 y) ys := by
  induction xs with
  | nil => simp [Merge.union]
  | cons x xs ih => rw [List.cons_append,Merge.union,Merge.union,ih,Nat.or_assoc]

def prices (rot : List (Move (4+4))) (w : Plan) (y : ℕ) (indices : List ℕ) :=
  let cs := indices.filterMap (fun j => w.prices[j]?)
  Full.gather 16 (Merge.union Merge.standard rot (fromNat 8 y) cs)

theorem append {rot : List (Move (4+4))} {w : Plan} {y a b : ℕ} {xs ys : List ℕ}
    (ha : (prices rot w y xs == a) = true)
    (hb : (prices rot w y ys == b) = true) :
    (prices rot w y (xs ++ ys) == (a ||| b)) = true := by
  simp only [prices,beq_iff_eq] at *
  rw [List.filterMap_append,union_append,gather_or,ha,hb]

theorem reindex {rot : List (Move (4+4))} {w : Plan} {y a : ℕ} {xs : List ℕ}
    (ha : (prices rot w y xs == a) = true)
    (target : List ℕ) (eq : xs = target) :
    (prices rot w y target == a) = true := by
  rw [←eq]
  exact ha

def remaining (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (ps : List Pivot) (y paid : ℕ) :=
  let keep := stackedPermitted 16 (planes t l (fromNat 8 y)) ps
  keep ^^^ (keep &&& paid)

def visit (l : Pages.Layout 24 16) (sc : Scheme 24)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y x : ℕ) : Bool :=
  force x fun i => force (addr y i) fun ptr =>
    force (l.restore y i).val fun a =>
      force (Payments.Pairs.fast 6 sc a) (guard ptr)

theorem checked (patterns : Patterns 6)
    (steps : List (Symmetry.PageMove 6 24 8))
    (rot : List (Move (4+4))) (t : Full.Table 6 24)
    (l : Pages.Layout 24 16) (sc : Scheme 24) (w : Plan)
    (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y paid bits : ℕ)
    (bound : y < 256)
    (prices_ok : (prices rot w y (bank y) == paid) = true)
    (balanced : (remaining t l (ps y) y paid == bits) = true)
    (scan_ok : Five.Page.Parts.block (visit l sc guard addr y) 16 0 bits = true) :
    Segment (Symmetry.dispatch steps
      (Merge.test Merge.standard rot t l sc w bank ps guard addr)) y (y+1) := by
  have hy : (fromNat 8 y).val = y := Nat.mod_eq_of_lt bound
  have agree : Merge.balance Merge.standard rot t l w bank ps (fromNat 8 y) = bits := by
    rw [← beq_iff_eq.mp balanced, ← beq_iff_eq.mp prices_ok]
    simp only [Merge.balance,remaining,prices,hy]
  have eq : visit l sc guard addr y = Pages.inspect 6 l sc guard addr y := by
    funext x
    simp only [visit, Pages.inspect, force_eq, Payments.Pairs.fast_eq patterns]
  intro i lo hi
  have h : i = y := by omega
  subst i
  rw [Symmetry.dispatch,Bool.or_eq_true]
  apply Or.inr
  rw [Merge.test,agree,← eq]
  exact scan_ok

end Levine.LocalDoubleCut.Six.Page.Chunks
