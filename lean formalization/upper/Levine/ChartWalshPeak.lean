import Levine.ChartWalshStream
import Levine.GraphSpanPrices

/-! Reuse the four bit planes of unmarked scores from the graph search.
For any physical mask their intersection counts recover the integer
excess in a parity certificate, without summing the scores one by one. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open GraphCutSpan PhysicalCutMasks MarkedCutTable LocalDoubleCut.Polar
open private force force_eq from Levine.ChartWalshSparse
open scoped BigOperators

variable {r k : ℕ}

def peakTable (r k : ℕ) (p : Peaks) : Bool :=
  (List.finRange (2^(r+4))).all fun x =>
    p.atCut x.val == peak (cachedField (r:=r) k x)

def peakSum (r m : ℕ) (p : Peaks) : ℤ :=
  (p.sumOver (2^(r+1)) m : ℤ) - 6 * (pop (2^(r+1)) m : ℤ)

theorem peakSum_eq {p : Peaks} (read : peakTable r k p = true) (m : ℕ) :
    peakSum r m p = excess r k m := by
  have count : 8*2^(r+1) = 2^(r+4) :=
    (Nat.mul_comm 8 _).trans (pow_add 2 (r+1) 3).symm
  have atCut (x : Cells r) : p.atCut x.val = peak (cachedField k x) :=
    beq_iff_eq.mp (List.all_eq_true.mp read x (List.mem_finRange _))
  rw [peakSum, Peaks.sum_eq, pop_fin, count, excess, List.sum_ofFn]
  rw [Nat.cast_sum,Nat.cast_sum,Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro x _
  rw [atCut x]
  cases hx : m.testBit x.val <;> simp [GraphCutSpan.bit,hx]

def fastPaid (p : Peaks) (k m : ℕ) (gs : List (LocalDoubleCut.Polar.Group r)) :=
  gs.all (LocalDoubleCut.Polar.valid k m) && distinct gs 0 &&
    decide (peakSum r m p ≤ ((gs.map LocalDoubleCut.Polar.Group.loss).sum : ℤ))

def Stream.fast (w : Stream r) (p : Peaks) (k a m : ℕ) :=
  force (w.read a) fun v =>
    if v % 256 = 0 then w.losses[(v >>> 8) % 65536]?.any (fastPaid p k m)
    else LocalDoubleCut.Polar.Packed.scan r k m (v % 256) (v >>> 8) 0 0

theorem Stream.fast_safe (patterns : Patterns r) (w : Stream r) (p : Peaks)
    (read : peakTable r k p = true) :
    Spaces.Safe r k (w.fast p k) := by
  have eq (m : ℕ) : fastPaid (r:=r) p k m = paid k m := by
    funext gs
    simp only [fastPaid,paid,peakSum_eq read]
  have same : w.fast p k = w.accept k := by
    funext a m
    simp only [Stream.fast,Stream.accept,eq]
  rw [same]
  exact @Stream.safe r k patterns w

end Levine.ChartWalshPrice.Adaptive.Pivot
