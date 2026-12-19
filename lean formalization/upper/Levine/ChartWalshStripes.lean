import Levine.ChartWalshPeak

/-! Each cycle has fifteen bits. Split them into three blocks so that
all the equations for a chart can use the same 96 column sums. -/

namespace Levine.LocalDoubleCut.Polar.Packed

open PhysicalCutMasks
open private force force_eq from Levine.ChartWalshSparse
open private columns edges from Levine.LocalDoublePolarDual
open private left right cycle from Levine.PolarObstruction
open private atWord from Levine.ChartWalshStream

private def low : List (Fin 15) := [0,1,2,3,4]
private def mid : List (Fin 15) := [5,6,7,8,9]
private def high : List (Fin 15) := [10,11,12,13,14]

private theorem join (r k h : ℕ) (xs ys : List (Fin 15)) :
    columns r k h (xs ++ ys) = columns r k h xs ^^^ columns r k h ys := by
  induction xs with
  | nil => simp [columns]
  | cons x xs ih =>
    cases eq : h.testBit x.val <;> simp [columns,eq,ih,Nat.xor_assoc]

private def block (r k h bits : ℕ) (xs : List (Fin 15)) :=
  force (h &&& bits) (fun z => columns r k z xs)

private theorem block_eq (r k h bits : ℕ) (xs : List (Fin 15))
    (full : ∀ x ∈ xs, bits.testBit x.val = true) :
    block r k h bits xs = columns r k h xs := by
  rw [block,force_eq]
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.forall_mem_cons] at full
    simp only [columns, Nat.testBit_and, full.1, Bool.and_true, ih full.2]

def cachedDual (r k m h : ℕ) :=
  (m &&& (block r k h 31 low ^^^ block r k h 992 mid ^^^ block r k h 31744 high)) == 0

theorem cachedDual_eq (r k m h : ℕ) : cachedDual r k m h = dual r k m h := by
  rw [cachedDual, dual, show edges = (low ++ mid) ++ high by decide, join, join,
    block_eq r k h 31 low (by decide), block_eq r k h 992 mid (by decide),
    block_eq r k h 31744 high (by decide)]

def cachedScan (r k m : ℕ) : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, col, val => col == 0 && parity val == 1
  | n+1, v, col, val =>
    let a := left r v
    let b := right r v
    let x := atWord r k (v % 1024)
    let y := atWord r k ((v >>> 10) % 1024)
    m.testBit a.val && m.testBit b.val &&
      (force (cycle v) fun h => cachedDual r k m h &&
        cachedScan r k m n (v >>> 35)
          (col ^^^ (insert a.val (h &&& y) ^^^ insert b.val (h &&& x)))
          (val ^^^ (h &&& x &&& y)))

theorem cachedScan_eq (r k m n v col val : ℕ) :
    cachedScan r k m n v col val = scan r k m n v col val := by
  induction n generalizing v col val with
  | zero => rfl
  | succ n ih => simp only [cachedScan, scan, cachedDual_eq, ih]

end Levine.LocalDoubleCut.Polar.Packed

namespace Levine.ChartWalshPrice.Adaptive.Pivot

open GraphCutSpan LocalDoubleCut.Polar
open private force force_eq from Levine.ChartWalshSparse

variable {r k : ℕ}

def Stream.cached (w : Stream r) (p : Peaks) (k a m : ℕ) :=
  force (w.read a) fun v =>
    if v % 256 = 0 then w.losses[(v >>> 8) % 65536]?.any (fastPaid p k m)
    else LocalDoubleCut.Polar.Packed.cachedScan r k m (v % 256) (v >>> 8) 0 0

theorem Stream.cached_safe (patterns : Patterns r) (w : Stream r) (p : Peaks)
    (read : peakTable r k p = true) :
    Spaces.Safe r k (w.cached p k) := by
  have same : w.cached p k = w.fast p k := by
    funext a m
    simp only [cached, fast, LocalDoubleCut.Polar.Packed.cachedScan_eq]
  rw [same]
  exact @Stream.fast_safe r k patterns w p read

end Levine.ChartWalshPrice.Adaptive.Pivot
