import Levine.ChartPackedColumns
import Levine.PhysicalCutEdgeColumns
import Levine.PhysicalCutMaskCoordinates

namespace Levine.ChartPackedColumns

/-- Bit number `x` records digit `j` of the address `x` in the cube of dimension `d`. -/
def stripe : ℕ → ℕ → ℕ
  | 0, _ => 0
  | d+1, j =>
    let half := 2^d
    let block := 2^half
    if j=d then block*(block-1) else
      let z := stripe d j
      block*z+z

private theorem combine_lt {b h l : ℕ} (hh : h < b) (hl : l < b) :
    b*h+l < b*b := by
  calc b*h+l < b*h+b := Nat.add_lt_add_left hl _
       _ = b*(h+1) := (Nat.mul_succ _ _).symm
       _ ≤ b*b := Nat.mul_le_mul_left _ hh

private theorem stripe_small (d j : ℕ) : stripe d j < 2^(2^d) := by
  induction d with
  | zero => simp [stripe]
  | succ d ih =>
    have size : 2^(2^(d+1)) = (2^(2^d)) * (2^(2^d)) := by rw [pow_succ, Nat.mul_two, pow_add]
    rw [size, stripe]
    by_cases e : j=d
    · rw [if_pos e]
      have pos := Nat.two_pow_pos (2^d)
      exact (show 2^(2^d)*(2^(2^d)-1)+0 < _ from combine_lt (by omega) pos)
    · exact (if_neg e).symm ▸ combine_lt ih ih

theorem stripe_bit {d j x : ℕ} (hj : j < d) (hx : x < 2^d) :
    (stripe d j).testBit x = x.testBit j := by
  induction d generalizing x with
  | zero => omega
  | succ d ih =>
    have width : 2^(d+1) = 2^d+2^d := by rw [pow_succ, Nat.mul_two]
    rw [width] at hx
    by_cases e : j=d
    · subst j
      rw [stripe, if_pos rfl]
      rw [← Nat.add_zero (2^(2^d)*(2^(2^d)-1)), Nat.testBit_two_pow_mul_add _ (Nat.two_pow_pos _) x]
      by_cases low : x<2^d
      · simp only [low, if_true, Nat.zero_testBit, Nat.testBit_lt_two_pow low]
      · have small : x-2^d < 2^d := by omega
        have eq : x=2^d+(x-2^d) := by omega
        rw [if_neg low, Nat.testBit_two_pow_sub_one, decide_eq_true small]
        conv_rhs => rw [eq, Nat.testBit_two_pow_add_eq, Nat.testBit_lt_two_pow small]
        rfl
    · have less : j<d := by omega
      rw [stripe,if_neg e,Nat.testBit_two_pow_mul_add _ (stripe_small d j) x]
      by_cases low : x<2^d
      · rw [if_pos low, ih less low]
      · have small : x-2^d < 2^d := by omega
        have eq : x=2^d+(x-2^d) := by omega
        rw [if_neg low, ih less small]
        conv_rhs => rw [eq, Nat.testBit_two_pow_add_gt less]


open Anchor CutSpace GradientMask PhysicalCutMasks RankSeven.Ambient SevenProduct
open GraphicMinor.Codes (Code vector)

def normal (r : ℕ) := SingleCutMasks.mask (r:=r) (fun j => stripe (r+4) j.val)

private theorem normal_reads (r : ℕ) : NormalReads (r:=r) (normal r) :=
  stripe_normals _ (fun j x => stripe_bit j.isLt x.isLt)

def columns (r k : ℕ) (e : Fin 15) : ℤ :=
  spread (2^(r+4)) (edgeColumn (normal r) (field k) e)

theorem columns_read (r k : ℕ) (e : Fin 15) :
    columns r k e = Packed.vector (fun x : Cells r => indicator ((field k x).testBit e.val)) := by
  rw [columns, spread_eq]
  apply congrArg Packed.vector
  funext x
  apply congrArg indicator
  rw [edgeColumn_read (normal r) (normal_reads r) (field k) (field_read k), ←field_read k x]
  cases h : (field (r:=r) k x).testBit e.val <;>
    simp [GradientMask.signBits, GradientMask.cutBits, numbered.symm_apply_apply, h]

end Levine.ChartPackedColumns
