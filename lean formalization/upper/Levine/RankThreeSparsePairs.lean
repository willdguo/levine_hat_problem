import Levine.RankThreeSparseFast
import Levine.LowSignedBits

/-! Complementing the local vertex word changes every reference sign.
The normalized orientation key quotients out this global reversal.
We check the cut labels and the complementary pairing of the active
words explicitly, then need to evaluate just one table per pair. -/
namespace Levine.RankThreeSparse

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private scanConstant from Levine.RankThreeSparseScan
open private rotated force_eq selected sumPairs sumPairs_eq from Levine.RankThreeSparseFast
open private balanced_value from Levine.LowSignedUniformArithmetic

set_option maxRecDepth 65536
set_option maxHeartbeats 350000
set_option exponentiation.threshold 2048

section
open GradientSyndrome

private theorem low : ∀ x : Fin 256,
    (entry GradientSyndromeData.low (x.val ^^^ 255)) % 1024 =
      (entry GradientSyndromeData.low x.val) % 1024 ^^^ 8 := by decide +kernel

private theorem high : ∀ x : Fin 128,
    (entry GradientSyndromeData.high (x.val ^^^ 127)) % 1024 =
      (entry GradientSyndromeData.high x.val) % 1024 ^^^ 8 := by decide +kernel

private theorem neg (L : Layout) (x i : ℕ) (hi : i < 15) :
    (L.negAt (x ^^^ (2^L.count-1))).testBit i = !(L.negAt x).testBit i := by
  let u : Fin 15 := ⟨i,hi⟩
  change (L.negAt _).testBit u.val = !(L.negAt _).testBit u.val
  unfold Layout.negAt Layout.negative
  rw [bits_read, bits_read]
  dsimp only
  rw [Nat.testBit_xor, Nat.testBit_two_pow_sub_one,
    decide_eq_true (L.hat L.second u).isLt]
  cases x.testBit (L.hat L.second u).val <;> rfl

private theorem flip_key (L : Layout) (x : ℕ) :
    key (L.negAt (x ^^^ (2^L.count-1))) = key (L.negAt x) := by
  have a : lowIndex (L.negAt (x ^^^ (2^L.count-1))) = lowIndex (L.negAt x) ^^^ 255 := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [lowIndex,lowIndex,show (256 : ℕ) = 2^8 by decide, show (255 : ℕ) = 2^8-1 by decide]
    rw [Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_mod_two_pow,
      Nat.testBit_mod_two_pow]
    by_cases h : i < 8
    · simp [h, neg L x i (by omega)]
    · simp [h]
  have b : highIndex (L.negAt (x ^^^ (2^L.count-1))) = highIndex (L.negAt x) ^^^ 127 := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [highIndex,highIndex,show (128 : ℕ) = 2^7 by decide, show (127 : ℕ) = 2^7-1 by decide]
    rw [Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_mod_two_pow,
      Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, Nat.testBit_shiftRight]
    by_cases h : i < 7
    · simp [h, neg L x (8+i) (by omega)]
    · simp [h]
  apply Fin.ext
  simp only [key, xorIndex, coord, lower, higher, a, b]
  have la := low ⟨lowIndex (L.negAt x), Nat.mod_lt _ (by decide)⟩
  have hb := high ⟨highIndex (L.negAt x), Nat.mod_lt _ (by decide)⟩
  dsimp only at la hb
  rw [la, hb, Nat.xor_assoc, ← Nat.xor_assoc 8, Nat.xor_comm 8, Nat.xor_assoc,
    Nat.xor_self, Nat.xor_zero]

end

private def mirror (L : Layout) (p : ℕ × ℕ) := (p.1, p.2 ^^^ (2^L.count-1))

private theorem rotate_mirror (L : Layout) (bank : ℕ → Profile) (p : ℕ × ℕ) :
    rotated L bank (mirror L p) = rotated L bank p := by
  simp only [rotated, mirror, force_eq, flip_key]

private def paidPairs (L : Layout) (bank : ℕ → Profile) (half : List (ℕ × ℕ)) : Planes :=
  0 :: sumPairs L.count (half.map (rotated L bank))

private theorem pair_value (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask : ℕ)
    (half : List (ℕ × ℕ))
    (pairs : tags.toList.zipIdx.filter (fun p => mask.testBit p.2) =
      half ++ half.reverse.map (mirror L)) (z : Code) :
    value (selected L bank tags mask) z = value (paidPairs L bank half) z := by
  rw [selected, pairs, paidPairs, value, sumPairs_eq, sumPairs_eq, balanced_value, balanced_value]
  have same : rotated L bank ∘ mirror L = rotated L bank := funext (rotate_mirror L bank)
  rw [List.map_append, List.map_map (g := rotated L bank), same, List.map_reverse, List.map_append,
    List.map_reverse, List.sum_append, List.sum_reverse]
  simp [bitVal, Nat.two_mul]

def paired (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ) :=
  let price := scanConstant tags mask
  let xs := tags.toList.zipIdx.filter (fun p => mask.testBit p.2)
  let half := xs.take (xs.length/2)
  ((tags.toList.all (fun c => decide (cap c < 15) && decide (c < 32768)) &&
    decide (price ≤ 6*2^L.count)) &&
    (xs == half ++ half.reverse.map (mirror L))) &&
    (((below (paidPairs L bank half) (6*2^L.count-price+1) ||| exception) &&&
      nativeMask) == nativeMask)

theorem paired_sound (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ)
    (size : tags.size = 2^L.count) (ok : paired L bank tags mask exception = true) :
    check L bank tags mask exception = true := by
  simp only [paired, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨⟨reads,room⟩,pairs⟩,paid⟩ := ok
  rw [← fast_eq _ _ _ _ _ size, fast]
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨reads,room⟩, beq_iff_eq.mpr ?_⟩
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  by_cases h : i < 1024
  · have nz : nativeMask.testBit i = true :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
    have bit := congrArg (fun m : ℕ => m.testBit i) paid
    simp only [Nat.testBit_and, nz, Bool.and_true, Nat.testBit_or, Bool.or_eq_true] at bit ⊢
    rcases bit with yes | yes
    · left
      let z := code ⟨i,h⟩
      apply (below_spec _ _ z).mpr
      rw [pair_value L bank tags mask _ pairs z]
      exact (below_spec _ _ z).mp yes
    · exact Or.inr yes
  · have off : nativeMask.testBit i = false :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
    simp [off]

end Levine.RankThreeSparse
