import Levine.SingleCutMasks
import Levine.TwoCutTotals
import Levine.PhysicalCutMaskBatch
import Levine.Quotient.CensusBoolean
import Levine.LocalDoubleParity

/-! In the incidence row for a normal, the entries in the upper half
of a binary cube either repeat or complement those in its lower half.
This gives the base-`2^32` incidence vector using ten shifts. -/
namespace Levine.SingleCutMatrix6
open Anchor Quotient CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
open private mask_read from Levine.TwoCutTotals
open LocalDoubleCut.Parity

set_option maxHeartbeats 0
set_option maxRecDepth 65536

def row (j : Fin 10) : ℕ := ![0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa, 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc, 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0, 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00, 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000, 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000, 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000, 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] j

def normal (b : Code 10) := SingleCutMasks.mask (r:=6) row b
def pattern (b : Code 10) := normal b &&& (2^1024-1)

theorem stripes : StripeRows (r:=6) row := by
  unfold StripeRows
  decide +kernel

private theorem word_read : ∀ s u, vector (normalIndex (r:=6) s u) =
    join (pointOfNat s.val) (vector u) := by decide +kernel

theorem columns : Columns 6 (fun s u => normal (normalIndex s u)) := SingleCutMasks.columns row stripes word_read
theorem zero : normal 0=2^1024-1 := by decide +kernel

def matrix (x : Code 10) : ℤ := lanes x.val 10

private theorem transpose (x y : Code 10) : switch (pattern x) y.val = switch (pattern y) x.val := by
  have eq : RankEight.Fourier.pairing (vector x) (vector y) =
      RankEight.Fourier.pairing (vector y) (vector x) := by
    change (∑ i, vector x i * vector y i) = ∑ i, vector y i * vector x i
    simp only [mul_comm]
  simp only [switch, pattern, normal, Nat.testBit_and, Nat.testBit_two_pow_sub_one,
    decide_eq_true (show x.val < 1024 from x.isLt), decide_eq_true (show y.val < 1024 from y.isLt),
    Bool.and_true, mask_read row stripes, eq]

/-- Only compare the 1,024 row masks. The doubling lemma verifies the
whole packed incidence matrix from these equalities. -/
private theorem patterns : ∀ x : Code 10, pattern x = LocalDoubleCut.Parity.bits x.val 10 := by decide +kernel

theorem entries (x : Code 10) : matrix x = incidence (r:=6) pattern x := by
  rw [matrix, lanes_eq, ←patterns, incidence]
  apply congrArg SevenProduct.Packed.vector
  funext b
  exact transpose x b

end Levine.SingleCutMatrix6
