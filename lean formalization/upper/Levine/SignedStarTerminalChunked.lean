import Levine.RankSixSigned.Paired

/-! Independently verify exact partial packed sums for one signed terminal.
Only the grouping of the original paired terms changes. -/
namespace Levine.SignedStarTerminal.Chunked

open LowSigned LowUnsigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed RankThreeLowModel
open private mirror paidPairs from Levine.RankThreeSparsePairs
open private rotated sumPairs_eq from Levine.RankThreeSparseFast
open private balanced_value from Levine.LowSignedUniformArithmetic

set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
set_option exponentiation.threshold 2048

def half (r : Row) : List (ℕ × ℕ) :=
  let xs := r.tags.toList.zipIdx
  xs.take (xs.length/2)

def structureOK (r : Row) (bank : ℕ → Profile) : Bool :=
  let labels := r.tags.toList.map fun t => (bank t).cut
  let xs := r.tags.toList.zipIdx
  ((labels == (cuts r.stars).toList && labels.all (fun c => decide (c < 32768))) &&
    (xs == half r ++ (half r).reverse.map (mirror r.layout)))

def pairChunk (L : Layout) (bank : ℕ → Profile) (xs : List (ℕ × ℕ)) : Planes :=
  paidPairs L bank xs

theorem pairChunk_value (L : Layout) (bank : ℕ → Profile) (xs : List (ℕ × ℕ)) (z : Code) :
    value (pairChunk L bank xs) z =
      2 * ((xs.map (rotated L bank)).map (fun p => value p z)).sum := by
  unfold pairChunk paidPairs
  simp only [value, Nat.zero_testBit, bitVal, Nat.zero_add]
  rw [sumPairs_eq, balanced_value]

theorem pointwise_of_eq {L : Layout} {bank : ℕ → Profile}
    {xs : List (ℕ × ℕ)} {p : Planes} (h : (pairChunk L bank xs == p) = true) :
    ∀ z : Code, value (pairChunk L bank xs) z = value p z := by
  intro z
  rw [beq_iff_eq.mp h]

theorem append_values {L : Layout} {bank : ℕ → Profile}
    {xs ys : List (ℕ × ℕ)} {a b : Planes}
    (ha : ∀ z : Code, value (pairChunk L bank xs) z = value a z)
    (hb : ∀ z : Code, value (pairChunk L bank ys) z = value b z) :
    ∀ z : Code, value (pairChunk L bank (xs ++ ys)) z = value (GradientPacked.plus a b) z := by
  intro z
  rw [GradientPacked.plus_value, ← ha z, ← hb z]
  simp only [pairChunk_value, List.map_append, List.sum_append, Nat.mul_add]

theorem paired_of_chunks (r : Row) (bank : ℕ → Profile)
    (pre : structureOK r bank = true)
    {rows : List (ℕ × ℕ)} {packed : Planes}
    (partition : (half r == rows) = true)
    (exactPrice : ∀ z : Code, value (pairChunk r.layout bank rows) z = value packed z)
    (paid : (((below packed (6*2^r.layout.count+1) ||| r.exception) &&& nativeMask) == nativeMask) = true) :
    SignedStarTerminal.paired r bank = true := by
  have hx := beq_iff_eq.mp partition
  change (structureOK r bank &&
    (((below (pairChunk r.layout bank (half r)) (6*2^r.layout.count+1) ||| r.exception) &&& nativeMask) == nativeMask)) = true
  rw [hx]
  refine Bool.and_eq_true_iff.mpr ⟨pre, beq_iff_eq.mpr ?_⟩
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  by_cases h : i < 1024
  · have nz : nativeMask.testBit i = true :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
    let z := code ⟨i,h⟩
    have same : (below (pairChunk r.layout bank rows) (6*2^r.layout.count+1)).testBit i =
        (below packed (6*2^r.layout.count+1)).testBit i := by
      apply Bool.eq_iff_iff.mpr
      change (below (pairChunk r.layout bank rows) (6*2^r.layout.count+1)).testBit z.val = true ↔
        (below packed (6*2^r.layout.count+1)).testBit z.val = true
      rw [below_spec, below_spec, exactPrice z]
    have bit := congrArg (fun m : ℕ => m.testBit i) (beq_iff_eq.mp paid)
    simp only [Nat.testBit_and, Nat.testBit_or, nz, Bool.and_true] at bit
    simpa only [Nat.testBit_or, same, nz, Bool.and_true] using bit
  · have off : nativeMask.testBit i = false :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
    simp [off]

end Levine.SignedStarTerminal.Chunked
