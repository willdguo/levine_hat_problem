import Levine.GradientSyndromeData
import Levine.Quotient.CensusBoolean

/-! The canonical orientation key of a fifteen-bit negative-edge mask
is the XOR of the keys of its lower eight bits and upper seven bits.
Both small lookup tables retain the affine character making that
normalization valid. All keys of an individual physical cut can
therefore be enumerated before considering any column orientation. -/

namespace Levine.GradientSyndrome

open Anchor
open CutSpace (Point dot)
open GradientColumn GradientMask GradientOrientation GradientPacked GradientPackedTable QuotientBridge
open SpaceCensus.Packed
open private position_add from Levine.GradientPackedTable
open scoped BigOperators

set_option maxRecDepth 16384
set_option exponentiation.threshold 16384
set_option maxHeartbeats 0

def entry (table i : ℕ) := (table >>> (15*i)) % 32768

def coord (e : ℕ) : Fin 1024 := ⟨e%1024, Nat.mod_lt _ (by decide)⟩
def linear (e : ℕ) : Four := pointOfNat ((e >>> 10) % 16)
def flip (e : ℕ) : Bit := if e.testBit 14 then 1 else 0

private def valid (n e : ℕ) := ∀ j : Fin 15, signBits n (numbered j) =
    CensusOrientation.bitRepresentative (coord e) (numbered j) + phase (linear e) (flip e) (numbered j)

private instance (n e : ℕ) : Decidable (valid n e) := by unfold valid; infer_instance

private theorem lowerCheck : (List.range 256).all (fun i =>
    decide (valid i (entry GradientSyndromeData.low i))) = true := by kernel_check_true

private theorem higherCheck : (List.range 128).all (fun i =>
    decide (valid (i <<< 8) (entry GradientSyndromeData.high i))) = true := by kernel_check_true

def lowIndex (n : ℕ) := n % 256
def highIndex (n : ℕ) := (n >>> 8) % 128

def lower (n : ℕ) := entry GradientSyndromeData.low (lowIndex n)
def higher (n : ℕ) := entry GradientSyndromeData.high (highIndex n)
def key (n : ℕ) := xorIndex (coord (lower n)) (coord (higher n))

private theorem fragments (n : ℕ) (v : Point) : signBits n v =
    signBits (lowIndex n) v + signBits (highIndex n <<< 8) v := by
  let j := numbered.symm v
  change (if n.testBit j.val then (1 : Bit) else 0) =
    (if (n%2^8).testBit j.val then 1 else 0) +
    (if ((((n >>> 8)%2^7) <<< 8).testBit j.val) then 1 else 0)
  rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftLeft, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases low : j.val<8
  · have no : ¬8≤j.val := by omega
    simp [low,no]
  · have yes : 8≤j.val := by omega
    have short : j.val-8<7 := by omega
    have index : 8+(j.val-8)=j.val := by omega
    simp [low,yes,short,index]

theorem correct (n : ℕ) (v : Point) : signBits n v =
    CensusOrientation.bitRepresentative (key n) v +
      phase (linear (lower n)+linear (higher n)) (flip (lower n)+flip (higher n)) v := by
  have a := of_decide_eq_true (List.all_eq_true.mp lowerCheck (lowIndex n) (List.mem_range.mpr (Nat.mod_lt _ (by decide))))
  have b := of_decide_eq_true (List.all_eq_true.mp higherCheck (highIndex n) (List.mem_range.mpr (Nat.mod_lt _ (by decide))))
  have ha := a (numbered.symm v)
  have hb := b (numbered.symm v)
  rw [numbered.apply_symm_apply] at ha hb
  rw [fragments, ha, hb, key, position_add]
  change (_ + (dot (linear (lower n)) v.val + flip (lower n))) +
      (_ + (dot (linear (higher n)) v.val + flip (higher n))) = _ + (dot _ v.val + _)
  rw [dot_add]
  simp only [lower,higher]
  abel

theorem key_equivalent (c n : ℕ) : Equivalent c n (key n) :=
  ⟨_, _, fun v _ => correct n v⟩

def optionKeys {m : ℕ} (a n : Point → ℕ) (u : ℕ) (first : Option (Fin m)) : List (Fin 1024) :=
  ((List.finRange (2^m)).filter (fun s => decide (GradientNative.options a n u s.val first))).map
    fun s => key (negativeMask m a n u s.val)

theorem signed_le {m : ℕ} (a n : Point → ℕ) (c u : ℕ) (first : Option (Fin m))
    (table : Planes) (checked : verifies c table=true) (z : Fin 1024) :
    GradientNative.signedBound .all a n (pack (CensusOrientation.bitRepresentative z)) c u first ≤
      8*(value (shiftedMaximum table ((optionKeys a n u first).map code)) (code z) : ℤ) := by
  apply signed_bound _ _ _ _ _ _ _ _ checked
  intro s good
  refine ⟨key (negativeMask m a n u s.val), ?_, key_equivalent _ _⟩
  exact List.mem_map_of_mem (List.mem_filter.mpr ⟨List.mem_finRange s, decide_eq_true good⟩)

end Levine.GradientSyndrome
