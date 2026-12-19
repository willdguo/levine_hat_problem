import Levine.ChartWalshCompact

/-! Read a contradiction at a bit offset in a page of equations. The
pointer need not name a record boundary. At any offset the verifier
must find either a complete product contradiction or a valid proof
of the required loss on this particular cut space. -/

namespace Levine.LocalDoubleCut.Polar.Packed

open PhysicalCutMasks
open private force force_eq from Levine.ChartWalshSparse
open private left right cycle from Levine.PolarObstruction
open GraphicMinor.Codes (fromNat)

private def atWord (r k u : ℕ) := force u fun i => field (r:=r) k (fromNat (r+4) i)

def scan (r k m : ℕ) : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, col, val => col == 0 && parity val == 1
  | n+1, v, col, val =>
    let a := left r v
    let b := right r v
    let x := atWord r k (v % 1024)
    let y := atWord r k ((v >>> 10) % 1024)
    m.testBit a.val && m.testBit b.val &&
      (force (cycle v) fun h => dual r k m h &&
        scan r k m n (v >>> 35)
          (col ^^^ (insert a.val (h &&& y) ^^^ insert b.val (h &&& x)))
          (val ^^^ (h &&& x &&& y)))

theorem scan_eq (r k m n v col val : ℕ) :
    scan r k m n v col val = test r k m n v col val := by
  induction n generalizing v col val with
  | zero => rfl
  | succ n ih =>
    simp only [scan, test, atWord, force_eq, ih, Bool.and_assoc, left, right]

end Levine.LocalDoubleCut.Polar.Packed

namespace Levine.ChartWalshPrice.Adaptive.Pivot

open LocalDoubleCut.Polar
open private force force_eq from Levine.ChartWalshSparse

/-- Each page has at most 8192 bits in the generated certificates.
The first byte counts the equations. A zero marks a loss certificate. -/
structure Stream (r : ℕ) where
  pages : Array ℕ
  losses : Array (List (LocalDoubleCut.Polar.Group r))

variable {r k : ℕ}

def Stream.read (w : Stream r) (a : ℕ) :=
  (w.pages[a / 8192]?.getD 0) >>> (a % 8192)

def Stream.accept (w : Stream r) (k a m : ℕ) :=
  force (w.read a) fun v =>
    if v % 256 = 0 then w.losses[(v >>> 8) % 65536]?.any (paid k m)
    else LocalDoubleCut.Polar.Packed.scan r k m (v % 256) (v >>> 8) 0 0

theorem Stream.safe (patterns : Patterns r) (w : Stream r) :
    Spaces.Safe r k (w.accept k) := by
  intro n i j _ _ chart rank a m rep ok f high
  rw [accept,force_eq] at ok
  split at ok
  · cases e : w.losses[((w.read a) >>> 8) % 65536]? with
    | none => simp [e] at ok
    | some gs =>
      rw [e] at ok
      exact (LocalDoubleCut.Polar.rejects patterns MarkedCutTable.all_words
        rep chart rank gs ok high).elim
  · rw [LocalDoubleCut.Polar.Packed.scan_eq] at ok
    exact (LocalDoubleCut.Polar.Packed.excludes patterns rep chart rank (w.read a) ok).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
