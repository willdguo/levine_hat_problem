import Levine.SingleCutMasks
import Levine.TwoCutTotals
import Levine.PhysicalCutMaskBatch
import Levine.Quotient.CensusBoolean
import Levine.Quotient.CensusTable

/-! In the incidence row for a normal, the entries in the upper half
of a binary cube either repeat or complement those in its lower half.
This gives the base-`2^32` incidence vector using ten shifts. -/
namespace Levine.SingleCutMatrix6
open Anchor Quotient CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
open private mask_read from Levine.TwoCutTotals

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

private def replicate (d : ℕ) := (2^(32*2^d)-1)/(2^32-1)

private def parityRow (x : ℕ) : ℕ → ℕ
  | 0 => 1
  | d+1 =>
    let lower := parityRow x d
    let upper := if x.testBit d then replicate d - lower else lower
    lower + (upper <<< (32*2^d))

def matrix (x : Code 10) : ℤ := parityRow x.val 10

private theorem transpose (x y : Code 10) : switch (pattern x) y.val = switch (pattern y) x.val := by
  have eq : RankEight.Fourier.pairing (vector x) (vector y) =
      RankEight.Fourier.pairing (vector y) (vector x) := by
    change (∑ i, vector x i * vector y i) = ∑ i, vector y i * vector x i
    simp only [mul_comm]
  simp only [switch, pattern, normal, Nat.testBit_and, Nat.testBit_two_pow_sub_one,
    decide_eq_true x.isLt, decide_eq_true y.isLt, Bool.and_true, mask_read row stripes, eq]

private def test (t : ℕ) :=
  let x := GraphicMinor.Codes.fromNat 10 t
  matrix x == SevenProduct.Packed.vector (fun b : Code 10 => switch (pattern x) b.val)

open SpaceCensus.CensusTable

private theorem part0 : Holds test 0 32 := @tile test 0 32 (by kernel_check_true)
private theorem part32 : Holds test 32 64 := @tile test 32 32 (by kernel_check_true)
private theorem part64 : Holds test 64 96 := @tile test 64 32 (by kernel_check_true)
private theorem part96 : Holds test 96 128 := @tile test 96 32 (by kernel_check_true)
private theorem part128 : Holds test 128 160 := @tile test 128 32 (by kernel_check_true)
private theorem part160 : Holds test 160 192 := @tile test 160 32 (by kernel_check_true)
private theorem part192 : Holds test 192 224 := @tile test 192 32 (by kernel_check_true)
private theorem part224 : Holds test 224 256 := @tile test 224 32 (by kernel_check_true)
private theorem part256 : Holds test 256 288 := @tile test 256 32 (by kernel_check_true)
private theorem part288 : Holds test 288 320 := @tile test 288 32 (by kernel_check_true)
private theorem part320 : Holds test 320 352 := @tile test 320 32 (by kernel_check_true)
private theorem part352 : Holds test 352 384 := @tile test 352 32 (by kernel_check_true)
private theorem part384 : Holds test 384 416 := @tile test 384 32 (by kernel_check_true)
private theorem part416 : Holds test 416 448 := @tile test 416 32 (by kernel_check_true)
private theorem part448 : Holds test 448 480 := @tile test 448 32 (by kernel_check_true)
private theorem part480 : Holds test 480 512 := @tile test 480 32 (by kernel_check_true)
private theorem part512 : Holds test 512 544 := @tile test 512 32 (by kernel_check_true)
private theorem part544 : Holds test 544 576 := @tile test 544 32 (by kernel_check_true)
private theorem part576 : Holds test 576 608 := @tile test 576 32 (by kernel_check_true)
private theorem part608 : Holds test 608 640 := @tile test 608 32 (by kernel_check_true)
private theorem part640 : Holds test 640 672 := @tile test 640 32 (by kernel_check_true)
private theorem part672 : Holds test 672 704 := @tile test 672 32 (by kernel_check_true)
private theorem part704 : Holds test 704 736 := @tile test 704 32 (by kernel_check_true)
private theorem part736 : Holds test 736 768 := @tile test 736 32 (by kernel_check_true)
private theorem part768 : Holds test 768 800 := @tile test 768 32 (by kernel_check_true)
private theorem part800 : Holds test 800 832 := @tile test 800 32 (by kernel_check_true)
private theorem part832 : Holds test 832 864 := @tile test 832 32 (by kernel_check_true)
private theorem part864 : Holds test 864 896 := @tile test 864 32 (by kernel_check_true)
private theorem part896 : Holds test 896 928 := @tile test 896 32 (by kernel_check_true)
private theorem part928 : Holds test 928 960 := @tile test 928 32 (by kernel_check_true)
private theorem part960 : Holds test 960 992 := @tile test 960 32 (by kernel_check_true)
private theorem part992 : Holds test 992 1024 := @tile test 992 32 (by kernel_check_true)

private theorem allRows : Holds test 0 1024 := (join (join (join (join (join part0 part32) (join part64 part96)) (join (join part128 part160) (join part192 part224))) (join (join (join part256 part288) (join part320 part352)) (join (join part384 part416) (join part448 part480)))) (join (join (join (join part512 part544) (join part576 part608)) (join (join part640 part672) (join part704 part736))) (join (join (join part768 part800) (join part832 part864)) (join (join part896 part928) (join part960 part992)))))


theorem entries (x : Code 10) : matrix x = incidence (r:=6) pattern x := by
  have h := beq_iff_eq.mp (allRows x.val (Nat.zero_le _) x.isLt)
  change matrix (GraphicMinor.Codes.fromNat 10 x.val) =
    SevenProduct.Packed.vector (fun b : Code 10 => switch (pattern (GraphicMinor.Codes.fromNat 10 x.val)) b.val) at h
  have coord : GraphicMinor.Codes.fromNat 10 x.val = x := by
    apply Fin.ext
    exact Nat.mod_eq_of_lt x.isLt
  rw [coord] at h
  rw [h, incidence]
  apply congrArg SevenProduct.Packed.vector
  funext b
  exact transpose x b

end Levine.SingleCutMatrix6
